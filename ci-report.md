# CI build report

run: 46562114769 - commit 1ad6dd723d1fc4ab77dfd19685ca53992213a28d - ref arena/650487fa-byaj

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
Got dependencies.
Upgrading analysis_options.yaml to exclude build and platform directories.
Wrote 27 files.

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
Framework • revision ae9b586f34 (12 days ago) • 2026-11-18 17:01:07 -0800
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
  39s compiling builders/aot
  0s drift_dev on 252 inputs; lib/app_info.dart
  2s drift_dev on 252 inputs: 1 output; spent 1s sdk; lib/data/backup/backup_codec.dart
  4s drift_dev on 252 inputs: 6 output; spent 2s analyzing, 1s sdk; lib/data/mappers.dart
  9s drift_dev on 252 inputs: 18 output; spent 6s analyzing, 1s resolving, 1s sdk; lib/features/calculator/calculator_page.dart
  12s drift_dev on 252 inputs: 19 output; spent 8s analyzing, 2s resolving, 1s sdk; lib/features/history/history_page.dart
  13s drift_dev on 252 inputs: 81 output, 4 no-op; spent 9s analyzing, 2s resolving, 1s sdk; lib/features/ledger/loan_form_page.dart
  13s drift_dev on 252 inputs: 63 skipped, 122 output, 67 no-op; spent 9s analyzing, 2s resolving, 1s sdk
  0s source_gen:combining_builder on 126 inputs; lib/app_info.dart
  0s source_gen:combining_builder on 126 inputs: 63 skipped, 1 output, 62 no-op
  Built with build_runner/aot in 52s; wrote 123 outputs.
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
total 120
drwxr-xr-x 2 runner runner  4096 Dec  1 02:35 .
drwxr-xr-x 9 runner runner  4096 Dec  1 02:34 ..
-rw-r--r-- 1 runner runner 11823 Dec  1 02:34 app_en.arb
-rw-r--r-- 1 runner runner 17744 Dec  1 02:34 app_hi.arb
-rw-r--r-- 1 runner runner 38292 Dec  1 02:36 app_localizations.dart
-rw-r--r-- 1 runner runner 15193 Dec  1 02:36 app_localizations_en.dart
-rw-r--r-- 1 runner runner 21106 Dec  1 02:36 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Analyzing Byaj...                                               
No issues found! (ran in 12.2s)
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
00:00 +4: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +5: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +6: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +7: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +8: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +9: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +10: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +11: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +12: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +13: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +14: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +15: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +16: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +17: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +18: /home/runner/work/Byaj/Byaj/test/widget_test.dart: lend and borrow stay visually distinct
00:01 +19: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:01 +20: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple paying ₹20,000 leaves principal ₹5,00,000 and pending ₹1,00,000
00:01 +21: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple at 01-Jan-2019: ₹1,20,000 current, ₹2,20,000 owed, ₹7,20,000 total
00:01 +22: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 clears pending interest and reduces principal to ₹4,70,000
00:01 +23: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 at 01-Jan-2019: interest ₹1,12,800, total ₹5,82,800
00:01 +24: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: payment exactly equal to pending interest clears pending interest and leaves principal untouched
00:01 +25: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard clamps principal at zero and flags the excess
00:01 +26: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard a zero principal stops all later accrual
00:01 +27: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard the preview reports the overpayment before saving
00:01 +28: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation reduces principal and leaves pending interest untouched
00:01 +29: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation flags overpayment when the payment exceeds principal
00:01 +30: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation clears part of the pending interest and keeps principal
00:01 +31: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation flags overpayment beyond the pending interest
00:01 +32: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date apply in (createdAt, id) order and accrue interest only once
00:01 +33: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date order changes the split but never the final balances
00:01 +34: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date id breaks a tie when createdAt is identical
00:01 +35: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch deleting a payment restores the full interest owed
00:01 +36: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch editing the amount changes the split
00:01 +37: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch soft-deleted payments are ignored, live ones still count
00:01 +38: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan stops at its settled date, not at today
00:01 +39: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan still replays the payments it already holds
00:01 +40: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual settled status without a settled date is not treated as settled
00:01 +41: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates an as-of date before the loan start accrues nothing
00:01 +42: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates a loan with no payments and today == start date has zero interest
00:01 +43: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals raw totals keep paise precision
00:01 +44: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_1 rounds the payable total to the nearest rupee
00:01 +45: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_10 rounds the payable total to the nearest ten rupees
00:01 +46: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps every period and payment appears with running balances
00:01 +47: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps pending interest never compounds
00:01 +48: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps a two year period with no payments accrues linearly
00:01 +49: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps borrow loans carry their direction through the snapshot
00:01 +50: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects non-positive amounts
00:01 +51: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +52: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +53: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +54: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +55: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +56: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +57: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +58: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +59: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +60: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization keeps the denominator positive
00:01 +61: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization zero always normalizes to 0/1
00:01 +62: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization rejects a zero denominator
00:01 +63: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact 10% p.a. / 12 stays 1/120, never a float
00:01 +64: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact compound growth (1.24)^2 is exactly 1.5376
00:01 +65: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact pow(0) is one and pow(1) is the value itself
00:01 +66: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact rejects negative exponents
00:01 +67: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact multiply and divide keep exactness
00:01 +68: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact division by zero throws
00:01 +69: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact comparison uses cross multiplication
00:01 +70: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise rounds .5 up, below .5 down
00:01 +71: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise ₹1,00,000 at 10% p.a. for one month is ₹833.33
00:01 +72: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise negative ties round away from zero
00:01 +73: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise whole rupees rounding
00:01 +74: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month ₹5,00,000 at 2%/month, 01-Jan-2017 -> 16-Jan-2017 is ₹5,000
00:01 +75: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month same-day accrual is exactly zero
00:01 +76: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month zero principal accrues nothing
00:01 +77: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹5,00,000 at 2%/month for 12 months is ₹1,20,000
00:01 +78: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹4,70,000 at 2%/month for 12 months is ₹1,12,800
00:01 +79: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption OFF
00:01 +80: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption ON
00:01 +81: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest half-yearly compounding over 18 months has no partial period
00:01 +82: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest quarterly compounding over 18 months
00:01 +83: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest monthly compounding for 12 months is exact to the paise
00:01 +84: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest partial period with leftover days uses a 195/30 factor
00:01 +85: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest exemption ON only changes the partial period
00:01 +86: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for 12 months is exactly ₹10,000
00:01 +87: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for one month is ₹833.33 (1/120, not a decimal)
00:01 +88: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 12% p.a. for 6 months is exactly ₹6,000
00:01 +89: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision the monthly ratio of 10% p.a. is exactly 1/120
00:01 +90: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 2 rupees per hundred per month == 1/50
00:01 +91: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 1.25% per month (rateScaled 12500) is exactly 1/80
00:01 +92: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 28 Feb accrues a full month
00:01 +93: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 29 Feb (leap year) accrues a full month
00:01 +94: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 31 Mar accrues exactly two months
00:02 +95: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: daysInMonth handles leap years
00:02 +96: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 1 month lands on the last day of February
00:02 +97: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 2 months returns to the 31st of March
00:02 +98: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 13 months crosses the year boundary
00:02 +99: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) a normal day is unaffected by clamping
00:02 +100: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) time components are ignored (date-only)
00:02 +101: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) whole years
00:02 +102: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) half a month is exactly 1/2, not 0.5-ish
00:02 +103: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 28 Feb is exactly 1 month
00:02 +104: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 29 Feb in a leap year is 1 month
00:02 +105: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 31 Mar is exactly 2 months
00:02 +106: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leftover days are counted from the clamped anchor
00:02 +107: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leap year adds an extra day between 28 Feb and 1 Mar
00:02 +108: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) years + months + days decompose correctly
00:02 +109: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) same start and end date is a zero period
00:02 +110: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) rejects an end date before the start date
00:02 +111: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip formats as YYYY-MM-DD with zero padding
00:02 +112: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip parses back to the same date-only value
00:02 +113: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip strips local time when parsing to date-only
00:02 +114: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip rejects impossible and malformed dates
00:02 +115: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString formats whole rupees with two decimals
00:02 +116: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString pads single-digit paise
00:02 +117: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString keeps the sign for negative amounts
00:02 +118: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise accepts whole rupees and up to two decimals
00:02 +119: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise rejects anything else
00:02 +120: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise round-trips through the input formatter
00:02 +121: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString omits the fraction when it is zero
00:02 +122: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString keeps the fraction otherwise
00:02 +123: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers rateToInputString trims trailing zeros only
00:02 +124: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled accepts at most four decimals
00:02 +125: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled rejects malformed or over-precise input
00:02 +126: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers round-trips a village rate exactly
00:02 +127: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: roundHalfUpToStep half rounds up, below half rounds down
00:03 +128: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: the ledger starts with audit rows for the loan and the payment
00:03 +129: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: the ledger starts with audit rows for the loan and the payment
00:03 +130: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip money stays integer paise through the round-trip
00:03 +131: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting one history entry removes only that log row
00:03 +132: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting one history entry removes only that log row
00:03 +133: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting one history entry removes only that log row
00:03 +134: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting one history entry removes only that log row
00:03 +135: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting one history entry removes only that log row
00:03 +136: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting one history entry removes only that log row
00:03 +137: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting one history entry removes only that log row
00:03 +138: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input non-JSON text
00:03 +139: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting all history empties the table and leaves the ledger intact
00:03 +140: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting all history empties the table and leaves the ledger intact
00:03 +141: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting all history empties the table and leaves the ledger intact
00:03 +142: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting all history empties the table and leaves the ledger intact
00:03 +143: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting all history empties the table and leaves the ledger intact
00:03 +144: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting all history empties the table and leaves the ledger intact
00:03 +145: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a payment dated before its loan starts
00:03 +146: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an impossible calendar date
00:03 +147: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:03 +148: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:03 +149: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:03 +150: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:03 +151: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:03 +152: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:03 +153: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:03 +154: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a wrong field type names the offending field
00:03 +155: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an empty person name is rejected
00:03 +156: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input all accepted enum codes decode cleanly
00:03 +157: loading /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart
00:04 +157: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a full export round-trips every table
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
00:04 +157 -1: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a calculation is stored exactly as it was computed
00:04 +157 -1: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a full export round-trips every table [E]
  Expected: <50000000>
    Actual: <5000000>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/data/backup_roundtrip_test.dart 94:5           main.<fn>
  
00:04 +157 -1: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the backup document carries version, timestamp and app version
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
00:04 +158 -1: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a calculation is stored exactly as it was computed
00:04 +158 -1: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: no amount in the file is grouped with display commas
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
00:04 +158 -2: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a calculation is stored exactly as it was computed
00:04 +158 -2: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: no amount in the file is grouped with display commas [E]
  Expected: contains '"amountPaise": 2000000'
    Actual: '{\n'
              '  "format": "byaj-book",\n'
              '  "version": 2,\n'
              '  "backupVersion": 2,\n'
              '  "appVersion": "1.1.0",\n'
              '  "exportedAt": "2026-12-01T02:36:38.398847Z",\n'
              '  "exportedAtMs": 1796092598398,\n'
              '  "persons": [\n'
              '    {\n'
              '      "id": 1,\n'
              '      "name": "Ramesh Yadav",\n'
              '      "phone": null,\n'
              '      "notes": null,\n'
              '      "isDeleted": false,\n'
              '      "createdAtMs": 1796092598373\n'
              '    }\n'
              '  ],\n'
              '  "loans": [\n'
              '    {\n'
              '      "id": 1,\n'
              '      "personId": 1,\n'
              '      "direction": "LEND",\n'
              '      "originalPrincipalPaise": 5000000,\n'
              '      "startDate": "2023-01-01",\n'
              '      "rateScaled": 20000,\n'
              '      "rateMode": "MONTHLY_RUPEES",\n'
              '      "interestType": "SIMPLE",\n'
              '      "compoundingFreq": "YEARLY",\n'
              '      "compoundExemption": false,\n'
              '      "rounding": "NONE",\n'
              '      "status": "ACTIVE",\n'
              '      "settledDate": null,\n'
              '      "notes": null,\n'
              '      "isDeleted": false,\n'
              '      "createdAtMs": 1796092598378\n'
              '    }\n'
              '  ],\n'
              '  "payments": [\n'
              '    {\n'
              '      "id": 1,\n'
              '      "loanId": 1,\n'
              '      "date": "2023-06-01",\n'
              '      "amountPaise": 200000,\n'
              '      "allocationRule": "INTEREST_FIRST",\n'
              '      "note": null,\n'
              '      "isDeleted": false,\n'
              '      "createdAtMs": 1796092598381\n'
              '    }\n'
              '  ],\n'
              '  "logs": [\n'
              '    {\n'
              '      "id": 1,\n'
              '      "timestampMs": 1796092598379,\n'
              '      "personId": 1,\n'
              '      "personNameSnapshot": "Ramesh Yadav",\n'
              '      "loanId": 1,\n'
              '      "direction": "LEND",\n'
              '      "type": "LOAN_CREATED",\n'
              '      "amountPaise": 5000000,\n'
              '      "beforePrincipalPaise": 0,\n'
              '      "beforePendingInterestPaise": 0,\n'
              '      "afterPrincipalPaise": 5000000,\n'
              '      "afterPendingInterestPaise": 0,\n'
              '      "note": null\n'
              '    },\n'
              '    {\n'
              '      "id": 2,\n'
              '      "timestampMs": 1796092598383,\n'
              '      "personId": 1,\n'
              '      "personNameSnapshot": "Ramesh Yadav",\n'
              '      "loanId": 1,\n'
              '      "direction": "LEND",\n'
              '      "type": "PAYMENT_ADDED",\n'
              '      "amountPaise": 200000,\n'
              '      "beforePrincipalPaise": 5000000,\n'
              '      "beforePendingInterestPaise": 1200000,\n'
              '      "afterPrincipalPaise": 5000000,\n'
              '      "afterPendingInterestPaise": 1000000,\n'
              '      "note": null\n'
              '    }\n'
              '  ],\n'
              '  "calculatorHistory": [\n'
              '    {\n'
              '      "id": 1,\n'
              '      "createdAtMs": 1704153600000,\n'
              '      "principalPaise": 12000000,\n'
              '      "rateScaled": 20000,\n'
              '      "rateMode": "MONTHLY_RUPEES",\n'
              '      "givenDate": "2023-01-01",\n'
              '      "returnDate": "2024-01-01",\n'
              '      "durationYears": 1,\n'
              '      "durationMonths": 0,\n'
              '      "durationDays": 0,\n'
              '      "interestPaise": 2880000,\n'
              '      "totalPaise": 14880000\n'
              '    },\n'
              '    {\n'
              '      "id": 2,\n'
              '      "createdAtMs": 1704240000000,\n'
              '      "principalPaise": 9000000,\n'
              '      "rateScaled": 15000,\n'
              '      "rateMode": "ANNUAL_PERCENT",\n'
              '      "givenDate": "2023-02-01",\n'
              '      "returnDate": "2023-08-01",\n'
              '      "durationYears": 0,\n'
              '      "durationMonths": 6,\n'
              '      "durationDays": 0,\n'
              '      "interestPaise": 675000,\n'
              '      "totalPaise": 9675000\n'
              '    }\n'
              '  ]\n'
              '}'
     Which: does not contain '"amountPaise": 2000000'
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/data/backup_roundtrip_test.dart 123:5          main.<fn>
  
00:04 +158 -2: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: security the biometric flag never reaches the file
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
00:04 +159 -2: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: security the biometric flag never reaches the file
00:04 +160 -2: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a double-tapped CALCULATE does not write a second row
00:04 +161 -2: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: security a restored file cannot switch biometric unlock on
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
00:04 +161 -3: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: security a restored file cannot switch biometric unlock on
00:04 +162 -3: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a v1 backup without the new sections still restores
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
00:04 +162 -3: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a different calculation is kept alongside the first [E]
  Expected: not <2>
    Actual: <2>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/data/calculator_history_test.dart 140:7        main.<fn>.<fn>
  
00:04 +163 -3: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording the list is newest first
00:04 +163 -3: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a backup from a newer app is refused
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
00:04 +163 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a backup from a newer app is refused
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:04 +163 -4: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording the list is newest first [E]
  Expected: [3000000, 2000000, 1000000]
    Actual: MappedListIterable<CalculatorHistoryRow, int>:[1000000, 2000000, 3000000]
     Which: at location [0] is <1000000> instead of <3000000>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/data/calculator_history_test.dart 149:7        main.<fn>.<fn>
  
00:04 +164 -4: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording recording writes no audit row
00:04 +164 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing corrupt JSON is rejected before the database is touched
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
00:04 +165 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing corrupt JSON is rejected before the database is touched
#23     Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:17)
#24     _runZoned (dart:async/zone_api.dart:162:18)
#25     runZoned (dart:async/zone_api.dart:91:10)
#26     Invoker._waitForOutstandingCallbacks (package:test_api/src/backend/invoker.dart:314:5)
#27     Invoker._onRun.<anonymous closure>.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/invoker.dart:457:21)
<asynchronous suspension>
This warning will only appear on debug builds.
00:04 +166 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing corrupt JSON is rejected before the database is touched
00:04 +167 -4: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting deleting all calculations leaves the ledger untouched
00:04 +167 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a payment pointing at an unknown loan is rejected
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
00:04 +168 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a payment pointing at an unknown loan is rejected
00:04 +169 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a payment pointing at an unknown loan is rejected
00:04 +170 -4: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration the schema is at version 2
00:04 +170 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a failure halfway through the insert rolls the whole restore back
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
00:04 +171 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a failure halfway through the insert rolls the whole restore back
00:04 +172 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a failure halfway through the insert rolls the whole restore back
00:04 +173 -4: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration upgrading from v1 keeps every existing ledger row
00:04 +173 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the export filename carries a timestamp to the second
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
00:04 +174 -4: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the export filename carries a timestamp to the second
00:04 +175 -4: loading /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart
00:05 +175 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:05 +176 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing 7, 10 and 12 digits all group the Indian way
00:05 +177 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing every keystroke from 1 to 12 digits is accepted
00:05 +178 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing the 13th digit is refused, not wrapped or truncated silently
00:05 +179 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing leading zeroes collapse, so 007 reads as 7
00:05 +180 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling pasting a long number lands the caret at the end
00:05 +181 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling inserting in the middle keeps the caret after the new digit
00:05 +182 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling backspacing the last digit re-groups without locking up
00:05 +183 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling clearing the field is allowed
00:05 +184 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise two decimals survive grouping
00:05 +185 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise a third decimal is dropped
00:05 +186 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise the parser strips commas before touching the money path
00:05 +187 -4: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise grouping is idempotent, so re-formatting is a no-op
00:05 +188 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping the ladder of magnitudes
00:05 +189 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping the user’s own figures read the way they wrote them
00:05 +190 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping zero, negatives and paise
00:05 +191 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping grouping does not follow the UI language
00:05 +192 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: Indian 3-2-2 display grouping twelve integer digits still group
00:05 +193 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: the symbol-free forms formatMoneyBare keeps grouping and paise for PDF columns
00:05 +194 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: the symbol-free forms formatRupeesOnly drops the paise but keeps the commas
00:05 +195 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: display and input agree the grouped field text and the label show the same digits
00:05 +196 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: amount search grouping is irrelevant to a search
00:05 +197 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: amount search both spellings of an amount find the same row
00:05 +198 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: what must NOT be grouped rates stay plain
00:05 +199 -4: /home/runner/work/Byaj/Byaj/test/ui/format_test.dart: what must NOT be grouped grouping is a no-op below a thousand
00:10 +200 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +201 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +202 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +203 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +204 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +205 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +206 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +207 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +208 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +209 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +210 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +211 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +212 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +213 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:11 +214 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:11 +215 -4: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form a blank field validates
00:11 +216 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField is wired as a four-digit obscured numeric field
00:11 +217 -4: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form nine digits are refused and the field still holds them
00:11 +218 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: lock screen unlocks on the fourth correct digit, with no submit button
00:11 +219 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: lock screen unlocks on the fourth correct digit, with no submit button
00:11 +220 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: lock screen a wrong PIN errors and clears the field for an instant retry
00:11 +221 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates turning Biometric Unlock off needs the current PIN
00:12 +222 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates cancelling the PIN prompt leaves Biometric Unlock on
00:12 +223 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates changing the PIN asks for the old one first
00:12 +224 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +225 -4: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:13 +226 -4: Some tests failed.

Failing tests:
  /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a full export round-trips every table
  /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: no amount in the file is grouped with display commas
  /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a different calculation is kept alongside the first
  /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording the list is newest first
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

Font asset "MaterialIcons-Regular.otf" was tree-shaken, reducing it from 1645184 to 9288 bytes (99.4% reduction). Tree-shaking can be disabled by providing the --no-tree-shake-icons flag when building your app.
Caught exception: Already watching path: /opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_tools/gradle
Checking the license for package CMake 3.22.1 in /usr/local/lib/android/sdk/licenses
License for package CMake 3.22.1 accepted.
Preparing "Install CMake 3.22.1 v.3.22.1".
"Install CMake 3.22.1 v.3.22.1" ready.
Installing CMake 3.22.1 in /usr/local/lib/android/sdk/cmake/3.22.1
"Install CMake 3.22.1 v.3.22.1" complete.
"Install CMake 3.22.1 v.3.22.1" finished.
Running Gradle task 'assembleRelease'...                          347.2s
✓ Built build/app/outputs/flutter-apk/app-release.apk (68.4MB)
--> exit=0

===================================================================
### APK artifacts
===================================================================
-rw-r--r-- 1 runner runner 68398717 Dec  1 02:42 build/app/outputs/apk/release/app-release.apk
-rw-r--r-- 1 runner runner 68398717 Dec  1 02:42 build/app/outputs/flutter-apk/app-release.apk

===================================================================
### Verify the APK is a valid Android package
===================================================================
APK OK: 444 entries, ABIs ['arm64-v8a', 'armeabi-v7a', 'x86_64'], 9 flutter assets
bundled Devanagari fonts: ['assets/flutter_assets/assets/fonts/NotoSansDevanagari-Bold.ttf', 'assets/flutter_assets/assets/fonts/NotoSansDevanagari-Regular.ttf']
size_bytes=68398717

===================================================================
### Build split-per-ABI release APKs
===================================================================
$ flutter build apk --release --split-per-abi
Running Gradle task 'assembleRelease'...                        
Font asset "MaterialIcons-Regular.otf" was tree-shaken, reducing it from 1645184 to 9288 bytes (99.4% reduction). Tree-shaking can be disabled by providing the --no-tree-shake-icons flag when building your app.
Caught exception: Already watching path: /opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_tools/gradle
Running Gradle task 'assembleRelease'...                           34.0s
✓ Built build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk (22.2MB)
✓ Built build/app/outputs/flutter-apk/app-arm64-v8a-release.apk (23.8MB)
✓ Built build/app/outputs/flutter-apk/app-x86_64-release.apk (25.2MB)
--> exit=0

===================================================================
### Verify the arm64-v8a split APK
===================================================================
APK OK: 436 entries, ABIs ['arm64-v8a'], 9 flutter assets
bundled Devanagari fonts: ['assets/flutter_assets/assets/fonts/NotoSansDevanagari-Bold.ttf', 'assets/flutter_assets/assets/fonts/NotoSansDevanagari-Regular.ttf']
size_bytes=23840505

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
