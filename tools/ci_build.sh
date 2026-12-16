#!/usr/bin/env bash
# Run the full verification and build sequence, collecting one complete report.
#
# This deliberately does NOT stop at the first failure. The CI log files live on
# Azure blob storage, which the development sandbox cannot reach, so the only
# readable output channel is the report this script writes and the workflow
# commits back to the repository. Failing fast would throw away every later
# diagnostic, so each stage records its own exit code and the script exits
# non-zero at the end if anything failed.
set -uo pipefail

LOG="${LOG:-build.log}"
: >"$LOG"
FAILED=0

say() {
  {
    echo ""
    echo "==================================================================="
    echo "### $*"
    echo "==================================================================="
  } | tee -a "$LOG"
}

# run <label> <command...> - records output and the exit code, never aborts.
run() {
  local label="$1"
  shift
  say "$label"
  echo "\$ $*" >>"$LOG"
  "$@" >>"$LOG" 2>&1
  local code=$?
  echo "--> exit=$code" >>"$LOG"
  if [ "$code" -ne 0 ]; then
    FAILED=1
    echo "FAILED: $label (exit $code)" | tee -a "$LOG"
  else
    echo "ok: $label"
  fi
  return 0
}

# The android/ platform folder (including the Gradle wrapper jar, which is
# binary and cannot be authored here) is generated from the exact Flutter SDK
# this job uses, so wrapper/AGP/Kotlin/SDK versions always agree. It lives here
# rather than in the workflow so that a failure in it is captured in this
# report - the runner's own log files are unreachable from the sandbox.
run "Generate Android platform scaffolding" \
  flutter create --org dev.byajbook --project-name byaj_book --platforms=android .

# `flutter create` also drops a template lib/main.dart and test/widget_test.dart;
# restore every tracked file so only untracked generated output survives.
run "Restore committed sources over the generated ones" git checkout -- .

run "Configure signing for release" python3 tools/ci_configure_android.py

run "Flutter version" flutter --version
run "Install dependencies" flutter pub get
run "Resolved dependency versions" flutter pub deps --style=compact

# `pub` reports one conflict at a time, and each CI cycle costs ~10 minutes.
# When resolution fails, dump every Windows-side plugin's recent versions and
# the win32 constraint each one carries, so the whole conflict graph is visible
# from a single report instead of one constraint per run.
if grep -q "version solving failed" "$LOG"; then
  say "Windows plugin win32 constraints (resolution diagnostic)"
  for pkg in share_plus share_plus_windows windows_file_picker file_picker \
    flutter_secure_storage flutter_secure_storage_windows \
    local_auth local_auth_windows \
    path_provider path_provider_windows \
    url_launcher url_launcher_windows; do
    echo "--- $pkg" >>"$LOG"
    curl -s "https://pub.dev/api/packages/$pkg" | python3 -c '
import json, sys
try:
    data = json.load(sys.stdin)
except Exception as exc:
    print("  (unavailable:", exc, ")")
    raise SystemExit(0)
for entry in data.get("versions", [])[-8:]:
    deps = entry.get("pubspec", {}).get("dependencies", {}) or {}
    win = {k: v for k, v in deps.items() if "win32" in k}
    print(" ", entry.get("version"), win)
' >>"$LOG" 2>&1
  done
fi

run "Code generation (Drift)" dart run build_runner build

run "Generate localizations" flutter gen-l10n

if [ -f lib/l10n/app_localizations.dart ]; then
  say "Generated localization file present"
  ls -la lib/l10n/ >>"$LOG" 2>&1
else
  say "Generated localization file MISSING - listing lib/l10n"
  ls -la lib/l10n/ >>"$LOG" 2>&1
fi

run "Analyze" flutter analyze --no-fatal-infos
run "Test" timeout 240 flutter test --reporter expanded
run "Build release APK" flutter build apk --release

say "APK artifacts"
find build/app/outputs -type f \( -name '*.apk' -o -name '*.aab' \) \
  -exec ls -la {} \; >>"$LOG" 2>&1

# verify_apk <path> - unzip integrity plus the structural checks that prove it
# is a real, installable Flutter Android package rather than just a zip.
verify_apk() {
  python3 - "$1" >>"$LOG" 2>&1 <<'PY' || FAILED=1
import sys, zipfile
z = zipfile.ZipFile(sys.argv[1])
bad = z.testzip()
names = z.namelist()
assert bad is None, f"corrupt entry {bad}"
for req in ("AndroidManifest.xml", "classes.dex", "resources.arsc"):
    assert any(n == req for n in names), f"missing {req}"
abis = sorted({n.split("/")[1] for n in names if n.startswith("lib/") and n.count("/") == 2})
assert abis, "no native libraries"
assets = [n for n in names if n.startswith("assets/flutter_assets/")]
assert assets, "no flutter assets"
fonts = [n for n in names if "NotoSansDevanagari" in n]
assert len(fonts) == 2, f"expected both Noto Sans Devanagari fonts, got {fonts}"
print(f"APK OK: {len(names)} entries, ABIs {abis}, {len(assets)} flutter assets")
print(f"bundled Devanagari fonts: {fonts}")
PY
  echo "size_bytes=$(stat -c%s "$1")" | tee -a "$LOG"
}

# --- APK sanity check -------------------------------------------------------
say "Verify the APK is a valid Android package"
APK="build/app/outputs/flutter-apk/app-release.apk"
if [ -f "$APK" ]; then
  verify_apk "$APK"
else
  echo "APK not produced at $APK" | tee -a "$LOG"
  FAILED=1
fi

# The fat APK carries every ABI, which is why it is ~68 MB - a heavy download
# over mobile data. Splitting per ABI also publishes a much smaller arm64 build
# for phones, which is the only target this app ships to.
run "Build split-per-ABI release APKs" \
  flutter build apk --release --split-per-abi

say "Verify the arm64-v8a split APK"
SPLIT="build/app/outputs/flutter-apk/app-arm64-v8a-release.apk"
if [ -f "$SPLIT" ]; then
  verify_apk "$SPLIT"
else
  echo "split APK not produced at $SPLIT" | tee -a "$LOG"
  FAILED=1
fi

# --- offline gate -----------------------------------------------------------
say "Assert the merged release manifest has no INTERNET permission"
MANIFEST="$(find build/app/intermediates -name AndroidManifest.xml \
  | grep -i -E 'release' | grep -i -E 'merged' | head -1)"
if [ -z "$MANIFEST" ]; then
  MANIFEST="$(find build/app/intermediates -name AndroidManifest.xml \
    | grep -i release | head -1)"
fi
if [ -z "$MANIFEST" ]; then
  echo "no merged release manifest found" | tee -a "$LOG"
  FAILED=1
else
  echo "manifest: $MANIFEST" | tee -a "$LOG"
  echo "--- permissions declared ---" | tee -a "$LOG"
  grep -o 'android:name="android\.permission\.[A-Z_]*"' "$MANIFEST" \
    | sort -u >>"$LOG" 2>&1 || echo "(none)" >>"$LOG"
  if grep -q 'android.permission.INTERNET' "$MANIFEST"; then
    echo "FAIL: INTERNET permission present in merged release manifest" \
      | tee -a "$LOG"
    FAILED=1
  else
    echo "PASS: no INTERNET permission in merged release manifest" | tee -a "$LOG"
  fi
fi

say "Summary"
echo "FAILED=$FAILED" | tee -a "$LOG"
exit "$FAILED"
