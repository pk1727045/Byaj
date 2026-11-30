# CI build report

run: 46383579574 - commit e95cf3a9319242c8d5b922e410e1e84396d796c8 - ref arena/650487fa-byaj

```text

===================================================================
### Generate Android platform scaffolding
===================================================================
$ flutter create --org dev.byajbook --project-name byaj_book --platforms=android .
Recreating project ....
  .idea/libraries/Dart_SDK.xml (created)
  .idea/libraries/KotlinJavaRuntime.xml (created)
  .idea/runConfigurations/main_dart.xml (created)
  .idea/modules.xml (created)
  .idea/workspace.xml (created)
  android/gradle/wrapper/gradle-wrapper.properties (created)
  android/gradle.properties (created)
  android/settings.gradle.kts (created)
  android/.gitignore (created)
  android/app/src/profile/AndroidManifest.xml (created)
  android/app/src/main/res/drawable-v21/launch_background.xml (created)
  android/app/src/main/res/mipmap-xhdpi/ic_launcher.png (created)
  android/app/src/main/res/values-night/styles.xml (created)
  android/app/src/main/res/drawable/launch_background.xml (created)
  android/app/src/main/res/mipmap-hdpi/ic_launcher.png (created)
  android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png (created)
  android/app/src/main/res/mipmap-mdpi/ic_launcher.png (created)
  android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png (created)
  android/app/src/main/res/values/styles.xml (created)
  android/app/src/debug/AndroidManifest.xml (created)
  byaj_book.iml (created)
  android/build.gradle.kts (created)
  android/byaj_book_android.iml (created)
  android/app/build.gradle.kts (created)
Because file_picker >=13.3.1 <13.3.3 depends on windows_file_picker ^2.0.1 and file_picker >=13.0.0 <13.3.1 depends on windows_file_picker ^2.0.0, file_picker >=13.0.0 <13.3.3 requires windows_file_picker ^2.0.0.
And because file_picker >=13.3.3 depends on windows_file_picker ^2.0.2, file_picker >=13.0.0 requires windows_file_picker ^2.0.0.
Because share_plus >=10.0.3 <13.0.0 depends on win32 ^5.5.3 and every version of windows_file_picker depends on win32 ^6.3.0, share_plus >=10.0.3 <13.0.0 is incompatible with windows_file_picker.
Thus, share_plus >=10.0.3 <13.0.0 is incompatible with file_picker >=13.0.0.
So, because byaj_book depends on both share_plus ^10.1.4 and file_picker ^13.0.0, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Consider downgrading your constraint on file_picker: flutter pub add file_picker:^11.0.3
Failed to update packages.
--> exit=1
FAILED: Generate Android platform scaffolding (exit 1)

===================================================================
### Restore committed sources over the generated ones
===================================================================
$ git checkout -- .
--> exit=0

===================================================================
### Configure signing for release
===================================================================
$ python3 tools/ci_configure_android.py
configuring android/app/build.gradle.kts (Kotlin DSL)
  = minSdk pinned to 23
wrote android/key.properties
android configuration OK
--> exit=0

===================================================================
### Flutter version
===================================================================
$ flutter --version
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (11 days ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (12 days ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
--> exit=0

===================================================================
### Install dependencies
===================================================================
$ flutter pub get
Resolving dependencies...
Because file_picker >=13.3.1 <13.3.3 depends on windows_file_picker ^2.0.1 and file_picker >=13.0.0 <13.3.1 depends on windows_file_picker ^2.0.0, file_picker >=13.0.0 <13.3.3 requires windows_file_picker ^2.0.0.
And because file_picker >=13.3.3 depends on windows_file_picker ^2.0.2, file_picker >=13.0.0 requires windows_file_picker ^2.0.0.
Because share_plus >=10.0.3 <13.0.0 depends on win32 ^5.5.3 and every version of windows_file_picker depends on win32 ^6.3.0, share_plus >=10.0.3 <13.0.0 is incompatible with windows_file_picker.
Thus, share_plus >=10.0.3 <13.0.0 is incompatible with file_picker >=13.0.0.
So, because byaj_book depends on both share_plus ^10.1.4 and file_picker ^13.0.0, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Consider downgrading your constraint on file_picker: flutter pub add file_picker:^11.0.3
Failed to update packages.
--> exit=1
FAILED: Install dependencies (exit 1)

===================================================================
### Resolved dependency versions
===================================================================
$ flutter pub deps --style=compact
Because file_picker >=13.3.1 <13.3.3 depends on windows_file_picker ^2.0.1 and file_picker >=13.0.0 <13.3.1 depends on windows_file_picker ^2.0.0, file_picker >=13.0.0 <13.3.3 requires windows_file_picker ^2.0.0.
And because file_picker >=13.3.3 depends on windows_file_picker ^2.0.2, file_picker >=13.0.0 requires windows_file_picker ^2.0.0.
Because share_plus >=10.0.3 <13.0.0 depends on win32 ^5.5.3 and every version of windows_file_picker depends on win32 ^6.3.0, share_plus >=10.0.3 <13.0.0 is incompatible with windows_file_picker.
Thus, share_plus >=10.0.3 <13.0.0 is incompatible with file_picker >=13.0.0.
So, because byaj_book depends on both share_plus ^10.1.4 and file_picker ^13.0.0, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Consider downgrading your constraint on file_picker: flutter pub add file_picker:^11.0.3
Failed to update packages.
--> exit=1
FAILED: Resolved dependency versions (exit 1)

===================================================================
### Code generation (Drift)
===================================================================
$ dart run build_runner build
Because file_picker >=13.3.1 <13.3.3 depends on windows_file_picker ^2.0.1 and file_picker >=13.0.0 <13.3.1 depends on windows_file_picker ^2.0.0, file_picker >=13.0.0 <13.3.3 requires windows_file_picker ^2.0.0.
And because file_picker >=13.3.3 depends on windows_file_picker ^2.0.2, file_picker >=13.0.0 requires windows_file_picker ^2.0.0.
Because share_plus >=10.0.3 <13.0.0 depends on win32 ^5.5.3 and every version of windows_file_picker depends on win32 ^6.3.0, share_plus >=10.0.3 <13.0.0 is incompatible with windows_file_picker.
Thus, share_plus >=10.0.3 <13.0.0 is incompatible with file_picker >=13.0.0.
So, because byaj_book depends on both share_plus ^10.1.4 and file_picker ^13.0.0, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Consider downgrading your constraint on file_picker: dart pub add file_picker:^11.0.3
Bad state: Attempting to send request on closed client
#0      _PubHttpClient.send (package:pub/src/http.dart:49)
#1      _AuthenticatedClient.send (package:pub/src/authentication/client.dart:52)
#2      RequestSending.fetch (package:pub/src/http.dart:412)
#3      HostedSource._fetchVersionsNoPrefetching.<anonymous closure>.<anonymous closure> (package:pub/src/source/hosted.dart:495)
#4      retryForHttp.<anonymous closure>.<anonymous closure> (package:pub/src/http.dart:337)
#5      Pool.withResource (package:pool/pool.dart:127)
<asynchronous suspension>
#6      retryForHttp.<anonymous closure> (package:pub/src/http.dart:337)
<asynchronous suspension>
#7      retry (package:pub/src/utils.dart:740)
<asynchronous suspension>
#8      retryForHttp (package:pub/src/http.dart:336)
<asynchronous suspension>
#9      HostedSource._fetchVersionsNoPrefetching.<anonymous closure> (package:pub/src/source/hosted.dart:487)
<asynchronous suspension>
#10     withAuthenticatedClient (package:pub/src/authentication/client.dart:128)
<asynchronous suspension>
#11     HostedSource._fetchVersionsNoPrefetching (package:pub/src/source/hosted.dart:483)
<asynchronous suspension>
#12     HostedSource.fetchVersions (package:pub/src/source/hosted.dart:602)
<asynchronous suspension>
#13     RateLimitedScheduler._processNextTask.runJob (package:pub/src/rate_limited_scheduler.dart:83)
<asynchronous suspension>
#14     RateLimitedScheduler._processNextTask (package:pub/src/rate_limited_scheduler.dart:96)
<asynchronous suspension>
#15     Pool.withResource (package:pool/pool.dart:127)
<asynchronous suspension>

--> exit=1
FAILED: Code generation (Drift) (exit 1)

===================================================================
### Generate localizations
===================================================================
$ flutter gen-l10n
Because l10n.yaml exists, the options defined there will be used instead.
To use the command line arguments, delete the l10n.yaml file in the Flutter project.


--> exit=0

===================================================================
### Generated localization file present
===================================================================
total 88
drwxr-xr-x 2 runner runner  4096 Nov 30 08:40 .
drwxr-xr-x 9 runner runner  4096 Nov 30 08:39 ..
-rw-r--r-- 1 runner runner  7994 Nov 30 08:39 app_en.arb
-rw-r--r-- 1 runner runner 11954 Nov 30 08:39 app_hi.arb
-rw-r--r-- 1 runner runner 30870 Nov 30 08:40 app_localizations.dart
-rw-r--r-- 1 runner runner 11345 Nov 30 08:40 app_localizations_en.dart
-rw-r--r-- 1 runner runner 15285 Nov 30 08:40 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Resolving dependencies...
Because file_picker >=13.3.1 <13.3.3 depends on windows_file_picker ^2.0.1 and file_picker >=13.0.0 <13.3.1 depends on windows_file_picker ^2.0.0, file_picker >=13.0.0 <13.3.3 requires windows_file_picker ^2.0.0.
And because file_picker >=13.3.3 depends on windows_file_picker ^2.0.2, file_picker >=13.0.0 requires windows_file_picker ^2.0.0.
Because share_plus >=10.0.3 <13.0.0 depends on win32 ^5.5.3 and every version of windows_file_picker depends on win32 ^6.3.0, share_plus >=10.0.3 <13.0.0 is incompatible with windows_file_picker.
Thus, share_plus >=10.0.3 <13.0.0 is incompatible with file_picker >=13.0.0.
So, because byaj_book depends on both share_plus ^10.1.4 and file_picker ^13.0.0, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Consider downgrading your constraint on file_picker: flutter pub add file_picker:^11.0.3
Failed to update packages.
--> exit=1
FAILED: Analyze (exit 1)

===================================================================
### Test
===================================================================
$ flutter test --reporter expanded
Resolving dependencies...
Because file_picker >=13.3.1 <13.3.3 depends on windows_file_picker ^2.0.1 and file_picker >=13.0.0 <13.3.1 depends on windows_file_picker ^2.0.0, file_picker >=13.0.0 <13.3.3 requires windows_file_picker ^2.0.0.
And because file_picker >=13.3.3 depends on windows_file_picker ^2.0.2, file_picker >=13.0.0 requires windows_file_picker ^2.0.0.
Because share_plus >=10.0.3 <13.0.0 depends on win32 ^5.5.3 and every version of windows_file_picker depends on win32 ^6.3.0, share_plus >=10.0.3 <13.0.0 is incompatible with windows_file_picker.
Thus, share_plus >=10.0.3 <13.0.0 is incompatible with file_picker >=13.0.0.
So, because byaj_book depends on both share_plus ^10.1.4 and file_picker ^13.0.0, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Consider downgrading your constraint on file_picker: flutter pub add file_picker:^11.0.3
Failed to update packages.
--> exit=1
FAILED: Test (exit 1)

===================================================================
### Build release APK
===================================================================
$ flutter build apk --release
Resolving dependencies...
Because file_picker >=13.3.1 <13.3.3 depends on windows_file_picker ^2.0.1 and file_picker >=13.0.0 <13.3.1 depends on windows_file_picker ^2.0.0, file_picker >=13.0.0 <13.3.3 requires windows_file_picker ^2.0.0.
And because file_picker >=13.3.3 depends on windows_file_picker ^2.0.2, file_picker >=13.0.0 requires windows_file_picker ^2.0.0.
Because share_plus >=10.0.3 <13.0.0 depends on win32 ^5.5.3 and every version of windows_file_picker depends on win32 ^6.3.0, share_plus >=10.0.3 <13.0.0 is incompatible with windows_file_picker.
Thus, share_plus >=10.0.3 <13.0.0 is incompatible with file_picker >=13.0.0.
So, because byaj_book depends on both share_plus ^10.1.4 and file_picker ^13.0.0, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Consider downgrading your constraint on file_picker: flutter pub add file_picker:^11.0.3
Failed to update packages.
--> exit=1
FAILED: Build release APK (exit 1)

===================================================================
### APK artifacts
===================================================================
find: ‘build/app/outputs’: No such file or directory

===================================================================
### Verify the APK is a valid Android package
===================================================================
APK not produced at build/app/outputs/flutter-apk/app-release.apk

===================================================================
### Assert the merged release manifest has no INTERNET permission
===================================================================
no merged release manifest found

===================================================================
### Summary
===================================================================
FAILED=1
```
