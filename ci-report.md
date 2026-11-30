# CI build report

run: 46384502265 - commit e2a4a16754ceed9808b46a2d5eb2d8eacf746b53 - ref arena/650487fa-byaj

```text

===================================================================
### Generate Android platform scaffolding
===================================================================
$ flutter create --org dev.byajbook --project-name byaj_book --platforms=android .
Recreating project ....
  byaj_book.iml (created)
  android/gradle/wrapper/gradle-wrapper.properties (created)
  android/.gitignore (created)
  android/app/src/main/res/drawable-v21/launch_background.xml (created)
  android/app/src/main/res/drawable/launch_background.xml (created)
  android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png (created)
  android/app/src/main/res/values-night/styles.xml (created)
  android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png (created)
  android/app/src/main/res/mipmap-hdpi/ic_launcher.png (created)
  android/app/src/main/res/values/styles.xml (created)
  android/app/src/main/res/mipmap-mdpi/ic_launcher.png (created)
  android/app/src/main/res/mipmap-xhdpi/ic_launcher.png (created)
  android/app/src/debug/AndroidManifest.xml (created)
  android/app/src/profile/AndroidManifest.xml (created)
  android/settings.gradle.kts (created)
  android/gradle.properties (created)
  android/byaj_book_android.iml (created)
  android/build.gradle.kts (created)
  android/app/build.gradle.kts (created)
  .idea/libraries/KotlinJavaRuntime.xml (created)
  .idea/libraries/Dart_SDK.xml (created)
  .idea/modules.xml (created)
  .idea/workspace.xml (created)
  .idea/runConfigurations/main_dart.xml (created)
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
Framework • revision ae9b586f34 (11 days ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (12 days ago) • 2026-11-18 01:50:07.000Z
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
byaj_book 1.0.0+1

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
- local_auth_android 2.3.0 [flutter flutter_plugin_android_lifecycle intl local_auth_platform_interface meta]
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
  27s compiling builders/aot
  0s drift_dev on 180 inputs; lib/data/backup/backup_codec.dart
  1s drift_dev on 180 inputs: 1 output; lib/data/backup/backup_service.dart
  3s drift_dev on 180 inputs: 5 output; spent 2s analyzing; lib/data/mappers.dart
  7s drift_dev on 180 inputs: 16 output; spent 5s analyzing, 1s resolving; lib/features/history/history_page.dart
  9s drift_dev on 180 inputs: 17 output; spent 6s analyzing, 1s resolving; lib/features/ledger/ledger_page.dart
  9s drift_dev on 180 inputs: 45 skipped, 89 output, 46 no-op; spent 7s analyzing, 1s resolving
  0s source_gen:combining_builder on 90 inputs; lib/data/backup/backup_codec.dart
  0s source_gen:combining_builder on 90 inputs: 45 skipped, 1 output, 44 no-op
  Built with build_runner/aot in 37s; wrote 90 outputs.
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
total 88
drwxr-xr-x 2 runner runner  4096 Nov 30 08:46 .
drwxr-xr-x 9 runner runner  4096 Nov 30 08:46 ..
-rw-r--r-- 1 runner runner  7994 Nov 30 08:46 app_en.arb
-rw-r--r-- 1 runner runner 11954 Nov 30 08:46 app_hi.arb
-rw-r--r-- 1 runner runner 30855 Nov 30 08:47 app_localizations.dart
-rw-r--r-- 1 runner runner 11344 Nov 30 08:47 app_localizations_en.dart
-rw-r--r-- 1 runner runner 15284 Nov 30 08:47 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Analyzing Byaj...                                               

  error • The named parameter 'fontFallback' isn't defined. Try correcting the name to an existing named parameter's name, or defining a named parameter with the name 'fontFallback' • lib/data/export/pdf_export.dart:105:9 • undefined_named_parameter
  error • The named parameter 'bold' isn't defined. Try correcting the name to an existing named parameter's name, or defining a named parameter with the name 'bold' • lib/data/export/pdf_export.dart:106:9 • undefined_named_parameter
   info • Unnecessary braces in a string interpolation. Try removing the braces • lib/data/export/pdf_export.dart:124:14 • unnecessary_brace_in_string_interps
  error • The named parameter 'fontFallback' isn't defined. Try correcting the name to an existing named parameter's name, or defining a named parameter with the name 'fontFallback' • lib/data/export/pdf_export.dart:270:27 • undefined_named_parameter
  error • The named parameter 'bold' isn't defined. Try correcting the name to an existing named parameter's name, or defining a named parameter with the name 'bold' • lib/data/export/pdf_export.dart:270:58 • undefined_named_parameter
  error • The named parameter 'header' isn't defined. Try correcting the name to an existing named parameter's name, or defining a named parameter with the name 'header' • lib/data/export/pdf_export.dart:437:7 • undefined_named_parameter
  error • The named parameter 'oddCellDecoration' isn't defined. Try correcting the name to an existing named parameter's name, or defining a named parameter with the name 'oddCellDecoration' • lib/data/export/pdf_export.dart:451:7 • undefined_named_parameter
warning • Unused import: '../../ui/format.dart'. Try removing the import directive • lib/features/ledger/ledger_page.dart:6:8 • unused_import
warning • The value of the local variable 'summariesAsync' isn't used. Try removing the variable or using it • lib/features/ledger/ledger_page.dart:64:11 • unused_local_variable
  error • The getter 'platform' isn't defined for the type 'FilePicker'. Try importing the library that defines 'platform', correcting the name to the name of an existing getter, or defining a getter or field named 'platform' • lib/features/settings/settings_page.dart:49:37 • undefined_getter
   info • Don't use 'BuildContext's across async gaps. Try rewriting the code to not use the 'BuildContext', or guard the use with a 'mounted' check • lib/features/settings/settings_page.dart:68:16 • use_build_context_synchronously
  error • The type 'AppLifecycleState' isn't exhaustively matched by the switch cases since it doesn't match the pattern 'AppLifecycleState.inactive'. Try adding a default case or cases that match 'AppLifecycleState.inactive' • lib/main.dart:44:5 • non_exhaustive_switch_statement
warning • The value of the local variable 'locked' isn't used. Try removing the variable or using it • lib/main.dart:56:11 • unused_local_variable
  error • Undefined name 'lockStatus'. Try correcting the name to one that is defined, or defining the name • lib/main.dart:70:13 • undefined_identifier
  error • Undefined name 'LockStatus'. Try correcting the name to one that is defined, or defining the name • lib/main.dart:70:27 • undefined_identifier
  error • The named parameter 'options' isn't defined. Try correcting the name to an existing named parameter's name, or defining a named parameter with the name 'options' • lib/state/lock_controller.dart:119:7 • undefined_named_parameter
  error • The name 'AuthenticationOptions' isn't a class. Try correcting the name to match an existing class • lib/state/lock_controller.dart:119:22 • creation_with_non_type
warning • Unused import: 'widgets.dart'. Try removing the import directive • lib/ui/lock_screen.dart:9:8 • unused_import

18 issues found. (ran in 9.1s)
--> exit=1
FAILED: Analyze (exit 1)

===================================================================
### Test
===================================================================
$ flutter test --reporter expanded
00:00 +0: loading /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart
00:00 +0: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:00 +1: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:00 +2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:00 +3: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:00 +4: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:00 +5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:00 +6: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:00 +7: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:00 +8: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact rejects negative exponents
00:00 +9: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple paying ₹20,000 leaves principal ₹5,00,000 and pending ₹1,00,000
00:00 +10: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact multiply and divide keep exactness
00:00 +11: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple at 01-Jan-2019: ₹1,20,000 current, ₹2,20,000 owed, ₹7,20,000 total
00:00 +12: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple at 01-Jan-2019: ₹1,20,000 current, ₹2,20,000 owed, ₹7,20,000 total
00:00 +13: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact comparison uses cross multiplication
00:00 +14: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 clears pending interest and reduces principal to ₹4,70,000
00:00 +15: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise rounds .5 up, below .5 down
00:00 +16: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 at 01-Jan-2019: interest ₹1,12,800, total ₹5,82,800
00:00 +17: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise ₹1,00,000 at 10% p.a. for one month is ₹833.33
00:00 +18: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: payment exactly equal to pending interest clears pending interest and leaves principal untouched
00:00 +19: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise negative ties round away from zero
00:00 +20: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard clamps principal at zero and flags the excess
00:00 +21: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard clamps principal at zero and flags the excess
00:00 +22: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard a zero principal stops all later accrual
00:00 +23: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard the preview reports the overpayment before saving
00:00 +24: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation reduces principal and leaves pending interest untouched
00:00 +25: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation flags overpayment when the payment exceeds principal
00:00 +26: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation clears part of the pending interest and keeps principal
00:00 +27: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation flags overpayment beyond the pending interest
00:00 +28: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date apply in (createdAt, id) order and accrue interest only once
00:00 +29: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date order changes the split but never the final balances
00:00 +30: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date id breaks a tie when createdAt is identical
00:00 +31: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch deleting a payment restores the full interest owed
00:00 +32: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch editing the amount changes the split
00:00 +33: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch soft-deleted payments are ignored, live ones still count
00:00 +34: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan stops at its settled date, not at today
00:00 +35: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan still replays the payments it already holds
00:00 +36: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual settled status without a settled date is not treated as settled
00:00 +37: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates an as-of date before the loan start accrues nothing
00:00 +38: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates a loan with no payments and today == start date has zero interest
00:00 +39: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals raw totals keep paise precision
00:00 +40: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_1 rounds the payable total to the nearest rupee
00:00 +41: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_10 rounds the payable total to the nearest ten rupees
00:00 +42: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps every period and payment appears with running balances
00:00 +43: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps pending interest never compounds
00:00 +44: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps a two year period with no payments accrues linearly
00:00 +45: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps borrow loans carry their direction through the snapshot
00:00 +46: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects non-positive amounts
00:00 +47: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects a payment dated before the loan start
00:00 +48: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks payments on a settled loan until it is reopened
00:00 +49: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks moving the start date past an existing payment
00:00 +50: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks a settled date before the loan start
00:00 +51: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blank person names are rejected
00:00 +52: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules the calculator refuses an inconsistent ledger
00:00 +53: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form reports the exact split and the balances after saving
00:00 +54: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form replaces the payment being edited instead of double counting
00:00 +55: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: daysInMonth handles leap years
00:00 +56: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 1 month lands on the last day of February
00:00 +57: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 2 months returns to the 31st of March
00:00 +58: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 13 months crosses the year boundary
00:00 +59: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) a normal day is unaffected by clamping
00:00 +60: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) time components are ignored (date-only)
00:00 +61: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) whole years
00:00 +62: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) half a month is exactly 1/2, not 0.5-ish
00:00 +63: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 28 Feb is exactly 1 month
00:00 +64: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 29 Feb in a leap year is 1 month
00:00 +65: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 31 Mar is exactly 2 months
00:00 +66: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leftover days are counted from the clamped anchor
00:00 +67: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leap year adds an extra day between 28 Feb and 1 Mar
00:00 +68: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) years + months + days decompose correctly
00:00 +69: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) same start and end date is a zero period
00:00 +70: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) rejects an end date before the start date
00:00 +71: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip formats as YYYY-MM-DD with zero padding
00:00 +72: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip parses back to the same date-only value
00:00 +73: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip strips local time when parsing to date-only
00:00 +74: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip rejects impossible and malformed dates
00:00 +75: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString formats whole rupees with two decimals
00:00 +76: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString pads single-digit paise
00:00 +77: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString keeps the sign for negative amounts
00:00 +78: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise accepts whole rupees and up to two decimals
00:00 +79: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise rejects anything else
00:00 +80: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise round-trips through the input formatter
00:00 +81: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString omits the fraction when it is zero
00:00 +82: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString keeps the fraction otherwise
00:00 +83: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers rateToInputString trims trailing zeros only
00:00 +84: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled accepts at most four decimals
00:00 +85: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled rejects malformed or over-precise input
00:00 +86: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers round-trips a village rate exactly
00:00 +87: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: roundHalfUpToStep half rounds up, below half rounds down
00:00 +88: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month ₹5,00,000 at 2%/month, 01-Jan-2017 -> 16-Jan-2017 is ₹5,000
00:00 +89: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month same-day accrual is exactly zero
00:00 +90: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month zero principal accrues nothing
00:00 +91: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹5,00,000 at 2%/month for 12 months is ₹1,20,000
00:00 +92: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹4,70,000 at 2%/month for 12 months is ₹1,12,800
00:00 +93: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption OFF
00:00 +94: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption ON
00:00 +95: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest half-yearly compounding over 18 months has no partial period
00:00 +96: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest quarterly compounding over 18 months
00:00 +97: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest monthly compounding for 12 months is exact to the paise
00:00 +98: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest partial period with leftover days uses a 195/30 factor
00:00 +99: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest exemption ON only changes the partial period
00:00 +100: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for 12 months is exactly ₹10,000
00:00 +101: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for one month is ₹833.33 (1/120, not a decimal)
00:00 +102: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 12% p.a. for 6 months is exactly ₹6,000
00:00 +103: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision the monthly ratio of 10% p.a. is exactly 1/120
00:00 +104: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 2 rupees per hundred per month == 1/50
00:00 +105: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 1.25% per month (rateScaled 12500) is exactly 1/80
00:00 +106: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 28 Feb accrues a full month
00:00 +107: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 29 Feb (leap year) accrues a full month
00:00 +108: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 31 Mar accrues exactly two months
00:01 +109: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Noto Sans Devanagari is registered as a fallback, not the primary font
00:01 +110: /home/runner/work/Byaj/Byaj/test/widget_test.dart: money text uses tabular figures so columns line up
00:01 +111: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +112: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +113: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +114: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +115: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +116: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +117: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +118: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +119: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +120: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +121: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +122: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +123: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +124: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +125: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +126: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +127: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +128: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +129: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +130: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +131: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +132: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +133: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +134: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +135: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +136: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:01 +137: /home/runner/work/Byaj/Byaj/test/widget_test.dart: lend and borrow stay visually distinct
00:01 +138: All tests passed!
--> exit=0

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

lib/main.dart:70:13: Error: The getter 'lockStatus' isn't defined for the type '_ByajBookAppState'.
 - '_ByajBookAppState' is from 'package:byaj_book/main.dart' ('lib/main.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'lockStatus'.
      home: lockStatus == LockStatus.locked
            ^^^^^^^^^^
lib/main.dart:70:27: Error: The getter 'LockStatus' isn't defined for the type '_ByajBookAppState'.
 - '_ByajBookAppState' is from 'package:byaj_book/main.dart' ('lib/main.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'LockStatus'.
      home: lockStatus == LockStatus.locked
                          ^^^^^^^^^^
lib/state/lock_controller.dart:119:22: Error: Not a constant expression.
      options: const AuthenticationOptions(
                     ^^^^^^^^^^^^^^^^^^^^^
lib/state/lock_controller.dart:119:7: Error: No named parameter with the name 'options'.
      options: const AuthenticationOptions(
      ^^^^^^^
lib/features/settings/settings_page.dart:49:37: Error: Member not found: 'platform'.
    final result = await FilePicker.platform.pickFiles(
                                    ^^^^^^^^
lib/data/export/pdf_export.dart:105:9: Error: No named parameter with the name 'fontFallback'.
        fontFallback: [regular, bold],
        ^^^^^^^^^^^^
../../../.pub-cache/hosted/pub.dev/pdf-3.13.1/lib/src/widgets/theme.dart:30:11: Context: Found this candidate, but the arguments don't match.
  factory ThemeData({
          ^
lib/data/export/pdf_export.dart:270:27: Error: No named parameter with the name 'fontFallback'.
      theme: pw.ThemeData(fontFallback: [regular, bold], bold: bold),
                          ^^^^^^^^^^^^
../../../.pub-cache/hosted/pub.dev/pdf-3.13.1/lib/src/widgets/theme.dart:30:11: Context: Found this candidate, but the arguments don't match.
  factory ThemeData({
          ^
lib/data/export/pdf_export.dart:437:7: Error: No named parameter with the name 'header'.
      header: headers,
      ^^^^^^
../../../.pub-cache/hosted/pub.dev/pdf-3.13.1/lib/src/widgets/table_helper.dart:42:16: Context: Found this candidate, but the arguments don't match.
  static Table fromTextArray({
               ^^^^^^^^^^^^^
lib/main.dart:44:13: Error: The type 'AppLifecycleState' is not exhaustively matched by the switch cases since it doesn't match 'AppLifecycleState.inactive'.
 - 'AppLifecycleState' is from 'dart:ui'.
Try adding a default case or cases that match 'AppLifecycleState.inactive'.
    switch (state) {
            ^
Target kernel_snapshot_program failed: Exception


FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':app:compileFlutterBuildRelease' (registered by plugin 'com.android.internal.application').
> Process 'command '/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/bin/flutter'' finished with non-zero exit value 1

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 3m 4s
Running Gradle task 'assembleRelease'...                          184.8s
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
### Assert the merged release manifest has no INTERNET permission
===================================================================
manifest: build/app/intermediates/merged_manifest/release/processReleaseMainManifest/AndroidManifest.xml
--- permissions declared ---
android:name="android.permission.USE_BIOMETRIC"
android:name="android.permission.USE_FINGERPRINT"
PASS: no INTERNET permission in merged release manifest

===================================================================
### Summary
===================================================================
FAILED=1
```
