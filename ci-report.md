# CI build report

run: 46422968794 - commit 2a432a68d1a3610f8991231ccd1ad2c71f0e6125 - ref arena/650487fa-byaj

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
  39s compiling builders/aot
  0s drift_dev on 216 inputs; lib/data/backup/backup_codec.dart
  2s drift_dev on 216 inputs: 1 output; spent 1s sdk; lib/data/backup/backup_service.dart
  5s drift_dev on 216 inputs: 5 output; spent 2s analyzing, 1s sdk; lib/data/mappers.dart
  12s drift_dev on 216 inputs: 16 output; spent 8s analyzing, 2s resolving, 1s sdk; lib/features/history/history_page.dart
W drift_dev on test/data/history_delete_test.dart:
  Could not resolve Dart library asset:byaj_book/test/data/history_delete_test.dart
  22:15: Expected to find ';'.
  22:22: Functions must have an explicit list of parameters.
W drift_dev on test/ui/pin_lock_test.dart:
  Could not resolve Dart library asset:byaj_book/test/ui/pin_lock_test.dart
  161:12: Expected to find ';'.
  161:32: Functions must have an explicit list of parameters.
  163:12: Expected to find ';'.
  And 1 more.
  13s drift_dev on 216 inputs: 57 output; spent 9s analyzing, 2s resolving, 1s sdk; lib/data/export/csv_export.dart
W drift_dev on test/data/history_delete_test.dart:
  Could not resolve Dart library asset:byaj_book/test/data/history_delete_test.dart
  22:15: Expected to find ';'.
  22:22: Functions must have an explicit list of parameters.
W drift_dev on test/ui/pin_lock_test.dart:
  Could not resolve Dart library asset:byaj_book/test/ui/pin_lock_test.dart
  161:12: Expected to find ';'.
  161:32: Functions must have an explicit list of parameters.
  163:12: Expected to find ';'.
  And 1 more.
  13s drift_dev on 216 inputs: 54 skipped, 105 output, 57 no-op; spent 9s analyzing, 2s resolving, 1s sdk
  0s source_gen:combining_builder on 108 inputs; lib/data/backup/backup_codec.dart
  0s source_gen:combining_builder on 108 inputs: 54 skipped, 1 output, 53 no-op
  Built with build_runner/aot in 53s; wrote 106 outputs.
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
total 108
drwxr-xr-x 2 runner runner  4096 Nov 30 12:54 .
drwxr-xr-x 9 runner runner  4096 Nov 30 12:53 ..
-rw-r--r-- 1 runner runner  9247 Nov 30 12:53 app_en.arb
-rw-r--r-- 1 runner runner 14015 Nov 30 12:53 app_hi.arb
-rw-r--r-- 1 runner runner 33771 Nov 30 12:55 app_localizations.dart
-rw-r--r-- 1 runner runner 12753 Nov 30 12:55 app_localizations_en.dart
-rw-r--r-- 1 runner runner 17507 Nov 30 12:55 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Analyzing Byaj...                                               

warning • Unused import: 'package:byaj_book/state/secure_store.dart'. Try removing the import directive • lib/state/lock_controller.dart:17:8 • unused_import
  error • The values in a const list literal must be constants. Try removing the keyword 'const' from the list literal • lib/ui/pin_field.dart:33:9 • non_constant_list_element
  error • The constructor being called isn't a const constructor. Try removing 'const' from the constructor invocation • lib/ui/pin_field.dart:34:9 • const_with_non_const
  error • The values in a const list literal must be constants. Try removing the keyword 'const' from the list literal • lib/ui/pin_field.dart:34:9 • non_constant_list_element
   info • The local variable '_dbOrNull' starts with an underscore. Try renaming the variable to not start with an underscore • test/data/history_delete_test.dart:18:16 • no_leading_underscores_for_local_identifiers
warning • The value of the local variable 'get' isn't used. Try removing the variable or using it • test/data/history_delete_test.dart:22:15 • unused_local_variable
  error • Expected to find ';' • test/data/history_delete_test.dart:22:15 • expected_token
  error • Functions must have an explicit list of parameters. Try adding a parameter list • test/data/history_delete_test.dart:22:22 • missing_function_parameters
  error • The method 'select' isn't defined for the type 'AppDatabase Function()'. Try correcting the name to the name of an existing method, or defining a method named 'select' • test/data/history_delete_test.dart:61:26 • undefined_method
  error • The getter 'persons' isn't defined for the type 'AppDatabase Function()'. Try importing the library that defines 'persons', correcting the name to the name of an existing getter, or defining a getter or field named 'persons' • test/data/history_delete_test.dart:61:36 • undefined_getter
  error • The method 'select' isn't defined for the type 'AppDatabase Function()'. Try correcting the name to the name of an existing method, or defining a method named 'select' • test/data/history_delete_test.dart:62:24 • undefined_method
  error • The getter 'loans' isn't defined for the type 'AppDatabase Function()'. Try importing the library that defines 'loans', correcting the name to the name of an existing getter, or defining a getter or field named 'loans' • test/data/history_delete_test.dart:62:34 • undefined_getter
  error • The method 'select' isn't defined for the type 'AppDatabase Function()'. Try correcting the name to the name of an existing method, or defining a method named 'select' • test/data/history_delete_test.dart:63:27 • undefined_method
  error • The getter 'payments' isn't defined for the type 'AppDatabase Function()'. Try importing the library that defines 'payments', correcting the name to the name of an existing getter, or defining a getter or field named 'payments' • test/data/history_delete_test.dart:63:37 • undefined_getter
  error • The method 'select' isn't defined for the type 'AppDatabase Function()'. Try correcting the name to the name of an existing method, or defining a method named 'select' • test/data/history_delete_test.dart:64:23 • undefined_method
  error • The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'. Try importing the library that defines 'transactionLogs', correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs' • test/data/history_delete_test.dart:64:33 • undefined_getter
  error • The method 'select' isn't defined for the type 'AppDatabase Function()'. Try correcting the name to the name of an existing method, or defining a method named 'select' • test/data/history_delete_test.dart:78:27 • undefined_method
  error • The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'. Try importing the library that defines 'transactionLogs', correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs' • test/data/history_delete_test.dart:78:37 • undefined_getter
  error • The method 'select' isn't defined for the type 'AppDatabase Function()'. Try correcting the name to the name of an existing method, or defining a method named 'select' • test/data/history_delete_test.dart:91:32 • undefined_method
  error • The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'. Try importing the library that defines 'transactionLogs', correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs' • test/data/history_delete_test.dart:91:42 • undefined_getter
warning • The value of the local variable 'get' isn't used. Try removing the variable or using it • test/ui/pin_lock_test.dart:161:12 • unused_local_variable
  error • Expected to find ';' • test/ui/pin_lock_test.dart:161:12 • expected_token
  error • Functions must have an explicit list of parameters. Try adding a parameter list • test/ui/pin_lock_test.dart:161:32 • missing_function_parameters
warning • The value of the local variable 'get' isn't used. Try removing the variable or using it • test/ui/pin_lock_test.dart:163:12 • unused_local_variable
  error • Expected to find ';' • test/ui/pin_lock_test.dart:163:12 • expected_token
  error • The name 'get' is already defined. Try renaming one of the declarations • test/ui/pin_lock_test.dart:163:12 • duplicate_definition
  error • Functions must have an explicit list of parameters. Try adding a parameter list • test/ui/pin_lock_test.dart:163:24 • missing_function_parameters
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:184:36 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:186:24 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:191:36 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:197:36 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:200:24 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:205:36 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:223:24 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:228:36 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:243:24 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:257:24 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:286:24 • argument_type_not_assignable
  error • The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.  • test/ui/pin_lock_test.dart:310:24 • argument_type_not_assignable

39 issues found. (ran in 12.6s)
--> exit=1
FAILED: Analyze (exit 1)

===================================================================
### Test
===================================================================
$ flutter test --reporter expanded
00:00 +0: loading /home/runner/work/Byaj/Byaj/test/widget_test.dart
00:00 +0: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Noto Sans Devanagari is registered as a fallback, not the primary font
00:00 +1: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Noto Sans Devanagari is registered as a fallback, not the primary font
00:00 +1 -1: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Noto Sans Devanagari is registered as a fallback, not the primary font
00:00 +2 -1: /home/runner/work/Byaj/Byaj/test/widget_test.dart: both brightnesses are built from a matching palette
00:00 +2 -1: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a stored PIN locks the app on start-up [E]
  Expected: true
    Actual: <false>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/state/lock_controller_test.dart 41:5           main.<fn>
  
00:00 +3 -1: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: setPin stores exactly four digits and disarms the current session
00:00 +4 -1: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: setPin stores exactly four digits and disarms the current session
00:00 +5 -1: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +6 -1: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +7 -1: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +7 -2: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +7 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: verifyPin unlocks on a match and refuses a wrong PIN [E]
  Expected: true
    Actual: <false>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/state/lock_controller_test.dart 90:5           main.<fn>
  
00:00 +7 -3: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +7 -3: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: clearPin refuses a wrong PIN and keeps the stored one [E]
  Expected: true
    Actual: <false>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/state/lock_controller_test.dart 106:5          main.<fn>
  
00:00 +8 -3: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +8 -4: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +8 -4: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards a short background trip stays inside the 30 second grace period [E]
  Expected: true
    Actual: <false>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/state/lock_controller_test.dart 133:7          main.<fn>.<fn>
  
00:00 +9 -4: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +10 -4: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +10 -5: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +10 -5: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate a wrong PIN is a refusal [E]
  Expected: false
    Actual: <true>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/state/lock_controller_test.dart 171:7          main.<fn>.<fn>
  
00:00 +11 -5: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +12 -5: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:00 +13 -5: /home/runner/work/Byaj/Byaj/test/widget_test.dart: lend and borrow stay visually distinct
00:00 +14 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:00 +15 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple paying ₹20,000 leaves principal ₹5,00,000 and pending ₹1,00,000
00:00 +16 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple at 01-Jan-2019: ₹1,20,000 current, ₹2,20,000 owed, ₹7,20,000 total
00:00 +17 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 clears pending interest and reduces principal to ₹4,70,000
00:00 +18 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 at 01-Jan-2019: interest ₹1,12,800, total ₹5,82,800
00:00 +19 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: payment exactly equal to pending interest clears pending interest and leaves principal untouched
00:00 +20 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard clamps principal at zero and flags the excess
00:00 +21 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard a zero principal stops all later accrual
00:00 +22 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard the preview reports the overpayment before saving
00:00 +23 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation reduces principal and leaves pending interest untouched
00:00 +24 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation flags overpayment when the payment exceeds principal
00:00 +25 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation clears part of the pending interest and keeps principal
00:00 +26 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation flags overpayment beyond the pending interest
00:00 +27 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date apply in (createdAt, id) order and accrue interest only once
00:00 +28 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date order changes the split but never the final balances
00:00 +29 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date id breaks a tie when createdAt is identical
00:00 +30 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch deleting a payment restores the full interest owed
00:00 +31 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch editing the amount changes the split
00:00 +32 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch soft-deleted payments are ignored, live ones still count
00:00 +33 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan stops at its settled date, not at today
00:00 +34 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan still replays the payments it already holds
00:00 +35 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual settled status without a settled date is not treated as settled
00:00 +36 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates an as-of date before the loan start accrues nothing
00:00 +37 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates a loan with no payments and today == start date has zero interest
00:00 +38 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals raw totals keep paise precision
00:00 +39 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_1 rounds the payable total to the nearest rupee
00:00 +40 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_10 rounds the payable total to the nearest ten rupees
00:00 +41 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps every period and payment appears with running balances
00:00 +42 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps pending interest never compounds
00:00 +43 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps a two year period with no payments accrues linearly
00:01 +44 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps borrow loans carry their direction through the snapshot
00:01 +45 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects non-positive amounts
00:01 +46 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects a payment dated before the loan start
00:01 +47 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks payments on a settled loan until it is reopened
00:01 +48 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks moving the start date past an existing payment
00:01 +49 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks a settled date before the loan start
00:01 +50 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blank person names are rejected
00:01 +51 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules the calculator refuses an inconsistent ledger
00:01 +52 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form reports the exact split and the balances after saving
00:01 +53 -5: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form replaces the payment being edited instead of double counting
00:01 +54 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:01 +55 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization keeps the denominator positive
00:01 +56 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization zero always normalizes to 0/1
00:01 +57 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization rejects a zero denominator
00:01 +58 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact 10% p.a. / 12 stays 1/120, never a float
00:01 +59 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact compound growth (1.24)^2 is exactly 1.5376
00:01 +60 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact pow(0) is one and pow(1) is the value itself
00:01 +61 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact rejects negative exponents
00:01 +62 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact multiply and divide keep exactness
00:01 +63 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact division by zero throws
00:01 +64 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact comparison uses cross multiplication
00:01 +65 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise rounds .5 up, below .5 down
00:01 +66 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise ₹1,00,000 at 10% p.a. for one month is ₹833.33
00:01 +67 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise negative ties round away from zero
00:01 +68 -5: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise whole rupees rounding
00:01 +69 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month ₹5,00,000 at 2%/month, 01-Jan-2017 -> 16-Jan-2017 is ₹5,000
00:01 +70 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month same-day accrual is exactly zero
00:01 +71 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month zero principal accrues nothing
00:01 +72 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹5,00,000 at 2%/month for 12 months is ₹1,20,000
00:01 +73 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹4,70,000 at 2%/month for 12 months is ₹1,12,800
00:01 +74 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption OFF
00:01 +75 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption ON
00:01 +76 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest half-yearly compounding over 18 months has no partial period
00:01 +77 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest quarterly compounding over 18 months
00:01 +78 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest monthly compounding for 12 months is exact to the paise
00:01 +79 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest partial period with leftover days uses a 195/30 factor
00:01 +80 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest exemption ON only changes the partial period
00:01 +81 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for 12 months is exactly ₹10,000
00:01 +82 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for one month is ₹833.33 (1/120, not a decimal)
00:01 +83 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 12% p.a. for 6 months is exactly ₹6,000
00:01 +84 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision the monthly ratio of 10% p.a. is exactly 1/120
00:01 +85 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 2 rupees per hundred per month == 1/50
00:01 +86 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 1.25% per month (rateScaled 12500) is exactly 1/80
00:01 +87 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 28 Feb accrues a full month
00:01 +88 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 29 Feb (leap year) accrues a full month
00:01 +89 -5: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 31 Mar accrues exactly two months
00:02 +90 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: daysInMonth handles leap years
00:02 +91 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 1 month lands on the last day of February
00:02 +92 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 2 months returns to the 31st of March
00:02 +93 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 13 months crosses the year boundary
00:02 +94 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) a normal day is unaffected by clamping
00:02 +95 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) time components are ignored (date-only)
00:02 +96 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) whole years
00:02 +97 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) half a month is exactly 1/2, not 0.5-ish
00:02 +98 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 28 Feb is exactly 1 month
00:02 +99 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 29 Feb in a leap year is 1 month
00:02 +100 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 31 Mar is exactly 2 months
00:02 +101 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leftover days are counted from the clamped anchor
00:02 +102 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leap year adds an extra day between 28 Feb and 1 Mar
00:02 +103 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) years + months + days decompose correctly
00:02 +104 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) same start and end date is a zero period
00:02 +105 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) rejects an end date before the start date
00:02 +106 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip formats as YYYY-MM-DD with zero padding
00:02 +107 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip parses back to the same date-only value
00:02 +108 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip strips local time when parsing to date-only
00:02 +109 -5: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip rejects impossible and malformed dates
test/data/history_delete_test.dart:22:15: Error: Expected ';' after this.
  AppDatabase get db => _dbOrNull!;
              ^^^
test/data/history_delete_test.dart:22:22: Error: A function declaration needs an explicit list of parameters.
Try adding a parameter list to the function declaration.
  AppDatabase get db => _dbOrNull!;
                     ^^
test/data/history_delete_test.dart:61:36: Error: The getter 'persons' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'persons'.
      persons: (await db.select(db.persons).get()).length,
                                   ^^^^^^^
test/data/history_delete_test.dart:61:26: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing method, or defining a method named 'select'.
      persons: (await db.select(db.persons).get()).length,
                         ^^^^^^
test/data/history_delete_test.dart:62:34: Error: The getter 'loans' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'loans'.
      loans: (await db.select(db.loans).get()).length,
                                 ^^^^^
test/data/history_delete_test.dart:62:24: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing method, or defining a method named 'select'.
      loans: (await db.select(db.loans).get()).length,
                       ^^^^^^
test/data/history_delete_test.dart:63:37: Error: The getter 'payments' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'payments'.
      payments: (await db.select(db.payments).get()).length,
                                    ^^^^^^^^
test/data/history_delete_test.dart:63:27: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing method, or defining a method named 'select'.
      payments: (await db.select(db.payments).get()).length,
                          ^^^^^^
test/data/history_delete_test.dart:64:33: Error: The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs'.
      logs: (await db.select(db.transactionLogs).get()).length,
                                ^^^^^^^^^^^^^^^
test/data/history_delete_test.dart:64:23: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing method, or defining a method named 'select'.
      logs: (await db.select(db.transactionLogs).get()).length,
                      ^^^^^^
test/data/history_delete_test.dart:61:52: Error: A value of type '({dynamic loans, dynamic logs, dynamic payments, dynamic persons})' can't be returned from an async function with return type 'Future<({int loans, int logs, int payments, int persons})>'.
 - 'Future' is from 'dart:async'.
      persons: (await db.select(db.persons).get()).length,
                                                   ^
test/data/history_delete_test.dart:78:37: Error: The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs'.
    final logs = await db.select(db.transactionLogs).get();
                                    ^^^^^^^^^^^^^^^
test/data/history_delete_test.dart:78:27: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing method, or defining a method named 'select'.
    final logs = await db.select(db.transactionLogs).get();
                          ^^^^^^
test/data/history_delete_test.dart:91:42: Error: The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs'.
    final remaining = await db.select(db.transactionLogs).get();
                                         ^^^^^^^^^^^^^^^
test/data/history_delete_test.dart:91:32: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
 - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing method, or defining a method named 'select'.
    final remaining = await db.select(db.transactionLogs).get();
                               ^^^^^^
00:02 +110 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString formats whole rupees with two decimals
00:02 +111 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString pads single-digit paise
00:02 +112 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString keeps the sign for negative amounts
00:02 +113 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise accepts whole rupees and up to two decimals
00:02 +114 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise rejects anything else
00:02 +115 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise round-trips through the input formatter
00:02 +116 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString omits the fraction when it is zero
00:02 +117 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString keeps the fraction otherwise
00:02 +118 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers rateToInputString trims trailing zeros only
00:02 +119 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled accepts at most four decimals
00:02 +120 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled rejects malformed or over-precise input
00:02 +121 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers round-trips a village rate exactly
00:02 +122 -5: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: roundHalfUpToStep half rounds up, below half rounds down
00:02 +123 -6: loading /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart [E]
  Failed to load "/home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart":
  Compilation failed for testPath=/home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: test/data/history_delete_test.dart:22:15: Error: Expected ';' after this.
    AppDatabase get db => _dbOrNull!;
                ^^^
  test/data/history_delete_test.dart:22:22: Error: A function declaration needs an explicit list of parameters.
  Try adding a parameter list to the function declaration.
    AppDatabase get db => _dbOrNull!;
                       ^^
  test/data/history_delete_test.dart:61:36: Error: The getter 'persons' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing getter, or defining a getter or field named 'persons'.
        persons: (await db.select(db.persons).get()).length,
                                     ^^^^^^^
  test/data/history_delete_test.dart:61:26: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing method, or defining a method named 'select'.
        persons: (await db.select(db.persons).get()).length,
                           ^^^^^^
  test/data/history_delete_test.dart:62:34: Error: The getter 'loans' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing getter, or defining a getter or field named 'loans'.
        loans: (await db.select(db.loans).get()).length,
                                   ^^^^^
  test/data/history_delete_test.dart:62:24: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing method, or defining a method named 'select'.
        loans: (await db.select(db.loans).get()).length,
                         ^^^^^^
  test/data/history_delete_test.dart:63:37: Error: The getter 'payments' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing getter, or defining a getter or field named 'payments'.
        payments: (await db.select(db.payments).get()).length,
                                      ^^^^^^^^
  test/data/history_delete_test.dart:63:27: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing method, or defining a method named 'select'.
        payments: (await db.select(db.payments).get()).length,
                            ^^^^^^
  test/data/history_delete_test.dart:64:33: Error: The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs'.
        logs: (await db.select(db.transactionLogs).get()).length,
                                  ^^^^^^^^^^^^^^^
  test/data/history_delete_test.dart:64:23: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing method, or defining a method named 'select'.
        logs: (await db.select(db.transactionLogs).get()).length,
                        ^^^^^^
  test/data/history_delete_test.dart:61:52: Error: A value of type '({dynamic loans, dynamic logs, dynamic payments, dynamic persons})' can't be returned from an async function with return type 'Future<({int loans, int logs, int payments, int persons})>'.
   - 'Future' is from 'dart:async'.
        persons: (await db.select(db.persons).get()).length,
                                                     ^
  test/data/history_delete_test.dart:78:37: Error: The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs'.
      final logs = await db.select(db.transactionLogs).get();
                                      ^^^^^^^^^^^^^^^
  test/data/history_delete_test.dart:78:27: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing method, or defining a method named 'select'.
      final logs = await db.select(db.transactionLogs).get();
                            ^^^^^^
  test/data/history_delete_test.dart:91:42: Error: The getter 'transactionLogs' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing getter, or defining a getter or field named 'transactionLogs'.
      final remaining = await db.select(db.transactionLogs).get();
                                           ^^^^^^^^^^^^^^^
  test/data/history_delete_test.dart:91:32: Error: The method 'select' isn't defined for the type 'AppDatabase Function()'.
   - 'AppDatabase' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
  Try correcting the name to the name of an existing method, or defining a method named 'select'.
      final remaining = await db.select(db.transactionLogs).get();
                                 ^^^^^^
  .
00:04 +123 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip encode then decode reproduces every record exactly
00:04 +124 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip money stays integer paise through the round-trip
00:04 +125 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip Devanagari names survive the round-trip
00:04 +126 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip null optionals are preserved as null, not dropped
00:04 +127 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip a settled loan keeps its settled date
00:04 +128 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip an empty ledger round-trips
00:04 +129 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip the document declares its format and version
00:04 +130 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip soft-deleted rows are preserved so history is not lost
00:04 +131 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input non-JSON text
00:04 +132 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a JSON array instead of an object
00:04 +133 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a different app's backup
00:04 +134 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a backup from a newer app version
00:04 +135 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a loan pointing at a person that is not in the file
00:04 +136 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a payment pointing at a loan that is not in the file
00:04 +137 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a payment dated before its loan starts
00:04 +138 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an impossible calendar date
00:04 +139 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a malformed date string
00:04 +140 -6: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an unknown enum code
00:04 +141 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:04 +142 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:04 +143 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:04 +144 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:04 +145 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:04 +146 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:04 +147 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:04 +148 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:04 +149 -6: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing 7, 10 and 12 digits all group the Indian way
00:04 +149 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing 7, 10 and 12 digits all group the Indian way [E]
  Expected: '99,99,99,99,999'
    Actual: '9,99,99,99,99,999'
     Which: is different.
            Expected: 99,99,99,99 ...
              Actual: 9,99,99,99, ...
                       ^
             Differ at offset 1
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/ui/money_input_test.dart 41:7                  main.<fn>.<fn>
  
00:04 +149 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing every keystroke from 1 to 12 digits is accepted
00:04 +150 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing the 13th digit is refused, not wrapped or truncated silently
00:04 +151 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing leading zeroes collapse, so 007 reads as 7
00:04 +152 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling pasting a long number lands the caret at the end
00:04 +153 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling inserting in the middle keeps the caret after the new digit
00:04 +154 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling backspacing the last digit re-groups without locking up
00:04 +155 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling clearing the field is allowed
00:04 +156 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise two decimals survive grouping
00:04 +157 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise a third decimal is dropped
00:04 +158 -7: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise the parser strips commas before touching the money path
00:04 +158 -8: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise the parser strips commas before touching the money path [E]
  Expected: <99999999999900>
    Actual: <9999999999900>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/ui/money_input_test.dart 147:7                 main.<fn>.<fn>
  
00:04 +158 -8: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise grouping is idempotent, so re-formatting is a no-op
test/ui/pin_lock_test.dart:161:12: Error: Expected ';' after this.
    Finder get biometricSwitch => find.byType(Switch);
           ^^^
test/ui/pin_lock_test.dart:161:32: Error: A function declaration needs an explicit list of parameters.
Try adding a parameter list to the function declaration.
    Finder get biometricSwitch => find.byType(Switch);
                               ^^
test/ui/pin_lock_test.dart:163:12: Error: 'get' is already declared in this scope.
    Finder get pinTile => find.ancestor(
           ^^^
test/ui/pin_lock_test.dart:161:12: Context: Previous declaration of 'get'.
    Finder get biometricSwitch => find.byType(Switch);
           ^^^
test/ui/pin_lock_test.dart:163:12: Error: Expected ';' after this.
    Finder get pinTile => find.ancestor(
           ^^^
test/ui/pin_lock_test.dart:163:24: Error: A function declaration needs an explicit list of parameters.
Try adding a parameter list to the function declaration.
    Finder get pinTile => find.ancestor(
                       ^^
test/ui/pin_lock_test.dart:184:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      expect(tester.widget<Switch>(biometricSwitch).value, isTrue);
                                   ^
test/ui/pin_lock_test.dart:186:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      await tester.tap(biometricSwitch);
                       ^
test/ui/pin_lock_test.dart:191:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      expect(tester.widget<Switch>(biometricSwitch).value, isTrue);
                                   ^
test/ui/pin_lock_test.dart:197:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      expect(tester.widget<Switch>(biometricSwitch).value, isTrue,
                                   ^
test/ui/pin_lock_test.dart:200:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      await tester.tap(biometricSwitch);
                       ^
test/ui/pin_lock_test.dart:205:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      expect(tester.widget<Switch>(biometricSwitch).value, isFalse);
                                   ^
test/ui/pin_lock_test.dart:223:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      await tester.tap(biometricSwitch);
                       ^
test/ui/pin_lock_test.dart:228:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      expect(tester.widget<Switch>(biometricSwitch).value, isTrue);
                                   ^
test/ui/pin_lock_test.dart:243:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      await tester.tap(pinTile);
                       ^
test/ui/pin_lock_test.dart:257:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      await tester.tap(pinTile);
                       ^
test/ui/pin_lock_test.dart:286:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      await tester.tap(pinTile);
                       ^
test/ui/pin_lock_test.dart:310:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
 - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
 - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
      await tester.tap(pinTile);
                       ^
lib/ui/pin_field.dart:34:9: Error: Cannot invoke a non-'const' constructor where a const expression is expected.
Try using a constructor or factory that is 'const'.
        LengthLimitingTextInputFormatter(length),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
lib/ui/pin_field.dart:32:51: Error: Constant evaluation error:
  static List<TextInputFormatter> formatters() => const [
                                                  ^
lib/ui/pin_field.dart:33:37: Context: The invocation of 'digitsOnly' is not allowed in a constant expression.
        FilteringTextInputFormatter.digitsOnly,
                                    ^
00:09 +159 -9: loading /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart [E]
  Failed to load "/home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart":
  Compilation failed for testPath=/home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: test/ui/pin_lock_test.dart:161:12: Error: Expected ';' after this.
      Finder get biometricSwitch => find.byType(Switch);
             ^^^
  test/ui/pin_lock_test.dart:161:32: Error: A function declaration needs an explicit list of parameters.
  Try adding a parameter list to the function declaration.
      Finder get biometricSwitch => find.byType(Switch);
                                 ^^
  test/ui/pin_lock_test.dart:163:12: Error: 'get' is already declared in this scope.
      Finder get pinTile => find.ancestor(
             ^^^
  test/ui/pin_lock_test.dart:161:12: Context: Previous declaration of 'get'.
      Finder get biometricSwitch => find.byType(Switch);
             ^^^
  test/ui/pin_lock_test.dart:163:12: Error: Expected ';' after this.
      Finder get pinTile => find.ancestor(
             ^^^
  test/ui/pin_lock_test.dart:163:24: Error: A function declaration needs an explicit list of parameters.
  Try adding a parameter list to the function declaration.
      Finder get pinTile => find.ancestor(
                         ^^
  test/ui/pin_lock_test.dart:184:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        expect(tester.widget<Switch>(biometricSwitch).value, isTrue);
                                     ^
  test/ui/pin_lock_test.dart:186:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        await tester.tap(biometricSwitch);
                         ^
  test/ui/pin_lock_test.dart:191:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        expect(tester.widget<Switch>(biometricSwitch).value, isTrue);
                                     ^
  test/ui/pin_lock_test.dart:197:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        expect(tester.widget<Switch>(biometricSwitch).value, isTrue,
                                     ^
  test/ui/pin_lock_test.dart:200:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        await tester.tap(biometricSwitch);
                         ^
  test/ui/pin_lock_test.dart:205:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        expect(tester.widget<Switch>(biometricSwitch).value, isFalse);
                                     ^
  test/ui/pin_lock_test.dart:223:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        await tester.tap(biometricSwitch);
                         ^
  test/ui/pin_lock_test.dart:228:36: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        expect(tester.widget<Switch>(biometricSwitch).value, isTrue);
                                     ^
  test/ui/pin_lock_test.dart:243:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        await tester.tap(pinTile);
                         ^
  test/ui/pin_lock_test.dart:257:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        await tester.tap(pinTile);
                         ^
  test/ui/pin_lock_test.dart:286:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        await tester.tap(pinTile);
                         ^
  test/ui/pin_lock_test.dart:310:24: Error: The argument type 'Finder Function()' can't be assigned to the parameter type 'FinderBase<Element>'.
   - 'Finder' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'FinderBase' is from 'package:flutter_test/src/finders.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter_test/lib/src/finders.dart').
   - 'Element' is from 'package:flutter/src/widgets/framework.dart' ('/opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/packages/flutter/lib/src/widgets/framework.dart').
        await tester.tap(pinTile);
                         ^
  lib/ui/pin_field.dart:34:9: Error: Cannot invoke a non-'const' constructor where a const expression is expected.
  Try using a constructor or factory that is 'const'.
          LengthLimitingTextInputFormatter(length),
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  lib/ui/pin_field.dart:32:51: Error: Constant evaluation error:
    static List<TextInputFormatter> formatters() => const [
                                                    ^
  lib/ui/pin_field.dart:33:37: Context: The invocation of 'digitsOnly' is not allowed in a constant expression.
          FilteringTextInputFormatter.digitsOnly,
                                      ^
  .
00:09 +159 -9: Some tests failed.

Failing tests:
  /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: loading /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart
  /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a stored PIN locks the app on start-up
  /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: clearPin refuses a wrong PIN and keeps the stored one
  /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards a short background trip stays inside the 30 second grace period
  ... and 5 more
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

lib/ui/pin_field.dart:34:9: Error: Cannot invoke a non-'const' constructor where a const expression is expected.
Try using a constructor or factory that is 'const'.
        LengthLimitingTextInputFormatter(length),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
lib/ui/pin_field.dart:32:51: Error: Constant evaluation error:
  static List<TextInputFormatter> formatters() => const [
                                                  ^
lib/ui/pin_field.dart:33:37: Context: The invocation of 'digitsOnly' is not allowed in a constant expression.
        FilteringTextInputFormatter.digitsOnly,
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

BUILD FAILED in 3m 40s
Running Gradle task 'assembleRelease'...                          221.3s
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
lib/ui/pin_field.dart:34:9: Error: Cannot invoke a non-'const' constructor where a const expression is expected.
Try using a constructor or factory that is 'const'.
        LengthLimitingTextInputFormatter(length),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
lib/ui/pin_field.dart:32:51: Error: Constant evaluation error:
  static List<TextInputFormatter> formatters() => const [
                                                  ^
lib/ui/pin_field.dart:33:37: Context: The invocation of 'digitsOnly' is not allowed in a constant expression.
        FilteringTextInputFormatter.digitsOnly,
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

BUILD FAILED in 24s
Running Gradle task 'assembleRelease'...                           25.0s
Gradle task assembleRelease failed with exit code 1
--> exit=1
FAILED: Build split-per-ABI release APKs (exit 1)

===================================================================
### Verify the arm64-v8a split APK
===================================================================
split APK not produced at build/app/outputs/flutter-apk/app-arm64-v8a-release.apk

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
