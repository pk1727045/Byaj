# CI build report

run: 46561277544 - commit 2b1e96a3cf2fd95d8a5d89171474390de9852534 - ref arena/650487fa-byaj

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
  27s compiling builders/aot
  0s drift_dev on 252 inputs; lib/app_info.dart
  1s drift_dev on 252 inputs: 1 output; lib/data/backup/backup_codec.dart
  3s drift_dev on 252 inputs: 6 output; spent 2s analyzing; lib/data/mappers.dart
  7s drift_dev on 252 inputs: 18 output; spent 5s analyzing, 1s resolving; lib/features/calculator/calculator_page.dart
  9s drift_dev on 252 inputs: 19 output; spent 7s analyzing, 1s resolving; lib/features/history/history_page.dart
  10s drift_dev on 252 inputs: 63 skipped, 122 output, 67 no-op; spent 8s analyzing, 1s resolving
  0s source_gen:combining_builder on 126 inputs; lib/app_info.dart
  0s source_gen:combining_builder on 126 inputs: 28 skipped, 1 output, 28 no-op; lib/l10n/app_localizations_hi.dart.types.temp.dart
  0s source_gen:combining_builder on 126 inputs: 63 skipped, 1 output, 62 no-op
  Built with build_runner/aot in 38s; wrote 123 outputs.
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
drwxr-xr-x 2 runner runner  4096 Dec  1 02:28 .
drwxr-xr-x 9 runner runner  4096 Dec  1 02:28 ..
-rw-r--r-- 1 runner runner 11823 Dec  1 02:28 app_en.arb
-rw-r--r-- 1 runner runner 17744 Dec  1 02:28 app_hi.arb
-rw-r--r-- 1 runner runner 38292 Dec  1 02:29 app_localizations.dart
-rw-r--r-- 1 runner runner 15193 Dec  1 02:29 app_localizations_en.dart
-rw-r--r-- 1 runner runner 21106 Dec  1 02:29 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Analyzing Byaj...                                               

warning • The operand can't be 'null', so the condition is always 'true'. Remove the condition • lib/data/repositories/ledger_repository.dart:116:16 • unnecessary_null_comparison
  error • The getter 'principalPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'principalPaise', correcting the name to the name of an existing getter, or defining a getter or field named 'principalPaise' • lib/data/repositories/ledger_repository.dart:117:16 • undefined_getter
  error • The getter 'rateScaled' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'rateScaled', correcting the name to the name of an existing getter, or defining a getter or field named 'rateScaled' • lib/data/repositories/ledger_repository.dart:118:16 • undefined_getter
  error • The getter 'rateMode' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'rateMode', correcting the name to the name of an existing getter, or defining a getter or field named 'rateMode' • lib/data/repositories/ledger_repository.dart:119:16 • undefined_getter
  error • The getter 'givenDate' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'givenDate', correcting the name to the name of an existing getter, or defining a getter or field named 'givenDate' • lib/data/repositories/ledger_repository.dart:120:16 • undefined_getter
  error • The getter 'returnDate' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'returnDate', correcting the name to the name of an existing getter, or defining a getter or field named 'returnDate' • lib/data/repositories/ledger_repository.dart:121:16 • undefined_getter
  error • The getter 'durationYears' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'durationYears', correcting the name to the name of an existing getter, or defining a getter or field named 'durationYears' • lib/data/repositories/ledger_repository.dart:122:16 • undefined_getter
  error • The getter 'durationMonths' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'durationMonths', correcting the name to the name of an existing getter, or defining a getter or field named 'durationMonths' • lib/data/repositories/ledger_repository.dart:123:16 • undefined_getter
  error • The getter 'durationDays' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'durationDays', correcting the name to the name of an existing getter, or defining a getter or field named 'durationDays' • lib/data/repositories/ledger_repository.dart:124:16 • undefined_getter
  error • The getter 'interestPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'interestPaise', correcting the name to the name of an existing getter, or defining a getter or field named 'interestPaise' • lib/data/repositories/ledger_repository.dart:125:16 • undefined_getter
  error • The getter 'totalPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'totalPaise', correcting the name to the name of an existing getter, or defining a getter or field named 'totalPaise' • lib/data/repositories/ledger_repository.dart:126:16 • undefined_getter
  error • The getter 'id' isn't defined for the type 'Future<CalculatorHistoryRow?>'. Try importing the library that defines 'id', correcting the name to the name of an existing getter, or defining a getter or field named 'id' • lib/data/repositories/ledger_repository.dart:127:21 • undefined_getter
  error • The argument type 'WidgetRef' can't be assigned to the parameter type 'Ref<Object?>'.  • lib/features/settings/settings_page.dart:229:27 • argument_type_not_assignable
warning • Unused import: 'package:byaj_book/domain/models.dart'. Try removing the import directive • test/data/backup_roundtrip_test.dart:10:8 • unused_import
  error • The type 'Object' used in the 'for' loop must implement 'Iterable' • test/data/backup_roundtrip_test.dart:333:29 • for_in_of_invalid_type
   info • The import of 'package:byaj_book/domain/phone.dart' is unnecessary because all of the used elements are also provided by the import of 'package:byaj_book/ui/phone_input.dart'. Try removing the import directive • test/ui/phone_input_test.dart:1:8 • unnecessary_import

16 issues found. (ran in 9.7s)
--> exit=1
FAILED: Analyze (exit 1)

===================================================================
### Test
===================================================================
$ flutter test --reporter expanded
Unhandled exception:
By default, this package downloads a pre-compiled SQLite library.
This failed (attepted to download https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.9.2/libsqlite3.x64.linux.so).
For alternatives to downloading SQLite, see https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html
Original cause: Unexpected response code: 618 jwt:expired
#0      PrecompiledFromGithubAssets._fetchFromSource (package:sqlite3/src/hook/compile/description.dart:334:9)
<asynchronous suspension>
#1      PrecompiledBinary.fetch.<anonymous closure>.<anonymous closure> (package:sqlite3/src/hook/compile/description.dart:215:9)
<asynchronous suspension>

  Building assets for package:sqlite3 failed.
  build.dart returned with exit code: 255.
  To reproduce run:
  (cd /home/runner/.pub-cache/hosted/pub.dev/sqlite3-3.9.2/; /opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/bin/cache/dart-sdk/bin/dart --packages=/home/runner/work/Byaj/Byaj/.dart_tool/package_config.json /home/runner/work/Byaj/Byaj/.dart_tool/hooks_runner/sqlite3/6b4ebf10e7/hook.dill --config=/home/runner/work/Byaj/Byaj/.dart_tool/hooks_runner/sqlite3/6b4ebf10e7/input.json )
  stderr:
  Unhandled exception:
By default, this package downloads a pre-compiled SQLite library.
This failed (attepted to download https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.9.2/libsqlite3.x64.linux.so).
For alternatives to downloading SQLite, see https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html
Original cause: Unexpected response code: 618 jwt:expired
#0      PrecompiledFromGithubAssets._fetchFromSource (package:sqlite3/src/hook/compile/description.dart:334:9)
<asynchronous suspension>
#1      PrecompiledBinary.fetch.<anonymous closure>.<anonymous closure> (package:sqlite3/src/hook/compile/description.dart:215:9)
<asynchronous suspension>

  stdout:


Building native assets failed. See the logs for more details.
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


lib/features/settings/settings_page.dart:229:27: Error: The argument type 'WidgetRef' can't be assigned to the parameter type 'Ref<Object?>'.
 - 'WidgetRef' is from 'package:flutter_riverpod/src/consumer.dart' ('../../../.pub-cache/hosted/pub.dev/flutter_riverpod-2.6.1/lib/src/consumer.dart').
 - 'Ref' is from 'package:riverpod/src/framework.dart' ('../../../.pub-cache/hosted/pub.dev/riverpod-2.6.1/lib/src/framework.dart').
 - 'Object' is from 'dart:core'.
      refreshAfterRestore(ref);
                          ^
lib/data/repositories/ledger_repository.dart:117:16: Error: The getter 'principalPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'principalPaise'.
        newest.principalPaise == principalPaise &&
               ^^^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:118:16: Error: The getter 'rateScaled' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'rateScaled'.
        newest.rateScaled == rateScaled &&
               ^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:119:16: Error: The getter 'rateMode' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'rateMode'.
        newest.rateMode == rateMode.wireName &&
               ^^^^^^^^
lib/data/repositories/ledger_repository.dart:120:16: Error: The getter 'givenDate' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'givenDate'.
        newest.givenDate == givenKey &&
               ^^^^^^^^^
lib/data/repositories/ledger_repository.dart:121:16: Error: The getter 'returnDate' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'returnDate'.
        newest.returnDate == returnKey &&
               ^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:122:16: Error: The getter 'durationYears' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'durationYears'.
        newest.durationYears == durationYears &&
               ^^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:123:16: Error: The getter 'durationMonths' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'durationMonths'.
        newest.durationMonths == durationMonths &&
               ^^^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:124:16: Error: The getter 'durationDays' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'durationDays'.
        newest.durationDays == durationDays &&
               ^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:125:16: Error: The getter 'interestPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'interestPaise'.
        newest.interestPaise == interestPaise &&
               ^^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:126:16: Error: The getter 'totalPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'totalPaise'.
        newest.totalPaise == totalPaise) {
               ^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:127:21: Error: The getter 'id' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'id'.
      return newest.id;
                    ^^
Target build_hooks failed: Error: Building native assets failed. See the logs for more details.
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

BUILD FAILED in 3m 3s
Running Gradle task 'assembleRelease'...                          183.6s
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
Unhandled exception:
By default, this package downloads a pre-compiled SQLite library.
This failed (attepted to download https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.9.2/libsqlite3.arm64.android.so).
For alternatives to downloading SQLite, see https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html
Original cause: Unexpected response code: 618 jwt:expired
#0      PrecompiledFromGithubAssets._fetchFromSource (package:sqlite3/src/hook/compile/description.dart:334:9)
<asynchronous suspension>
#1      PrecompiledBinary.fetch.<anonymous closure>.<anonymous closure> (package:sqlite3/src/hook/compile/description.dart:215:9)
<asynchronous suspension>

  Building assets for package:sqlite3 failed.
  build.dart returned with exit code: 255.
  To reproduce run:
  (cd /home/runner/.pub-cache/hosted/pub.dev/sqlite3-3.9.2/; /opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter/bin/cache/dart-sdk/bin/dart --packages=/home/runner/work/Byaj/Byaj/.dart_tool/package_config.json /home/runner/work/Byaj/Byaj/.dart_tool/hooks_runner/sqlite3/9ac5757ca9/hook.dill --config=/home/runner/work/Byaj/Byaj/.dart_tool/hooks_runner/sqlite3/9ac5757ca9/input.json )
  stderr:
  Unhandled exception:
By default, this package downloads a pre-compiled SQLite library.
This failed (attepted to download https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.9.2/libsqlite3.arm64.android.so).
For alternatives to downloading SQLite, see https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html
Original cause: Unexpected response code: 618 jwt:expired
#0      PrecompiledFromGithubAssets._fetchFromSource (package:sqlite3/src/hook/compile/description.dart:334:9)
<asynchronous suspension>
#1      PrecompiledBinary.fetch.<anonymous closure>.<anonymous closure> (package:sqlite3/src/hook/compile/description.dart:215:9)
<asynchronous suspension>

  stdout:


lib/features/settings/settings_page.dart:229:27: Error: The argument type 'WidgetRef' can't be assigned to the parameter type 'Ref<Object?>'.
 - 'WidgetRef' is from 'package:flutter_riverpod/src/consumer.dart' ('../../../.pub-cache/hosted/pub.dev/flutter_riverpod-2.6.1/lib/src/consumer.dart').
 - 'Ref' is from 'package:riverpod/src/framework.dart' ('../../../.pub-cache/hosted/pub.dev/riverpod-2.6.1/lib/src/framework.dart').
 - 'Object' is from 'dart:core'.
      refreshAfterRestore(ref);
                          ^
lib/data/repositories/ledger_repository.dart:117:16: Error: The getter 'principalPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'principalPaise'.
        newest.principalPaise == principalPaise &&
               ^^^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:118:16: Error: The getter 'rateScaled' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'rateScaled'.
        newest.rateScaled == rateScaled &&
               ^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:119:16: Error: The getter 'rateMode' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'rateMode'.
        newest.rateMode == rateMode.wireName &&
               ^^^^^^^^
lib/data/repositories/ledger_repository.dart:120:16: Error: The getter 'givenDate' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'givenDate'.
        newest.givenDate == givenKey &&
               ^^^^^^^^^
lib/data/repositories/ledger_repository.dart:121:16: Error: The getter 'returnDate' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'returnDate'.
        newest.returnDate == returnKey &&
               ^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:122:16: Error: The getter 'durationYears' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'durationYears'.
        newest.durationYears == durationYears &&
               ^^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:123:16: Error: The getter 'durationMonths' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'durationMonths'.
        newest.durationMonths == durationMonths &&
               ^^^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:124:16: Error: The getter 'durationDays' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'durationDays'.
        newest.durationDays == durationDays &&
               ^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:125:16: Error: The getter 'interestPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'interestPaise'.
        newest.interestPaise == interestPaise &&
               ^^^^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:126:16: Error: The getter 'totalPaise' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'totalPaise'.
        newest.totalPaise == totalPaise) {
               ^^^^^^^^^^
lib/data/repositories/ledger_repository.dart:127:21: Error: The getter 'id' isn't defined for the type 'Future<CalculatorHistoryRow?>'.
 - 'Future' is from 'dart:async'.
 - 'CalculatorHistoryRow' is from 'package:byaj_book/data/db/app_database.dart' ('lib/data/db/app_database.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'id'.
      return newest.id;
                    ^^
Target build_hooks failed: Error: Building native assets failed. See the logs for more details.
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

BUILD FAILED in 15s
Running Gradle task 'assembleRelease'...                           15.3s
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
