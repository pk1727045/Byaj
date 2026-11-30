#!/usr/bin/env python3
"""Configure the generated Android module for a signed, offline release build.

Run by CI immediately after `flutter create` generates `android/`. The platform
scaffolding is produced by the Flutter SDK so the Gradle wrapper, AGP, Kotlin
and compile/target SDK versions always agree; this script then applies only the
project-specific changes:

  * a `release` signing config driven by `android/key.properties`;
  * point the release build type at that config instead of the debug key
    (an APK signed with the debug key is installable, but an unsigned one is
    not, and a random key per build would force a reinstall that destroys the
    user's local ledger);
  * pin `minSdk` so the biometric and file-picker plugins resolve.

Every substitution is asserted. If a pattern disappears because the Flutter
template changed, this script fails loudly instead of silently shipping an
unsigned APK.
"""

from __future__ import annotations

import pathlib
import sys

MIN_SDK = 23

KEY_PROPERTIES = """\
storeFile=byaj-book.jks
storePassword=byajbook2026
keyAlias=byajbook
keyPassword=byajbook2026
"""

failures: list[str] = []


def must_replace(text: str, old: str, new: str, label: str) -> str:
    if new in text:
        print(f"  = {label}: already applied")
        return text
    if old not in text:
        failures.append(f"{label}: pattern not found -> {old!r}")
        return text
    return text.replace(old, new, 1)


def configure_kotlin_dsl(path: pathlib.Path) -> str:
    src = path.read_text()

    if "import java.util.Properties" not in src:
        src = "import java.io.FileInputStream\nimport java.util.Properties\n\n" + src

    loader = """
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    FileInputStream(keystorePropertiesFile).use { keystoreProperties.load(it) }
}

android {"""
    src = must_replace(src, "\nandroid {", loader, "keystore loader")

    signing = """
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    defaultConfig {"""
    src = must_replace(src, "\n    defaultConfig {", signing, "signingConfigs")

    src = must_replace(
        src,
        "signingConfig = signingConfigs.getByName(\"debug\")",
        "signingConfig = signingConfigs.getByName(\"release\")",
        "release signing config",
    )

    for pattern in (
        "minSdk = flutter.minSdkVersion",
        "minSdk = maxOf(flutter.minSdkVersion, 23)",
    ):
        if pattern in src:
            src = src.replace(pattern, f"minSdk = {MIN_SDK}", 1)
            print(f"  = minSdk pinned to {MIN_SDK}")
            break
    else:
        failures.append("minSdk: no known pattern to pin")

    return src


def configure_groovy(path: pathlib.Path) -> str:
    src = path.read_text()

    loader = """\
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.withInputStream { keystoreProperties.load(it) }
}

android {"""
    src = must_replace(src, "android {", loader, "keystore loader")

    signing = """\
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }

    defaultConfig {"""
    src = must_replace(src, "    defaultConfig {", signing, "signingConfigs")

    src = must_replace(
        src,
        "signingConfig signingConfigs.debug",
        "signingConfig signingConfigs.release",
        "release signing config",
    )

    for pattern in ("minSdkVersion flutter.minSdkVersion", "minSdkVersion 23"):
        if pattern in src:
            src = src.replace(pattern, f"minSdkVersion {MIN_SDK}", 1)
            print(f"  = minSdk pinned to {MIN_SDK}")
            break
    else:
        failures.append("minSdk: no known pattern to pin")

    return src


def main() -> int:
    android = pathlib.Path("android")
    module = android / "app"
    if not module.is_dir():
        print("error: android/app not found - run `flutter create` first")
        return 1

    kotlin_dsl = module / "build.gradle.kts"
    groovy = module / "build.gradle"

    if kotlin_dsl.exists():
        print(f"configuring {kotlin_dsl} (Kotlin DSL)")
        kotlin_dsl.write_text(configure_kotlin_dsl(kotlin_dsl))
    elif groovy.exists():
        print(f"configuring {groovy} (Groovy)")
        groovy.write_text(configure_groovy(groovy))
    else:
        print("error: no android/app/build.gradle(.kts) to configure")
        return 1

    props = android / "key.properties"
    props.write_text(KEY_PROPERTIES)
    print(f"wrote {props}")

    if failures:
        print("\nCI android configuration FAILED:")
        for failure in failures:
            print(f"  - {failure}")
        return 1

    print("android configuration OK")
    return 0


if __name__ == "__main__":
    sys.exit(main())
