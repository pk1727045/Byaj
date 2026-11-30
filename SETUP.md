# Byaj Book — build & verify

Offline-only Android ledger. Money is integer **paise**; interest runs on exact
`BigInt` rational arithmetic and rounds half-up to the paise exactly once, at an
event boundary. No `double` anywhere in the money path.

## 1. Generate the platform scaffolding

This repository holds the project source, but the Flutter platform folders and
the Gradle wrapper jar are generated, not committed. On a machine with Flutter
installed (and with normal internet access for pub.dev):

```bash
cd <repo>
flutter create --org dev.byajbook --project-name byaj_book --platforms=android .
flutter pub get
```

`flutter create .` fills in `android/`, `ios/` (skipped here: Android only), and
the Gradle wrapper; it does not overwrite the files already in this repo.

## 2. Codegen, checks, build

```bash
dart run build_runner build --delete-conflicting-outputs   # -> lib/data/db/app_database.g.dart
flutter gen-l10n                                            # -> AppLocalizations (EN + HI)
flutter analyze
flutter test
flutter build apk --release
```

`lib/data/db/app_database.dart` declares `part 'app_database.g.dart';`, so the
project will not compile until step 2's first command has run once.

## 3. Offline / permission gate

The merged release manifest must contain **no** `INTERNET` permission:

```bash
flutter build apk --release
grep -c android.permission.INTERNET \
  build/app/intermediates/merged_manifests/release/AndroidManifest.xml
# expected output: 0
```

Also confirm `<queries>` for `tel`/`https` (WhatsApp/Call handoff) is present and
that the app works with airplane mode on.

## 4. Fonts

`assets/fonts/NotoSansDevanagari-{Regular,Bold}.ttf` are committed (fetched from
the archived `googlefonts/noto-fonts` repo). Verified properties:

| Property | Regular | Bold |
| --- | --- | --- |
| size | 219,212 B | 225,748 B |
| format | TrueType with `glyf` outlines | same |
| family / subfamily | `Noto Sans Devanagari` / `Regular` | `Noto Sans Devanagari` / `Bold` |
| PostScript name | `NotoSansDevanagari-Regular` | `NotoSansDevanagari-Bold` |
| U+20B9 `₹` | present | present |
| Devanagari U+0900–U+097F | 128/128 | 128/128 |
| ASCII digits `0-9` | present | present |
| **ASCII letters `A-Z`/`a-z`** | **absent** | **absent** |

Because Latin letters are absent, this family must be used as a **fallback**,
never as the primary font:

* Flutter UI — `fontFamilyFallback: ['NotoSansDevanagari']` behind Roboto, so
  Latin, digits and `₹` come from Roboto and Devanagari from Noto.
* `pdf` — keep Helvetica as the default font and pass
  `pw.ThemeData(fontFallback: [notoDevanagari])`, otherwise Latin text in a
  statement renders as blank boxes.

## 5. What has been implemented

| Milestone | State |
| --- | --- |
| 1. Drift schema, migrations, codegen | schema written (`lib/data/db/app_database.dart`); **codegen not run** — see above |
| 2. Date-difference utility + tests | `lib/domain/date_utils.dart`, `test/domain/date_utils_test.dart` |
| 3. Interest & payment engine + tests | `lib/domain/{rational,interest,paise,models,validation,loan_calculator}.dart` + 4 test files |
| 4–7. Repos, UI, lock/export, release gate | not started |

`lib/domain` is pure Dart: zero Flutter imports and zero Drift imports.

Test suite: **96 test cases** across 4 files (20 date/rational-date, 21 interest,
40 calculator/payment, 15 rational arithmetic).

## 5b. Verification status — what has and has not been executed

The sandbox where this code was written has **no Dart/Flutter SDK** and no route
to `pub.dev` or `storage.googleapis.com`, so `flutter pub get`, `build_runner`,
`flutter test`, `flutter analyze` and `flutter build apk` were **never run**.
Reachability measured with `curl`:

| Host | HTTP status |
| --- | --- |
| github.com / api.github.com / codeload.github.com | 200 / 200 / 301 |
| registry.npmjs.org, pypi.org | 200 |
| **storage.googleapis.com** (Flutter/Dart SDK archives) | **000 (blocked)** |
| **flutter.dev** | **000 (blocked)** |
| **pub.dev** (dependency resolution) | **000 (blocked)** |
| objects.githubusercontent.com (GitHub release binaries) | 000 (blocked) |

Checks that *were* run here, with real tooling:

| Check | Tool | Result |
| --- | --- | --- |
| Dart **syntax** of all 14 `.dart` files | tree-sitter-dart grammar (ABI 15) compiled locally with gcc | **0 parse errors** |
| Named-argument correctness at 74 call sites vs 17 collected signatures | AST cross-check | **0 unknown named arguments** |
| Every constructor-style call resolves to a declared type | AST + declaration index (131 declarations) | **0 unresolved** |
| All 32 `import` targets exist on disk | path check | **none missing** (only `app_database.g.dart`, which build_runner generates) |
| ARB parity EN vs HI | JSON compare | 41 messages each, no missing/extra keys, placeholder parity |
| Font coverage of both TTFs | fontTools cmap parse | see §4 |
| Expected test constants | independent Python `Fraction` recomputation | all acceptance values reproduced |

**Not** verified anywhere: type checking, `flutter test` results, the release
APK, and the merged manifest. Run the commands in §2–§3 to close that gap.

## 6. Acceptance criteria → test names

Run a single criterion with `flutter test --name '<text>'`.

| Criterion | Test |
| --- | --- |
| A | `Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple` (3 cases) |
| B | `Test B: same loan, ₹1,50,000 paid on 01-Jan-2018` (2 cases) |
| C | `Test C: simple interest over a partial month` |
| D | `Test D: compound interest` (7 cases, exemption ON/OFF, all 4 frequencies) |
| exact payment == pending | `payment exactly equal to pending interest` |
| overpayment clamped + flagged | `overpayment guard` (3 cases) |
| PRINCIPAL_ONLY / INTEREST_ONLY | `PRINCIPAL_ONLY allocation`, `INTEREST_ONLY allocation` |
| two payments same date | `two payments on the same date` (3 cases) |
| ANNUAL_PERCENT precision | `ANNUAL_PERCENT keeps full precision` (4 cases) |
| month-end anchors / leap years | `month-end anchors drive accrual...`, `periodBetween (anchor-day algorithm)` |
| half-up to ₹1 / ₹10 | `display rounding applies only to final totals` |
| edit/delete recalculation | `edit and delete recalculate from scratch` |
| settled loan freezes accrual | `settled loans freeze accrual` (3 cases) |
| JSON backup round-trip | not implemented (Milestone 4) |
