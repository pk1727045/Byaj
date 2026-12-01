# CI build report

run: 46704307368 - commit dac185d3cee06801f3af10a4fc2c0ca4919f741c - ref arena/650487fa-byaj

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
  android/app/src/main/res/values-night/styles.xml (created)
  android/app/src/main/res/drawable/launch_background.xml (created)
  android/app/src/main/res/values/styles.xml (created)
  android/app/src/debug/AndroidManifest.xml (created)
  byaj_book.iml (created)
  android/build.gradle.kts (created)
  android/byaj_book_android.iml (created)
  android/app/build.gradle.kts (created)
Got dependencies.
Upgrading analysis_options.yaml to exclude build and platform directories.
Wrote 22 files.

All done!
You can find general documentation for Flutter at: https://docs.flutter.dev/
Detailed API documentation is available at: https://api.flutter.dev/
If you prefer video documentation, consider: https://www.youtube.com/c/flutterdev

In order to run your application, type:

  $ flutter run

Your application code is in ./lib/main.dart.

--> exit=0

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
Framework • revision ae9b586f34 (13 days ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (13 days ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
--> exit=0

===================================================================
### Install dependencies
===================================================================
$ flutter pub get
Resolving dependencies...
Downloading packages...
  cross_file 0.3.5+5 (0.4.0 available)
  flutter_riverpod 2.6.1 (3.5.0 available)
  material_color_utilities 0.13.0 (0.13.1 available)
  qr 3.0.3 (4.0.1 available)
  riverpod 2.6.1 (3.5.0 available)
  sqlite3_flutter_libs 0.5.42 (0.6.0+eol available)
  test_api 0.7.14 (0.7.15 available)
  vector_math 2.4.3 (2.4.4 available)
Got dependencies!
8 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.
Upgrading analysis_options.yaml to exclude build and platform directories.
--> exit=0

===================================================================
### Resolved dependency versions
===================================================================
$ flutter pub deps --style=compact
Dart SDK 3.14.0
Flutter SDK 3.50.1
byaj_book 1.1.0+2

dependencies:
- drift 2.35.4 [async convert collection meta stream_channel sqlite3 path stack_trace web]
- file_picker 13.4.1 [flutter file_picker_platform_interface android_file_picker file_picker_darwin file_picker_linux windows_file_picker file_picker_web cross_file]
- flutter 0.0.0 [characters collection listen material_color_utilities meta vector_math sky_engine]
- flutter_localizations 0.0.0 [flutter intl path]
- flutter_riverpod 2.6.1 [collection flutter meta riverpod state_notifier]
- flutter_secure_storage 11.2.0 [flutter flutter_secure_storage_darwin flutter_secure_storage_linux flutter_secure_storage_platform_interface flutter_secure_storage_web flutter_secure_storage_windows meta]
- intl 0.20.3 [clock meta path]
- local_auth 3.0.2 [flutter local_auth_android local_auth_darwin local_auth_platform_interface local_auth_windows]
- path 1.9.1
- path_provider 2.1.6 [flutter path_provider_android path_provider_foundation path_provider_linux path_provider_platform_interface path_provider_windows]
- pdf 3.13.1 [archive barcode bidi crypto image meta path_parsing vector_math xml]
- share_plus 13.3.1 [cross_file meta mime flutter flutter_web_plugins share_plus_platform_interface file url_launcher_web url_launcher_windows url_launcher_linux url_launcher_platform_interface ffi web win32]
- sqlite3_flutter_libs 0.5.42 [flutter]
- url_launcher 6.3.3 [flutter url_launcher_android url_launcher_ios url_launcher_linux url_launcher_macos url_launcher_platform_interface url_launcher_web url_launcher_windows]

dev dependencies:
- build_runner 2.17.1 [analyzer args async build build_config build_daemon built_collection built_value collection convert crypto dart_style glob graphs http_multi_server io json_annotation logging meta mime package_config path pool pub_semver shelf shelf_web_socket stream_transform watcher web_socket_channel yaml]
- drift_dev 2.35.3 [charcode collection recase meta path json_annotation stream_transform args logging cli_util yaml yaml_edit io drift sqlite3 sqlparser analyzer source_span package_config pub_semver build build_config dart_style source_gen string_scanner]
- flutter_lints 6.0.0 [lints]
- flutter_test 0.0.0 [flutter test_api matcher path fake_async clock stack_trace vector_math leak_tracker_flutter_testing collection meta stream_channel]

transitive dependencies:
- _fe_analyzer_shared 111.0.0 [meta]
- analyzer 14.7.0 [_fe_analyzer_shared collection convert crypto glob meta package_config path pub_semver source_span watcher yaml]
- android_file_picker 2.2.2 [flutter file_picker_platform_interface cross_file path]
- archive 4.7.1 [path posix]
- args 2.7.0
- async 2.13.1 [collection meta]
- barcode 2.2.9 [meta qr]
- bidi 2.0.13
- boolean_selector 2.1.2 [source_span string_scanner]
- build 5.0.0 [analyzer crypto glob logging package_config path]
- build_config 1.4.0 [checked_yaml json_annotation path pubspec_parse]
- build_daemon 4.1.7 [built_collection built_value crypto http_multi_server logging package_config path pool pub_semver shelf shelf_web_socket stream_transform watcher web_socket_channel yaml]
- built_collection 6.0.0
- built_value 8.13.1 [built_collection collection fixnum meta]
- characters 1.4.1
- charcode 1.4.0
- checked_yaml 2.0.4 [json_annotation source_span yaml]
- cli_util 0.6.2 [ffi meta path]
- clock 1.1.3
- code_assets 2.2.0 [collection hooks logging]
- collection 1.19.1
- convert 3.1.2 [typed_data]
- cross_file 0.3.5+5 [meta web]
- crypto 3.0.8
- dart_style 3.1.14 [analyzer args collection package_config path pub_semver source_span yaml]
- dbus 0.8.1 [args ffi meta xml]
- fake_async 1.3.3 [clock collection]
- ffi 2.2.0
- ffi_leak_tracker 0.1.2 [ffi]
- file 7.0.1 [meta path]
- file_picker_darwin 2.5.2 [flutter file_picker_platform_interface cross_file path]
- file_picker_linux 2.0.5 [flutter file_picker_platform_interface cross_file dbus path]
- file_picker_platform_interface 4.3.0 [flutter plugin_platform_interface cross_file path]
- file_picker_web 4.2.2 [flutter flutter_web_plugins file_picker_platform_interface cross_file meta path web]
- fixnum 1.1.1
- flutter_plugin_android_lifecycle 2.0.35 [flutter]
- flutter_secure_storage_darwin 0.4.3 [flutter plugin_platform_interface]
- flutter_secure_storage_linux 3.0.3 [flutter flutter_secure_storage_platform_interface]
- flutter_secure_storage_platform_interface 2.1.1 [flutter plugin_platform_interface]
- flutter_secure_storage_web 2.1.1 [flutter flutter_secure_storage_platform_interface flutter_web_plugins web]
- flutter_secure_storage_windows 4.2.2 [ffi flutter flutter_secure_storage_platform_interface path path_provider path_provider_platform_interface win32]
- flutter_web_plugins 0.0.0 [flutter]
- glob 2.2.0 [async collection file path string_scanner]
- graphs 2.3.2 [collection]
- hooks 2.2.0 [collection crypto logging pub_semver record_use yaml]
- http_multi_server 3.2.3 [async]
- http_parser 4.1.2 [collection source_span string_scanner typed_data]
- image 4.13.1 [archive]
- io 1.1.0 [meta path string_scanner]
- jni 1.2.1 [args collection ffi jni_util meta package_config path plugin_platform_interface]
- jni_flutter 1.1.0 [flutter jni]
- jni_util 1.0.0 [path]
- json_annotation 4.12.0 [meta]
- leak_tracker 11.0.2 [clock collection meta path vm_service]
- leak_tracker_flutter_testing 3.0.10 [flutter leak_tracker leak_tracker_testing matcher meta]
- leak_tracker_testing 3.0.2 [leak_tracker matcher meta]
- lints 6.1.0
- listen 1.0.1 [meta]
- local_auth_android 2.3.1 [flutter flutter_plugin_android_lifecycle intl local_auth_platform_interface meta]
- local_auth_darwin 2.0.5 [flutter intl local_auth_platform_interface meta]
- local_auth_platform_interface 1.1.0 [flutter plugin_platform_interface]
- local_auth_windows 2.0.2 [flutter local_auth_platform_interface meta]
- logging 1.3.0
- matcher 0.12.20 [async meta stack_trace term_glyph test_api]
- material_color_utilities 0.13.0 [collection]
- meta 1.19.0
- mime 2.1.0
- native_toolchain_c 0.19.6 [code_assets file glob hooks logging meta process pub_semver]
- objective_c 9.6.4 [code_assets collection ffi hooks logging meta pub_semver]
- package_config 3.0.0 [meta]
- path_parsing 1.1.0 [meta vector_math]
- path_provider_android 2.3.1 [flutter jni jni_flutter path_provider_platform_interface]
- path_provider_foundation 2.6.0 [ffi flutter objective_c path_provider_platform_interface]
- path_provider_linux 2.2.2 [ffi flutter path path_provider_platform_interface xdg_directories]
- path_provider_platform_interface 2.1.3 [flutter platform plugin_platform_interface]
- path_provider_windows 2.3.0 [ffi flutter path path_provider_platform_interface]
- petitparser 7.1.0 [meta collection]
- platform 3.2.0 [meta]
- plugin_platform_interface 2.1.8 [meta]
- pool 1.5.3 [async stack_trace]
- posix 6.5.4 [ffi meta path]
- process 5.0.6 [file path platform]
- pub_semver 2.2.1 [collection]
- pubspec_parse 1.7.0 [checked_yaml collection json_annotation pub_semver yaml]
- qr 3.0.3 [meta]
- recase 4.1.0
- record_use 1.1.1 [collection meta pub_semver]
- riverpod 2.6.1 [collection meta stack_trace state_notifier]
- share_plus_platform_interface 7.2.0 [cross_file flutter meta mime plugin_platform_interface path_provider uuid]
- shelf 1.4.3 [async collection http_parser path stack_trace stream_channel]
- shelf_web_socket 3.0.0 [shelf stream_channel web_socket_channel]
- sky_engine 0.0.0
- source_gen 4.3.1 [analyzer async build dart_style glob path pub_semver source_span yaml]
- source_span 1.10.2 [collection path term_glyph]
- sqlite3 3.9.2 [collection ffi meta path web typed_data hooks code_assets native_toolchain_c crypto]
- sqlparser 0.45.1 [meta collection source_span charcode]
- stack_trace 1.12.2 [path]
- state_notifier 1.0.0 [meta]
- stream_channel 2.1.4 [async]
- stream_transform 2.1.2
- string_scanner 1.4.1 [source_span]
- term_glyph 1.2.2
- test_api 0.7.14 [async boolean_selector collection meta source_span stack_trace stream_channel string_scanner term_glyph]
- typed_data 1.4.0 [collection]
- url_launcher_android 6.3.35 [flutter meta url_launcher_platform_interface]
- url_launcher_ios 6.4.2 [flutter meta url_launcher_platform_interface]
- url_launcher_linux 3.2.3 [flutter meta url_launcher_platform_interface]
- url_launcher_macos 3.2.6 [flutter meta url_launcher_platform_interface]
- url_launcher_platform_interface 2.3.2 [flutter plugin_platform_interface]
- url_launcher_web 2.4.3 [flutter flutter_web_plugins url_launcher_platform_interface web]
- url_launcher_windows 3.1.6 [flutter meta url_launcher_platform_interface]
- uuid 4.6.0 [crypto fixnum]
- vector_math 2.4.3
- vm_service 15.4.0
- watcher 1.2.1 [async path]
- web 1.1.2
- web_socket 1.0.1 [web]
- web_socket_channel 3.0.3 [async crypto stream_channel web web_socket]
- win32 6.4.0 [ffi ffi_leak_tracker meta]
- windows_file_picker 2.0.2 [flutter file_picker_platform_interface cross_file ffi meta path win32]
- xdg_directories 1.1.0 [meta path]
- xml 7.1.0 [args collection meta petitparser]
- yaml 3.1.4 [collection source_span string_scanner]
- yaml_edit 2.2.4 [collection meta source_span yaml]
--> exit=0

===================================================================
### Code generation (Drift)
===================================================================
$ dart run build_runner build
  compiling builders/aot
  26s compiling builders/aot
  0s drift_dev on 288 inputs; lib/app_info.dart
  1s drift_dev on 288 inputs: 1 output; spent 1s sdk; lib/data/backup/backup_codec.dart
  3s drift_dev on 288 inputs: 6 output; spent 2s analyzing, 1s sdk; lib/data/mappers.dart
  7s drift_dev on 288 inputs: 18 output; spent 5s analyzing, 1s resolving, 1s sdk; lib/features/calculator/calculator_page.dart
  9s drift_dev on 288 inputs: 19 output; spent 7s analyzing, 1s resolving, 1s sdk; lib/features/history/history_page.dart
  10s drift_dev on 288 inputs: 72 skipped, 140 output, 76 no-op; spent 7s analyzing, 1s resolving, 1s sdk
  0s source_gen:combining_builder on 144 inputs; lib/app_info.dart
  0s source_gen:combining_builder on 144 inputs: 72 skipped, 1 output, 71 no-op
  Built with build_runner/aot in 36s; wrote 141 outputs.
--> exit=0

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
total 132
drwxr-xr-x 2 runner runner  4096 Dec  1 17:32 .
drwxr-xr-x 9 runner runner  4096 Dec  1 17:32 ..
-rw-r--r-- 1 runner runner 12796 Dec  1 17:32 app_en.arb
-rw-r--r-- 1 runner runner 19437 Dec  1 17:32 app_hi.arb
-rw-r--r-- 1 runner runner 41382 Dec  1 17:33 app_localizations.dart
-rw-r--r-- 1 runner runner 16531 Dec  1 17:33 app_localizations_en.dart
-rw-r--r-- 1 runner runner 23170 Dec  1 17:33 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Analyzing Byaj...                                               

   info • The import of 'dart:typed_data' is unnecessary because all of the used elements are also provided by the import of 'package:flutter/services.dart'. Try removing the import directive • lib/services/file_share.dart:3:8 • unnecessary_import

1 issue found. (ran in 8.9s)
--> exit=0

===================================================================
### Test
===================================================================
$ flutter test --reporter expanded
00:00 +0: loading /home/runner/work/Byaj/Byaj/test/widget_test.dart
00:00 +0: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Noto Sans Devanagari is registered as a fallback, not the primary font
00:00 +1: /home/runner/work/Byaj/Byaj/test/widget_test.dart: both brightnesses are built from a matching palette
00:00 +2: /home/runner/work/Byaj/Byaj/test/widget_test.dart: money text uses tabular figures so columns line up
00:00 +3: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +4: /home/runner/work/Byaj/Byaj/test/state/lending_visibility_test.dart: legacy borrowing stays in SQLite but is excluded from the lending stream
00:00 +5: /home/runner/work/Byaj/Byaj/test/state/lending_visibility_test.dart: legacy borrowing stays in SQLite but is excluded from the lending stream
00:00 +6: loading /home/runner/work/Byaj/Byaj/test/state/person_sort_test.dart
00:01 +6: /home/runner/work/Byaj/Byaj/test/state/person_sort_test.dart: all person sort orders, active dates and missing dates
00:01 +7: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a fresh install has no PIN and is not locked
00:01 +8: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a stored PIN locks the app on start-up
00:01 +9: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: setPin stores exactly four digits and disarms the current session
00:01 +10: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a PIN that is not exactly four digits is refused
00:01 +11: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: checkPin verifies without unlocking
00:01 +12: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: verifyPin unlocks on a match and refuses a wrong PIN
00:01 +13: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: clearPin refuses a wrong PIN and keeps the stored one
00:01 +14: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards biometric unlock is a no-op while the app is not locked
00:01 +15: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards a short background trip stays inside the 30 second grace period
00:01 +16: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards a resume with no matching pause never re-locks
00:01 +17: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate a cancelled prompt is a refusal
00:01 +18: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate a wrong PIN is a refusal
00:01 +19: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate the current PIN opens the gate
00:01 +20: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate with no PIN configured the gate is open, not stuck
00:02 +21: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:02 +22: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple paying ₹20,000 leaves principal ₹5,00,000 and pending ₹1,00,000
00:02 +23: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple at 01-Jan-2019: ₹1,20,000 current, ₹2,20,000 owed, ₹7,20,000 total
00:02 +24: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 clears pending interest and reduces principal to ₹4,70,000
00:02 +25: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 at 01-Jan-2019: interest ₹1,12,800, total ₹5,82,800
00:02 +26: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: payment exactly equal to pending interest clears pending interest and leaves principal untouched
00:02 +27: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard clamps principal at zero and flags the excess
00:02 +28: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard a zero principal stops all later accrual
00:02 +29: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard the preview reports the overpayment before saving
00:02 +30: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation reduces principal and leaves pending interest untouched
00:02 +31: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation flags overpayment when the payment exceeds principal
00:02 +32: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation clears part of the pending interest and keeps principal
00:02 +33: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation flags overpayment beyond the pending interest
00:02 +34: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date apply in (createdAt, id) order and accrue interest only once
00:02 +35: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date order changes the split but never the final balances
00:02 +36: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date id breaks a tie when createdAt is identical
00:02 +37: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch deleting a payment restores the full interest owed
00:02 +38: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch editing the amount changes the split
00:02 +39: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch soft-deleted payments are ignored, live ones still count
00:02 +40: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan stops at its settled date, not at today
00:02 +41: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan still replays the payments it already holds
00:02 +42: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual settled status without a settled date is not treated as settled
00:02 +43: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates an as-of date before the loan start accrues nothing
00:02 +44: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates a loan with no payments and today == start date has zero interest
00:02 +45: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals raw totals keep paise precision
00:02 +46: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_1 rounds the payable total to the nearest rupee
00:02 +47: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_10 rounds the payable total to the nearest ten rupees
00:02 +48: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps every period and payment appears with running balances
00:02 +49: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps pending interest never compounds
00:02 +50: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps a two year period with no payments accrues linearly
00:02 +51: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps borrow loans carry their direction through the snapshot
00:02 +52: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects non-positive amounts
00:02 +53: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects a payment dated before the loan start
00:02 +54: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks payments on a settled loan until it is reopened
00:02 +55: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks moving the start date past an existing payment
00:02 +56: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks a settled date before the loan start
00:02 +57: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blank person names are rejected
00:02 +58: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules the calculator refuses an inconsistent ledger
00:02 +59: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form reports the exact split and the balances after saving
00:02 +60: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form replaces the payment being edited instead of double counting
00:02 +61: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:02 +62: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization keeps the denominator positive
00:02 +63: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization zero always normalizes to 0/1
00:02 +64: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization rejects a zero denominator
00:02 +65: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact 10% p.a. / 12 stays 1/120, never a float
00:02 +66: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact compound growth (1.24)^2 is exactly 1.5376
00:02 +67: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact pow(0) is one and pow(1) is the value itself
00:02 +68: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact rejects negative exponents
00:02 +69: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact multiply and divide keep exactness
00:02 +70: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact division by zero throws
00:02 +71: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact comparison uses cross multiplication
00:02 +72: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise rounds .5 up, below .5 down
00:02 +73: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise ₹1,00,000 at 10% p.a. for one month is ₹833.33
00:02 +74: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise negative ties round away from zero
00:02 +75: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise whole rupees rounding
00:02 +76: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month ₹5,00,000 at 2%/month, 01-Jan-2017 -> 16-Jan-2017 is ₹5,000
00:02 +77: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month same-day accrual is exactly zero
00:02 +78: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month zero principal accrues nothing
00:02 +79: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹5,00,000 at 2%/month for 12 months is ₹1,20,000
00:02 +80: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹4,70,000 at 2%/month for 12 months is ₹1,12,800
00:02 +81: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption OFF
00:02 +82: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption ON
00:02 +83: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest half-yearly compounding over 18 months has no partial period
00:02 +84: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest quarterly compounding over 18 months
00:02 +85: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest monthly compounding for 12 months is exact to the paise
00:02 +86: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest partial period with leftover days uses a 195/30 factor
00:02 +87: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest exemption ON only changes the partial period
00:02 +88: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for 12 months is exactly ₹10,000
00:02 +89: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for one month is ₹833.33 (1/120, not a decimal)
00:02 +90: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 12% p.a. for 6 months is exactly ₹6,000
00:02 +91: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision the monthly ratio of 10% p.a. is exactly 1/120
00:02 +92: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 2 rupees per hundred per month == 1/50
00:02 +93: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 1.25% per month (rateScaled 12500) is exactly 1/80
00:02 +94: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 28 Feb accrues a full month
00:02 +95: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 29 Feb (leap year) accrues a full month
00:02 +96: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 31 Mar accrues exactly two months
00:03 +97: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: daysInMonth handles leap years
00:03 +98: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 1 month lands on the last day of February
00:03 +99: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 2 months returns to the 31st of March
00:03 +100: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 13 months crosses the year boundary
00:03 +101: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) a normal day is unaffected by clamping
00:03 +102: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) time components are ignored (date-only)
00:03 +103: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) whole years
00:03 +104: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) half a month is exactly 1/2, not 0.5-ish
00:03 +105: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 28 Feb is exactly 1 month
00:03 +106: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 29 Feb in a leap year is 1 month
00:03 +107: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 31 Mar is exactly 2 months
00:03 +108: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leftover days are counted from the clamped anchor
00:03 +109: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leap year adds an extra day between 28 Feb and 1 Mar
00:03 +110: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) years + months + days decompose correctly
00:03 +111: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) same start and end date is a zero period
00:03 +112: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) rejects an end date before the start date
00:03 +113: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip formats as YYYY-MM-DD with zero padding
00:03 +114: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip parses back to the same date-only value
00:03 +115: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip strips local time when parsing to date-only
00:03 +116: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip rejects impossible and malformed dates
00:03 +117: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString formats whole rupees with two decimals
00:03 +118: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString pads single-digit paise
00:03 +119: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString keeps the sign for negative amounts
00:03 +120: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise accepts whole rupees and up to two decimals
00:03 +121: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise rejects anything else
00:03 +122: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise round-trips through the input formatter
00:03 +123: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString omits the fraction when it is zero
00:03 +124: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString keeps the fraction otherwise
00:03 +125: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers rateToInputString trims trailing zeros only
00:03 +126: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled accepts at most four decimals
00:03 +127: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled rejects malformed or over-precise input
00:03 +128: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers round-trips a village rate exactly
00:03 +129: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: roundHalfUpToStep half rounds up, below half rounds down
00:03 +130: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: the ledger starts with audit rows for the loan and the payment
00:03 +131: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting one history entry removes only that log row
00:03 +132: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting all history empties the table and leaves the ledger intact
00:03 +133: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:04 +134: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip encode then decode reproduces every record exactly
00:04 +135: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip money stays integer paise through the round-trip
00:04 +136: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip Devanagari names survive the round-trip
00:04 +137: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip null optionals are preserved as null, not dropped
00:04 +138: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip a settled loan keeps its settled date
00:04 +139: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip an empty ledger round-trips
00:04 +140: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip the document declares its format and version
00:04 +141: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip soft-deleted rows are preserved so history is not lost
00:04 +142: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input non-JSON text
00:04 +143: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a JSON array instead of an object
00:04 +144: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a different app's backup
00:04 +145: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a backup from a newer app version
00:04 +146: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a loan pointing at a person that is not in the file
00:04 +147: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a payment pointing at a loan that is not in the file
00:04 +148: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a payment dated before its loan starts
00:04 +149: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an impossible calendar date
00:04 +150: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a malformed date string
00:04 +151: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an unknown enum code
00:04 +152: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a non-positive loan principal
00:04 +153: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a non-positive payment amount
00:04 +154: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a negative rate
00:04 +155: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a blank person name
00:04 +156: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a wrong field type names the offending field
00:04 +157: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an empty person name is rejected
00:04 +158: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input all accepted enum codes decode cleanly
00:04 +159: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a full export round-trips every table
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#19     _runZoned (dart:async/zone_api.dart:162:18)
#20     runZoned (dart:async/zone_api.dart:91:10)
#21     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#22     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#23     _runZoned (dart:async/zone_api.dart:162:18)
#24     runZoned (dart:async/zone_api.dart:91:10)
#25     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#26     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +160: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the backup document carries version, timestamp and app version
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#19     _runZoned (dart:async/zone_api.dart:162:18)
#20     runZoned (dart:async/zone_api.dart:91:10)
#21     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#22     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#23     _runZoned (dart:async/zone_api.dart:162:18)
#24     runZoned (dart:async/zone_api.dart:91:10)
#25     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#26     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +161: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: no amount in the file is grouped with display commas
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#19     _runZoned (dart:async/zone_api.dart:162:18)
#20     runZoned (dart:async/zone_api.dart:91:10)
#21     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#22     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#23     _runZoned (dart:async/zone_api.dart:162:18)
#24     runZoned (dart:async/zone_api.dart:91:10)
#25     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#26     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +162: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: security the biometric flag never reaches the file
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:432:40)
#19     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#20     _runZoned (dart:async/zone_api.dart:162:18)
#21     runZoned (dart:async/zone_api.dart:91:10)
#22     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#23     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#24     _runZoned (dart:async/zone_api.dart:162:18)
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +163: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: security a restored file cannot switch biometric unlock on
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:432:40)
#19     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#20     _runZoned (dart:async/zone_api.dart:162:18)
#21     runZoned (dart:async/zone_api.dart:91:10)
#22     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#23     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#24     _runZoned (dart:async/zone_api.dart:162:18)
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +164: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a v1 backup without the new sections still restores
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:432:40)
#19     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#20     _runZoned (dart:async/zone_api.dart:162:18)
#21     runZoned (dart:async/zone_api.dart:91:10)
#22     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#23     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#24     _runZoned (dart:async/zone_api.dart:162:18)
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +165: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a backup from a newer app is refused
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:432:40)
#19     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#20     _runZoned (dart:async/zone_api.dart:162:18)
#21     runZoned (dart:async/zone_api.dart:91:10)
#22     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#23     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#24     _runZoned (dart:async/zone_api.dart:162:18)
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +166: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing corrupt JSON is rejected before the database is touched
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:432:40)
#19     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#20     _runZoned (dart:async/zone_api.dart:162:18)
#21     runZoned (dart:async/zone_api.dart:91:10)
#22     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#23     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#24     _runZoned (dart:async/zone_api.dart:162:18)
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +167: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a payment pointing at an unknown loan is rejected
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:432:40)
#19     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#20     _runZoned (dart:async/zone_api.dart:162:18)
#21     runZoned (dart:async/zone_api.dart:91:10)
#22     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#23     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#24     _runZoned (dart:async/zone_api.dart:162:18)
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +168: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a failure halfway through the insert rolls the whole restore back
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:432:40)
#19     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#20     _runZoned (dart:async/zone_api.dart:162:18)
#21     runZoned (dart:async/zone_api.dart:91:10)
#22     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#23     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#24     _runZoned (dart:async/zone_api.dart:162:18)
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:05 +169: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the export filename carries a timestamp to the second
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:2893:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:350:24)
#6      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:31:20)
#7      Declarer._runSetUps.<anonymous closure> (package:test_api/src/backend/declarer.dart:434:61)
#8      Future.forEach.<anonymous closure> (dart:async/future.dart:695:26)
#9      Future.doWhile.<anonymous closure> (dart:async/future.dart:753:26)
#10     StackZoneSpecification._registerUnaryCallback.<anonymous closure>.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:36)
#11     StackZoneSpecification._run (package:stack_trace/src/stack_zone_specification.dart:207:15)
#12     StackZoneSpecification._registerUnaryCallback.<anonymous closure> (package:stack_trace/src/stack_zone_specification.dart:127:24)
#13     Zone.runUnaryGuarded (dart:async/zone.dart:486:14)
#14     Zone.bindUnaryCallbackGuarded.<anonymous closure> (dart:async/zone.dart:620:28)
#15     Future.doWhile (dart:async/future.dart:770:18)
#16     Future.forEach (dart:async/future.dart:693:12)
#17     Declarer._runSetUps (package:test_api/src/backend/declarer.dart:434:18)
#18     Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:252:21)
#19     _runZoned (dart:async/zone_api.dart:162:18)
#20     runZoned (dart:async/zone_api.dart:91:10)
#21     Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:17)
#22     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#23     _runZoned (dart:async/zone_api.dart:162:18)
#24     runZoned (dart:async/zone_api.dart:91:10)
#25     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#26     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:07 +170: /home/runner/work/Byaj/Byaj/test/data/pdf_statement_test.dart: bundled regular and bold font chains cover Latin, rupee and Hindi
00:07 +171: /home/runner/work/Byaj/Byaj/test/data/pdf_statement_test.dart: generates a PDF for a Devanagari person with a loan and payment
00:07 +172: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a calculation is stored exactly as it was computed
00:07 +173: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a double-tapped CALCULATE does not write a second row
00:07 +174: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a different calculation is kept alongside the first
00:07 +175: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording the list the screen shows is newest first
00:07 +176: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording two calculations saved in the same millisecond still order by id
00:07 +177: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording recording writes no audit row
00:07 +178: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting deleting one calculation leaves the ledger untouched
00:07 +179: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting deleting all calculations leaves the ledger untouched
00:07 +180: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting the ledger still works after the calculator history is cleared
00:07 +181: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration the schema is at version 2
00:07 +182: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration upgrading from v1 creates the calculator history table
00:07 +183: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration upgrading from v1 keeps every existing ledger row
00:12 +184: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:12 +185: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:12 +186: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:13 +187: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing 7, 10 and 12 digits all group the Indian way
00:13 +188: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing every keystroke from 1 to 12 digits is accepted
00:13 +189: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing the 13th digit is refused, not wrapped or truncated silently
00:13 +190: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing leading zeroes collapse, so 007 reads as 7
00:13 +191: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling pasting a long number lands the caret at the end
00:13 +192: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling inserting in the middle keeps the caret after the new digit
00:13 +193: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling backspacing the last digit re-groups without locking up
00:13 +194: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling clearing the field is allowed
00:13 +195: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise two decimals survive grouping
00:13 +196: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise a third decimal is dropped
00:13 +197: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise the parser strips commas before touching the money path
00:13 +198: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise grouping is idempotent, so re-formatting is a no-op
00:13 +199: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping the ladder of magnitudes
00:13 +200: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping the user’s own figures read the way they wrote them
00:13 +201: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping zero, negatives and paise
00:13 +202: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping grouping does not follow the UI language
00:13 +203: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping twelve integer digits still group
00:13 +204: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: the symbol-free forms formatMoneyBare keeps grouping and paise for PDF columns
00:13 +205: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: the symbol-free forms formatRupeesOnly drops the paise but keeps the commas
00:13 +206: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: display and input agree the grouped field text and the label show the same digits
00:13 +207: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: amount search grouping is irrelevant to a search
00:13 +208: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: amount search both spellings of an amount find the same row
00:13 +209: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: what must NOT be grouped rates stay plain
00:13 +210: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: what must NOT be grouped grouping is a no-op below a thousand
00:13 +211: /home/runner/work/Byaj/Byaj/test/ui/event_color_test.dart: all history event colors are semantic and legible
00:13 +212: /home/runner/work/Byaj/Byaj/test/ui/event_color_test.dart: all history event colors are semantic and legible
00:14 +213: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in en Brightness.light
══╡ EXCEPTION CAUGHT BY FLUTTER TEST FRAMEWORK ╞════════════════════════════════════════════════════
The following TestFailure was thrown running a test:
Expected: exactly 2 matching candidates
  Actual: _TypeWidgetFinder:<Found 0 widgets with type "DropdownButton<dynamic>": []>
   Which: means none were found but some were expected

When the exception was thrown, this was the stack:
#4      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart:32:9)
<asynchronous suspension>
#5      testWidgets.<anonymous closure>.<anonymous closure> (package:flutter_test/src/widget_tester.dart:192:15)
<asynchronous suspension>
#6      TestWidgetsFlutterBinding._runTestBody (package:flutter_test/src/binding.dart:1968:5)
<asynchronous suspension>
<asynchronous suspension>
(elided one frame from package:stack_trace)

This was caught by the test expectation on the following line:
  file:///home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart line 32
The test description was:
  three history controls fit at 360dp in en Brightness.light
════════════════════════════════════════════════════════════════════════════════════════════════════
00:15 +213 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:15 +213 -1: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in en Brightness.light [E]
  Test failed. See exception logs above.
  The test description was: three history controls fit at 360dp in en Brightness.light
  
00:15 +213 -1: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in en Brightness.dark
══╡ EXCEPTION CAUGHT BY FLUTTER TEST FRAMEWORK ╞════════════════════════════════════════════════════
The following TestFailure was thrown running a test:
Expected: exactly 2 matching candidates
  Actual: _TypeWidgetFinder:<Found 0 widgets with type "DropdownButton<dynamic>": []>
   Which: means none were found but some were expected

When the exception was thrown, this was the stack:
#4      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart:32:9)
<asynchronous suspension>
#5      testWidgets.<anonymous closure>.<anonymous closure> (package:flutter_test/src/widget_tester.dart:192:15)
<asynchronous suspension>
#6      TestWidgetsFlutterBinding._runTestBody (package:flutter_test/src/binding.dart:1968:5)
<asynchronous suspension>
<asynchronous suspension>
(elided one frame from package:stack_trace)

This was caught by the test expectation on the following line:
  file:///home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart line 32
The test description was:
  three history controls fit at 360dp in en Brightness.dark
════════════════════════════════════════════════════════════════════════════════════════════════════
00:15 +213 -2: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:15 +213 -2: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in en Brightness.dark [E]
  Test failed. See exception logs above.
  The test description was: three history controls fit at 360dp in en Brightness.dark
  
00:16 +213 -2: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in hi Brightness.light
══╡ EXCEPTION CAUGHT BY FLUTTER TEST FRAMEWORK ╞════════════════════════════════════════════════════
The following TestFailure was thrown running a test:
Expected: exactly 2 matching candidates
  Actual: _TypeWidgetFinder:<Found 0 widgets with type "DropdownButton<dynamic>": []>
   Which: means none were found but some were expected

When the exception was thrown, this was the stack:
#4      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart:32:9)
<asynchronous suspension>
#5      testWidgets.<anonymous closure>.<anonymous closure> (package:flutter_test/src/widget_tester.dart:192:15)
<asynchronous suspension>
#6      TestWidgetsFlutterBinding._runTestBody (package:flutter_test/src/binding.dart:1968:5)
<asynchronous suspension>
<asynchronous suspension>
(elided one frame from package:stack_trace)

This was caught by the test expectation on the following line:
  file:///home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart line 32
The test description was:
  three history controls fit at 360dp in hi Brightness.light
════════════════════════════════════════════════════════════════════════════════════════════════════
00:16 +213 -3: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:16 +213 -3: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in hi Brightness.light [E]
  Test failed. See exception logs above.
  The test description was: three history controls fit at 360dp in hi Brightness.light
  
00:16 +214 -3: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in hi Brightness.dark
══╡ EXCEPTION CAUGHT BY FLUTTER TEST FRAMEWORK ╞════════════════════════════════════════════════════
The following TestFailure was thrown running a test:
Expected: exactly 2 matching candidates
  Actual: _TypeWidgetFinder:<Found 0 widgets with type "DropdownButton<dynamic>": []>
   Which: means none were found but some were expected

When the exception was thrown, this was the stack:
#4      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart:32:9)
<asynchronous suspension>
#5      testWidgets.<anonymous closure>.<anonymous closure> (package:flutter_test/src/widget_tester.dart:192:15)
<asynchronous suspension>
#6      TestWidgetsFlutterBinding._runTestBody (package:flutter_test/src/binding.dart:1968:5)
<asynchronous suspension>
<asynchronous suspension>
(elided one frame from package:stack_trace)

This was caught by the test expectation on the following line:
  file:///home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart line 32
The test description was:
  three history controls fit at 360dp in hi Brightness.dark
════════════════════════════════════════════════════════════════════════════════════════════════════
00:16 +214 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField is wired as a four-digit obscured numeric field
00:16 +214 -4: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in hi Brightness.dark [E]
  Test failed. See exception logs above.
  The test description was: three history controls fit at 360dp in hi Brightness.dark
  
00:16 +215 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: lock screen unlocks on the fourth correct digit, with no submit button
00:16 +216 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: lock screen a wrong PIN errors and clears the field for an instant retry
00:16 +217 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates remove without a PIN shows a message, not a prompt
00:16 +218 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates removal verifies the PIN and disables biometrics
00:17 +219 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates turning Biometric Unlock off needs the current PIN
00:17 +220 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:17 +221 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:17 +222 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:17 +223 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:18 +224 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +225 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +226 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +227 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +228 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +229 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +230 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +231 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +232 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +233 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +234 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +235 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +236 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +237 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +238 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +239 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +240 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:19 +241 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:20 +242 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:20 +243 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:21 +244 -4: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
10:18 +244 -5: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options [E]
  TimeoutException after 0:10:00.000000: Test timed out after 10 minutes.
  dart:isolate  _RawReceivePort._handleMessage
  
10:18 +244 -5: Some tests failed.

Failing tests:
  /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in en Brightness.dark
  /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in en Brightness.light
  /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in hi Brightness.dark
  /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in hi Brightness.light
  /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
--> exit=1
FAILED: Test (exit 1)

===================================================================
### Build release APK
===================================================================
$ flutter build apk --release
Upgrading build.gradle.kts
Running Gradle task 'assembleRelease'...                        
Loading package information...                                                  
Loading local repository...                                                     
[                                       ] 3% Loading local repository...        
[                                       ] 3% Fetch remote repository...         
[=                                      ] 3% Fetch remote repository...         
[=                                      ] 4% Fetch remote repository...         
[=                                      ] 5% Fetch remote repository...         
[==                                     ] 5% Fetch remote repository...         
[==                                     ] 6% Fetch remote repository...         
[==                                     ] 7% Fetch remote repository...         
[==                                     ] 7% Computing updates...               
[===                                    ] 8% Computing updates...               
[===                                    ] 10% Computing updates...              
[===                                    ] 10% Installing NDK (Side by side) 28.2
[===                                    ] 10% Downloading android-ndk-r28c-linux
[====                                   ] 10% Downloading android-ndk-r28c-linux
[====                                   ] 11% Downloading android-ndk-r28c-linux
[====                                   ] 12% Downloading android-ndk-r28c-linux
[=====                                  ] 13% Downloading android-ndk-r28c-linux
[=====                                  ] 14% Downloading android-ndk-r28c-linux
[=====                                  ] 15% Downloading android-ndk-r28c-linux
[======                                 ] 15% Downloading android-ndk-r28c-linux
[======                                 ] 16% Downloading android-ndk-r28c-linux
[======                                 ] 17% Downloading android-ndk-r28c-linux
[=======                                ] 18% Downloading android-ndk-r28c-linux
[=======                                ] 19% Downloading android-ndk-r28c-linux
[=======                                ] 20% Downloading android-ndk-r28c-linux
[========                               ] 20% Downloading android-ndk-r28c-linux
[========                               ] 21% Downloading android-ndk-r28c-linux
[========                               ] 22% Downloading android-ndk-r28c-linux
[=========                              ] 23% Downloading android-ndk-r28c-linux
[=========                              ] 24% Downloading android-ndk-r28c-linux
[=========                              ] 25% Downloading android-ndk-r28c-linux
[==========                             ] 25% Downloading android-ndk-r28c-linux
[==========                             ] 26% Downloading android-ndk-r28c-linux
[==========                             ] 27% Downloading android-ndk-r28c-linux
[===========                            ] 28% Downloading android-ndk-r28c-linux
[===========                            ] 29% Downloading android-ndk-r28c-linux
[===========                            ] 30% Downloading android-ndk-r28c-linux
[============                           ] 30% Downloading android-ndk-r28c-linux
[============                           ] 31% Downloading android-ndk-r28c-linux
[============                           ] 32% Downloading android-ndk-r28c-linux
[============                           ] 33% Downloading android-ndk-r28c-linux
[============                           ] 33% Unzipping...                      
[============                           ] 33% Unzipping... android-ndk-r28c/    
[============                           ] 33% Unzipping... android-ndk-r28c/READ
[=============                          ] 33% Unzipping... android-ndk-r28c/READ
[=============                          ] 33% Unzipping... android-ndk-r28c/meta
[=============                          ] 33% Unzipping... android-ndk-r28c/shad
[=============                          ] 33% Unzipping... android-ndk-r28c/ndk-
[=============                          ] 33% Unzipping... android-ndk-r28c/wrap
[=============                          ] 33% Unzipping... android-ndk-r28c/ndk-
[=============                          ] 33% Unzipping... android-ndk-r28c/tool
[=============                          ] 34% Unzipping... android-ndk-r28c/tool
[=============                          ] 35% Unzipping... android-ndk-r28c/tool
[==============                         ] 35% Unzipping... android-ndk-r28c/tool
[==============                         ] 36% Unzipping... android-ndk-r28c/tool
[==============                         ] 37% Unzipping... android-ndk-r28c/tool
[===============                        ] 38% Unzipping... android-ndk-r28c/tool
[===============                        ] 39% Unzipping... android-ndk-r28c/tool
[===============                        ] 40% Unzipping... android-ndk-r28c/tool
[================                       ] 40% Unzipping... android-ndk-r28c/tool
[================                       ] 41% Unzipping... android-ndk-r28c/tool
[================                       ] 42% Unzipping... android-ndk-r28c/tool
[=================                      ] 43% Unzipping... android-ndk-r28c/tool
[=================                      ] 44% Unzipping... android-ndk-r28c/tool
[=================                      ] 45% Unzipping... android-ndk-r28c/tool
[==================                     ] 45% Unzipping... android-ndk-r28c/tool
[==================                     ] 46% Unzipping... android-ndk-r28c/tool
[==================                     ] 47% Unzipping... android-ndk-r28c/tool
[===================                    ] 48% Unzipping... android-ndk-r28c/tool
[===================                    ] 49% Unzipping... android-ndk-r28c/tool
[===================                    ] 50% Unzipping... android-ndk-r28c/tool
[====================                   ] 50% Unzipping... android-ndk-r28c/tool
[====================                   ] 51% Unzipping... android-ndk-r28c/tool
[====================                   ] 52% Unzipping... android-ndk-r28c/tool
[=====================                  ] 53% Unzipping... android-ndk-r28c/tool
[=====================                  ] 54% Unzipping... android-ndk-r28c/tool
[=====================                  ] 54% Unzipping... android-ndk-r28c/buil
[=====================                  ] 54% Unzipping... android-ndk-r28c/sour
[=====================                  ] 54% Unzipping... android-ndk-r28c/NOTI
[=====================                  ] 54% Unzipping... android-ndk-r28c/ndk-
[=====================                  ] 54% Unzipping... android-ndk-r28c/NOTI
[=====================                  ] 54% Unzipping... android-ndk-r28c/pyth
[=====================                  ] 54% Unzipping... android-ndk-r28c/preb
[=====================                  ] 54% Unzipping... android-ndk-r28c/ndk-
[=====================                  ] 54% Unzipping... android-ndk-r28c/sour
[=====================                  ] 54% Unzipping... android-ndk-r28c/simp
[=====================                  ] 55% Unzipping... android-ndk-r28c/simp
[=====================                  ] 55% Unzipping... android-ndk-r28c/CHAN
[=======================================] 100% Unzipping... android-ndk-r28c/CHA

Unhandled exception:
By default, this package downloads a pre-compiled SQLite library.
This failed (attepted to download https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.9.2/libsqlite3.arm.android.so).
For alternatives to downloading SQLite, see https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html
Original cause: Unexpected response code: 618 jwt:expired
#0      PrecompiledFromGithubAssets._fetchFromSource (package:sqlite3/src/hook/compile/description.dart:334:9)
<asynchronous suspension>
#1      PrecompiledBinary.fetch.<anonymous closure>.<anonymous closure> (package:sqlite3/src/hook/compile/description.dart:215:9)
<asynchronous suspension>

  Building assets for package:sqlite3 failed.
  build.dart returned with exit code: 255.
  To reproduce run:
  (cd /home/runner/.pub-cache/hosted/pub.dev/sqlite3-3.9.2/; /opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/bin/cache/dart-sdk/bin/dart --packages=/home/runner/work/Byaj/Byaj/.dart_tool/package_config.json /home/runner/work/Byaj/Byaj/.dart_tool/hooks_runner/sqlite3/8964f36ed8/hook.dill --config=/home/runner/work/Byaj/Byaj/.dart_tool/hooks_runner/sqlite3/8964f36ed8/input.json )
  stderr:
  Unhandled exception:
By default, this package downloads a pre-compiled SQLite library.
This failed (attepted to download https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.9.2/libsqlite3.arm.android.so).
For alternatives to downloading SQLite, see https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html
Original cause: Unexpected response code: 618 jwt:expired
#0      PrecompiledFromGithubAssets._fetchFromSource (package:sqlite3/src/hook/compile/description.dart:334:9)
<asynchronous suspension>
#1      PrecompiledBinary.fetch.<anonymous closure>.<anonymous closure> (package:sqlite3/src/hook/compile/description.dart:215:9)
<asynchronous suspension>

  stdout:


Target build_hooks failed: Error: Building native assets failed. See the logs for more details.


FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':app:compileFlutterBuildRelease' (registered by plugin 'com.android.internal.application').
> Process 'command '/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/bin/flutter'' finished with non-zero exit value 1

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 3m 45s
Running Gradle task 'assembleRelease'...                          226.0s
Gradle task assembleRelease failed with exit code 1
--> exit=1
FAILED: Build release APK (exit 1)

===================================================================
### APK artifacts
===================================================================

===================================================================
### Verify the APK is a valid Android package
===================================================================
APK not produced at build/app/outputs/flutter-apk/app-release.apk

===================================================================
### Build split-per-ABI release APKs
===================================================================
$ flutter build apk --release --split-per-abi
Running Gradle task 'assembleRelease'...                        
Font asset "MaterialIcons-Regular.otf" was tree-shaken, reducing it from 1645184 to 9560 bytes (99.4% reduction). Tree-shaking can be disabled by providing the --no-tree-shake-icons flag when building your app.
Caught exception: Already watching path: /opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_tools/gradle
Checking the license for package CMake 3.22.1 in /usr/local/lib/android/sdk/licenses
License for package CMake 3.22.1 accepted.
Preparing "Install CMake 3.22.1 v.3.22.1".
"Install CMake 3.22.1 v.3.22.1" ready.
Installing CMake 3.22.1 in /usr/local/lib/android/sdk/cmake/3.22.1
"Install CMake 3.22.1 v.3.22.1" complete.
"Install CMake 3.22.1 v.3.22.1" finished.
Running Gradle task 'assembleRelease'...                           61.1s
✓ Built build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk (23.1MB)
✓ Built build/app/outputs/flutter-apk/app-arm64-v8a-release.apk (24.7MB)
✓ Built build/app/outputs/flutter-apk/app-x86_64-release.apk (26.1MB)
--> exit=0

===================================================================
### Verify the arm64-v8a split APK
===================================================================
APK OK: 445 entries, ABIs ['arm64-v8a'], 12 flutter assets
bundled Devanagari fonts: ['assets/flutter_assets/assets/fonts/NotoSansDevanagari-Bold.ttf', 'assets/flutter_assets/assets/fonts/NotoSansDevanagari-Regular.ttf']
size_bytes=24728961

===================================================================
### Assert the merged release manifest has no INTERNET permission
===================================================================
manifest: build/app/intermediates/merged_manifests/release/processReleaseManifest/arm64-v8a/AndroidManifest.xml
--- permissions declared ---
android:name="android.permission.USE_BIOMETRIC"
android:name="android.permission.USE_FINGERPRINT"
PASS: no INTERNET permission in merged release manifest

===================================================================
### Summary
===================================================================
FAILED=1
```
