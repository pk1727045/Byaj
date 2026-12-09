# CI build report

run: 48268695226 - commit 86b159f56a9a79a0ffe8f21d954762480f6fe1b7 - ref arena/650487fa-byaj

```text

===================================================================
### Generate Android platform scaffolding
===================================================================
$ flutter create --org dev.byajbook --project-name byaj_book --platforms=android .
Recreating project ....
  android/.gitignore (created)
  android/gradle/wrapper/gradle-wrapper.properties (created)
  android/settings.gradle.kts (created)
  android/gradle.properties (created)
  android/app/src/profile/AndroidManifest.xml (created)
  android/app/src/main/res/drawable/launch_background.xml (created)
  android/app/src/main/res/drawable-v21/launch_background.xml (created)
  android/app/src/main/res/values-night/styles.xml (created)
  android/app/src/main/res/values/styles.xml (created)
  android/app/src/debug/AndroidManifest.xml (created)
  byaj_book.iml (created)
  .idea/workspace.xml (created)
  .idea/libraries/KotlinJavaRuntime.xml (created)
  .idea/libraries/Dart_SDK.xml (created)
  .idea/modules.xml (created)
  .idea/runConfigurations/main_dart.xml (created)
  android/byaj_book_android.iml (created)
  android/build.gradle.kts (created)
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
Flutter 3.50.2 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 7ba05ddf9b (4 days ago) • 2026-12-04 15:16:04 -0800
Engine • hash 30b324ad2b91dcbebcffcb12b29235730e06170e (revision 243fd89367) (6 days ago) • 2026-12-02 22:13:26.000Z
Tools • Dart 3.14.2 • DevTools 2.61.0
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
  test_api 0.7.14 (0.7.16 available)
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
Dart SDK 3.14.2
Flutter SDK 3.50.2
byaj_book 1.1.0+2

dependencies:
- drift 2.35.4 [async convert collection meta stream_channel sqlite3 path stack_trace web]
- file_picker 13.6.0 [flutter file_picker_platform_interface android_file_picker file_picker_darwin file_picker_linux windows_file_picker file_picker_web cross_file]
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
- android_file_picker 2.4.0 [flutter file_picker_platform_interface cross_file path]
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
- file_picker_darwin 2.7.0 [flutter file_picker_platform_interface cross_file path]
- file_picker_linux 2.1.0 [flutter file_picker_platform_interface cross_file dbus path]
- file_picker_platform_interface 4.5.0 [flutter plugin_platform_interface cross_file path]
- file_picker_web 4.3.0 [flutter flutter_web_plugins file_picker_platform_interface cross_file meta path web]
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
- local_auth_android 2.3.2 [flutter flutter_plugin_android_lifecycle intl local_auth_platform_interface meta]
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
- petitparser 7.3.0 [meta collection]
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
- sqlite3 3.9.3 [collection ffi meta path web typed_data hooks code_assets native_toolchain_c crypto]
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
- url_launcher_windows 3.1.7 [flutter meta url_launcher_platform_interface]
- uuid 4.6.0 [crypto fixnum]
- vector_math 2.4.3
- vm_service 15.4.0
- watcher 1.2.1 [async path]
- web 1.1.2
- web_socket 1.0.1 [web]
- web_socket_channel 3.0.3 [async crypto stream_channel web web_socket]
- win32 6.4.0 [ffi ffi_leak_tracker meta]
- windows_file_picker 2.2.0 [flutter file_picker_platform_interface cross_file ffi meta path win32]
- xdg_directories 1.1.0 [meta path]
- xml 7.2.0 [collection meta petitparser]
- yaml 3.1.4 [collection source_span string_scanner]
- yaml_edit 2.2.4 [collection meta source_span yaml]
--> exit=0

===================================================================
### Code generation (Drift)
===================================================================
$ dart run build_runner build
  compiling builders/aot
  26s compiling builders/aot
  0s drift_dev on 332 inputs; lib/app_info.dart
  1s drift_dev on 332 inputs: 1 output; lib/data/backup/backup_codec.dart
  3s drift_dev on 332 inputs: 6 output; spent 2s analyzing; lib/data/mappers.dart
  7s drift_dev on 332 inputs: 20 output; spent 5s analyzing, 1s resolving; lib/features/calculator/calculator_page.dart
  9s drift_dev on 332 inputs: 21 output; spent 6s analyzing, 1s resolving; lib/features/history/history_page.dart
  10s drift_dev on 332 inputs: 3 skipped, 162 output, 8 no-op; spent 7s analyzing, 1s resolving; lib/data/db/app_database.dart.types.temp.dart
  10s drift_dev on 332 inputs: 83 skipped, 162 output, 87 no-op; spent 7s analyzing, 1s resolving
  0s source_gen:combining_builder on 166 inputs; lib/app_info.dart
  0s source_gen:combining_builder on 166 inputs: 83 skipped, 1 output, 82 no-op
  Built with build_runner/aot in 36s; wrote 163 outputs.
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
total 140
drwxr-xr-x 2 runner runner  4096 Dec  9 09:15 .
drwxr-xr-x 9 runner runner  4096 Dec  9 09:14 ..
-rw-r--r-- 1 runner runner 13868 Dec  9 09:14 app_en.arb
-rw-r--r-- 1 runner runner 21192 Dec  9 09:14 app_hi.arb
-rw-r--r-- 1 runner runner 43711 Dec  9 09:15 app_localizations.dart
-rw-r--r-- 1 runner runner 17821 Dec  9 09:15 app_localizations_en.dart
-rw-r--r-- 1 runner runner 25143 Dec  9 09:15 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Analyzing Byaj...                                               
No issues found! (ran in 8.9s)
--> exit=0

===================================================================
### Test
===================================================================
$ flutter test --reporter expanded
00:00 +0: loading /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart
00:00 +0: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: the ledger starts with audit rows for the loan and the payment
00:00 +1: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a calculation is stored exactly as it was computed
00:00 +2: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting a linked payment recalculates the loan
00:00 +3: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting a linked payment recalculates the loan
00:00 +4: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a different calculation is kept alongside the first
00:00 +5: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: actual event dates are sorted and stay in sync after edits
00:00 +6: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: actual event dates are sorted and stay in sync after edits
00:00 +7: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording two calculations saved in the same millisecond still order by id
00:00 +8: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: v4 payments migrate with person id and nullable loan link
00:00 +9: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording recording writes no audit row
00:00 +10: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: v3 migration backfills actual dates and preserves rows
00:00 +11: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting deleting one calculation leaves the ledger untouched
00:00 +12: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: legacy payment can be matched safely by creation time
00:00 +13: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting deleting all calculations leaves the ledger untouched
00:00 +14: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: ambiguous legacy matching fails without modifying data
00:00 +15: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting the ledger still works after the calculator history is cleared
00:00 +16: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: editing payment preserves its exact id on the edit history entry
00:00 +17: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration the schema is at version 5
00:00 +18: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting a loan marks its payments deleted
00:00 +19: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration upgrading v2 adds payment links without losing ledger rows
00:00 +20: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: loan-created deletion removes its payments and history
00:00 +21: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration upgrading from v1 creates the calculator history table
00:00 +22: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting settlement reopens the loan
00:00 +23: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting settlement reopens the loan
00:00 +24: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting all history empties the table and leaves the ledger intact
00:00 +25: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: a loan stays usable after its history is gone
00:00 +26: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a full export round-trips every table
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:00 +27: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: settled and active loans share payments without double counting
00:00 +27: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the backup document carries version, timestamp and app version
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:00 +28: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: settled and active loans share payments without double counting
00:00 +28: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: no amount in the file is grouped with display commas
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:00 +29: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: settled and active loans share payments without double counting
00:00 +29: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: security the biometric flag never reaches the file
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:00 +30: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: settled and active loans share payments without double counting
00:00 +30: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: security a restored file cannot switch biometric unlock on
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:00 +31: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: settled and active loans share payments without double counting
00:00 +31: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a v1 backup without the new sections still restores
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:01 +32: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a v1 backup without the new sections still restores
00:01 +33: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: deleting a payment restores the original accrual date without changing the loan
00:01 +33: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a backup from a newer app is refused
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:01 +34: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a backup from a newer app is refused
00:01 +35: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: editing a legacy loan-linked payment uses earliest person date and unlinks it
00:01 +35: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing corrupt JSON is rejected before the database is touched
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:01 +36: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: editing a legacy loan-linked payment uses earliest person date and unlinks it
00:01 +36: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a payment pointing at an unknown loan is rejected
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:01 +37: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a payment pointing at an unknown loan is rejected
00:01 +38: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: combined ledger, history reversal and backup round trip
00:01 +38: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a failure halfway through the insert rolls the whole restore back
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:01 +39: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: combined ledger, history reversal and backup round trip
00:01 +39: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the export filename carries a timestamp to the second
WARNING (drift): It looks like you've created the database class AppDatabase multiple times. When these two databases use the same QueryExecutor, race conditions will occur and might corrupt the database. 
Try to follow the advice at https://drift.simonbinder.eu/faq/#using-the-database or, if you know what you're doing, set driftRuntimeOptions.dontWarnAboutMultipleDatabases = true
Here is the stacktrace from when the database was opened a second time:
#0      GeneratedDatabase._handleInstantiated (package:drift/src/runtime/api/db_base.dart:96:30)
#1      GeneratedDatabase._whenConstructed (package:drift/src/runtime/api/db_base.dart:73:12)
#2      new GeneratedDatabase (package:drift/src/runtime/api/db_base.dart:64:5)
#3      new _$AppDatabase (package:byaj_book/data/db/app_database.g.dart:3016:36)
#4      new AppDatabase.forTesting (package:byaj_book/data/db/app_database.dart)
#5      _tryOpen (file:///home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart:351:24)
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
00:01 +40: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the export filename carries a timestamp to the second
00:01 +41: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip encode then decode reproduces every record exactly
00:01 +42: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip money stays integer paise through the round-trip
00:01 +43: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip Devanagari names survive the round-trip
00:01 +44: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip null optionals are preserved as null, not dropped
00:01 +45: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip a settled loan keeps its settled date
00:01 +46: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip an empty ledger round-trips
00:01 +47: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip the document declares its format and version
00:01 +48: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: round-trip soft-deleted rows are preserved so history is not lost
00:01 +49: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input non-JSON text
00:01 +50: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a JSON array instead of an object
00:01 +51: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a different app's backup
00:01 +52: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a backup from a newer app version
00:01 +53: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a loan pointing at a person that is not in the file
00:01 +54: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a payment pointing at a loan that is not in the file
00:01 +55: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a payment dated before its loan starts
00:01 +56: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an impossible calendar date
00:01 +57: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a malformed date string
00:01 +58: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an unknown enum code
00:01 +59: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a non-positive loan principal
00:01 +60: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a non-positive payment amount
00:01 +61: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a negative rate
00:01 +62: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a blank person name
00:01 +63: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input a wrong field type names the offending field
00:01 +64: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input an empty person name is rejected
00:01 +65: /home/runner/work/Byaj/Byaj/test/data/backup_codec_test.dart: validation rejects bad input all accepted enum codes decode cleanly
00:03 +66: /home/runner/work/Byaj/Byaj/test/data/pdf_statement_test.dart: bundled regular and bold font chains cover Latin, rupee and Hindi
00:03 +67: /home/runner/work/Byaj/Byaj/test/data/pdf_statement_test.dart: generates a PDF for a Devanagari person with a loan and payment
00:03 +67 -1: /home/runner/work/Byaj/Byaj/test/data/pdf_statement_test.dart: generates a PDF for a Devanagari person with a loan and payment [E]
  Expected: contains ['Start', '09/07/2024']
    Actual: [
              ['Start', '09/07/2024'],
              ['Interest due from', '09/08/2024'],
              ['Duration', '1 mth']
            ]
     Which: does not contain ['Start', '09/07/2024']
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/data/pdf_statement_test.dart 38:5              main.<fn>
  
00:03 +67 -1: /home/runner/work/Byaj/Byaj/test/ui/chip_theme_test.dart: filter chips use contrasting colors in Brightness.light
00:04 +68 -1: /home/runner/work/Byaj/Byaj/test/ui/chip_theme_test.dart: filter chips use contrasting colors in Brightness.dark
00:07 +69 -1: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:08 +70 -1: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:08 +71 -1: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:08 +72 -1: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:08 +73 -1: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:08 +74 -1: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: export chooser fits hi Brightness.light whatsapp=false
00:08 +75 -1: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: active loan card offers edit and confirmed delete
00:08 +76 -1: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: active loan card offers edit and confirmed delete
00:08 +77 -1: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: active loan card offers edit and confirmed delete
00:08 +78 -1: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: export chooser fits hi Brightness.dark whatsapp=true
00:08 +79 -1: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: selecting ExportChoice.whatsapp returns its action
00:09 +80 -1: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: selecting ExportChoice.save returns its action
00:09 +81 -1: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: selecting ExportChoice.share returns its action
00:09 +82 -1: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: cancelling returns null
00:09 +83 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +84 -1: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:10 +85 -1: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:10 +86 -1: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:10 +87 -1: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:10 +88 -1: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:10 +89 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates removal verifies the PIN and disables biometrics
00:11 +90 -1: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.dark
00:11 +91 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates turning Biometric Unlock off needs the current PIN
00:11 +92 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates turning Biometric Unlock off needs the current PIN
00:11 +93 -1: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp hi Brightness.dark
00:11 +94 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates cancelling the PIN prompt leaves Biometric Unlock on
00:11 +95 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates changing the PIN asks for the old one first
00:11 +96 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:11 +97 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +98 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +99 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +100 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +101 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +102 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +103 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +104 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +105 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +106 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +107 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +108 -1: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates mismatched confirmation is refused
00:12 +109 -1: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: the field itself letters, spaces and a plus never reach the field
00:12 +110 -1: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: the field itself the list is digitsOnly followed by a ten-character cap
00:12 +111 -1: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form a ten-digit number validates
00:12 +112 -1: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form a blank field validates
00:12 +113 -1: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form nine digits are refused and the field still holds them
00:12 +114 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:12 +115 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +116 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +117 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +118 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +119 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +120 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +121 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +122 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +123 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +124 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +125 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +126 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +127 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +128 -1: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:13 +129 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing five digits reach 10,000 instead of stopping at four
00:13 +130 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing 7, 10 and 12 digits all group the Indian way
00:13 +131 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing every keystroke from 1 to 12 digits is accepted
00:13 +132 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing the 13th digit is refused, not wrapped or truncated silently
00:13 +133 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing leading zeroes collapse, so 007 reads as 7
00:13 +134 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling pasting a long number lands the caret at the end
00:13 +135 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling inserting in the middle keeps the caret after the new digit
00:13 +136 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling backspacing the last digit re-groups without locking up
00:13 +137 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: caret handling clearing the field is allowed
00:13 +138 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise two decimals survive grouping
00:13 +139 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise a third decimal is dropped
00:13 +140 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise the parser strips commas before touching the money path
00:13 +141 -1: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: paise grouping is idempotent, so re-formatting is a no-op
00:13 +142 -1: /home/runner/work/Byaj/Byaj/test/ui/event_color_test.dart: all history event colors are semantic and legible
00:13 +143 -1: /home/runner/work/Byaj/Byaj/test/ui/event_color_test.dart: all history event colors are semantic and legible
00:14 +144 -1: /home/runner/work/Byaj/Byaj/test/ui/tab_navigation_test.dart: bottom navigation has three tabs in the correct order
00:15 +145 -1: /home/runner/work/Byaj/Byaj/test/ui/interest_due_date_test.dart: person card and loan detail display the replayed due date
══╡ EXCEPTION CAUGHT BY FLUTTER TEST FRAMEWORK ╞════════════════════════════════════════════════════
The following TestFailure was thrown running a test:
Expected: exactly one matching candidate
  Actual: _TextContainingWidgetFinder:<Found 4 widgets with text containing 01/02/2020: [
            Text("01/02/2020  (1 mth)", inherit: true, size: 12.0, height: 1.3x, dependencies:
[DefaultSelectionStyle, DefaultTextStyle, MediaQuery]),
            Text("01/02/2020", inherit: true, size: 12.0, height: 1.3x, dependencies:
[DefaultSelectionStyle, DefaultTextStyle, MediaQuery]),
            Text("01/02/2020", inherit: true, size: 12.0, height: 1.3x, dependencies:
[DefaultSelectionStyle, DefaultTextStyle, MediaQuery]),
            Text("01/02/2020 - INTEREST_FIRST", inherit: true, color: Color(alpha: 1.0000, red:
0.1059, green: 0.4980, blue: 0.2314, colorSpace: ColorSpace.sRGB), size: 12.0, height: 1.3x,
dependencies: [DefaultSelectionStyle, DefaultTextStyle, MediaQuery]),
          ]>
   Which: is too many

When the exception was thrown, this was the stack:
#4      main.<anonymous closure> (file:///home/runner/work/Byaj/Byaj/test/ui/interest_due_date_test.dart:60:5)
<asynchronous suspension>
#5      testWidgets.<anonymous closure>.<anonymous closure> (package:flutter_test/src/widget_tester.dart:192:15)
<asynchronous suspension>
#6      TestWidgetsFlutterBinding._runTestBody (package:flutter_test/src/binding.dart:1968:5)
<asynchronous suspension>
<asynchronous suspension>
(elided one frame from package:stack_trace)

This was caught by the test expectation on the following line:
  file:///home/runner/work/Byaj/Byaj/test/ui/interest_due_date_test.dart line 60
The test description was:
  person card and loan detail display the replayed due date
════════════════════════════════════════════════════════════════════════════════════════════════════
00:15 +145 -2: /home/runner/work/Byaj/Byaj/test/ui/interest_due_date_test.dart: person card and loan detail display the replayed due date [E]
  Test failed. See exception logs above.
  The test description was: person card and loan detail display the replayed due date
  
00:16 +145 -2: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: history balance labels contain one rupee symbol per amount
00:16 +146 -2: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in en Brightness.light
00:17 +147 -2: /home/runner/work/Byaj/Byaj/test/ui/person_payment_form_test.dart: person payment has no loan picker and previews the combined split
00:17 +148 -2: /home/runner/work/Byaj/Byaj/test/ui/person_payment_form_test.dart: person payment has no loan picker and previews the combined split
00:17 +149 -2: /home/runner/work/Byaj/Byaj/test/ui/person_payment_form_test.dart: person payment has no loan picker and previews the combined split
00:17 +150 -2: /home/runner/work/Byaj/Byaj/test/ui/person_payment_form_test.dart: person payment has no loan picker and previews the combined split
00:17 +151 -2: /home/runner/work/Byaj/Byaj/test/services/save_document_test.dart: passes exact UTF-8 filename and bytes, propagates success and cancel
00:17 +152 -2: /home/runner/work/Byaj/Byaj/test/services/save_document_test.dart: write errors propagate to the UI
00:18 +153 -2: /home/runner/work/Byaj/Byaj/test/services/statement_filename_test.dart: preserves Latin and Devanagari names in dated file names
00:18 +154 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: daysInMonth handles leap years
00:18 +155 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 1 month lands on the last day of February
00:18 +156 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 2 months returns to the 31st of March
00:18 +157 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 13 months crosses the year boundary
00:18 +158 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) a normal day is unaffected by clamping
00:18 +159 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) time components are ignored (date-only)
00:18 +160 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) whole years
00:18 +161 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) half a month is exactly 1/2, not 0.5-ish
00:18 +162 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 28 Feb is exactly 1 month
00:18 +163 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 29 Feb in a leap year is 1 month
00:18 +164 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 31 Mar is exactly 2 months
00:18 +165 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leftover days are counted from the clamped anchor
00:18 +166 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leap year adds an extra day between 28 Feb and 1 Mar
00:18 +167 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) years + months + days decompose correctly
00:18 +168 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) same start and end date is a zero period
00:18 +169 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) rejects an end date before the start date
00:18 +170 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip formats as YYYY-MM-DD with zero padding
00:18 +171 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip parses back to the same date-only value
00:18 +172 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip strips local time when parsing to date-only
00:18 +173 -2: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip rejects impossible and malformed dates
00:18 +174 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:18 +175 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization keeps the denominator positive
00:18 +176 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization zero always normalizes to 0/1
00:18 +177 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization rejects a zero denominator
00:18 +178 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact 10% p.a. / 12 stays 1/120, never a float
00:18 +179 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact compound growth (1.24)^2 is exactly 1.5376
00:18 +180 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact pow(0) is one and pow(1) is the value itself
00:18 +181 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact rejects negative exponents
00:18 +182 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact multiply and divide keep exactness
00:18 +183 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact division by zero throws
00:18 +184 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact comparison uses cross multiplication
00:18 +185 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise rounds .5 up, below .5 down
00:18 +186 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise ₹1,00,000 at 10% p.a. for one month is ₹833.33
00:18 +187 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise negative ties round away from zero
00:18 +188 -2: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise whole rupees rounding
00:18 +189 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month ₹5,00,000 at 2%/month, 01-Jan-2017 -> 16-Jan-2017 is ₹5,000
00:18 +190 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month same-day accrual is exactly zero
00:18 +191 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month zero principal accrues nothing
00:18 +192 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹5,00,000 at 2%/month for 12 months is ₹1,20,000
00:18 +193 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹4,70,000 at 2%/month for 12 months is ₹1,12,800
00:18 +194 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption OFF
00:18 +195 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption ON
00:18 +196 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest half-yearly compounding over 18 months has no partial period
00:18 +197 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest quarterly compounding over 18 months
00:18 +198 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest monthly compounding for 12 months is exact to the paise
00:18 +199 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest partial period with leftover days uses a 195/30 factor
00:18 +200 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest exemption ON only changes the partial period
00:18 +201 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for 12 months is exactly ₹10,000
00:18 +202 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for one month is ₹833.33 (1/120, not a decimal)
00:18 +203 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 12% p.a. for 6 months is exactly ₹6,000
00:18 +204 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision the monthly ratio of 10% p.a. is exactly 1/120
00:18 +205 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 2 rupees per hundred per month == 1/50
00:18 +206 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 1.25% per month (rateScaled 12500) is exactly 1/80
00:18 +207 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 28 Feb accrues a full month
00:18 +208 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 29 Feb (leap year) accrues a full month
00:18 +209 -2: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 31 Mar accrues exactly two months
00:18 +210 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString formats whole rupees with two decimals
00:18 +211 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString pads single-digit paise
00:18 +212 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString keeps the sign for negative amounts
00:18 +213 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise accepts whole rupees and up to two decimals
00:18 +214 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise rejects anything else
00:18 +215 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise round-trips through the input formatter
00:18 +216 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString omits the fraction when it is zero
00:18 +217 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString keeps the fraction otherwise
00:18 +218 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers rateToInputString trims trailing zeros only
00:18 +219 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled accepts at most four decimals
00:18 +220 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled rejects malformed or over-precise input
00:18 +221 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers round-trips a village rate exactly
00:18 +222 -2: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: roundHalfUpToStep half rounds up, below half rounds down
00:19 +223 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:19 +224 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple paying ₹20,000 leaves principal ₹5,00,000 and pending ₹1,00,000
00:19 +225 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple at 01-Jan-2019: ₹1,20,000 current, ₹2,20,000 owed, ₹7,20,000 total
00:19 +226 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 clears pending interest and reduces principal to ₹4,70,000
00:19 +227 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 at 01-Jan-2019: interest ₹1,12,800, total ₹5,82,800
00:19 +228 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: payment exactly equal to pending interest clears pending interest and leaves principal untouched
00:19 +229 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard clamps principal at zero and flags the excess
00:19 +230 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard a zero principal stops all later accrual
00:19 +231 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard the preview reports the overpayment before saving
00:19 +232 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation reduces principal and leaves pending interest untouched
00:19 +233 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation flags overpayment when the payment exceeds principal
00:19 +234 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation clears part of the pending interest and keeps principal
00:19 +235 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation flags overpayment beyond the pending interest
00:19 +236 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date apply in (createdAt, id) order and accrue interest only once
00:19 +237 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date order changes the split but never the final balances
00:19 +238 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date id breaks a tie when createdAt is identical
00:19 +239 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch deleting a payment restores the full interest owed
00:19 +240 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch editing the amount changes the split
00:19 +241 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch soft-deleted payments are ignored, live ones still count
00:19 +242 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan stops at its settled date, not at today
00:19 +243 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan still replays the payments it already holds
00:19 +244 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual settled status without a settled date is not treated as settled
00:19 +245 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates an as-of date before the loan start accrues nothing
00:19 +246 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates a loan with no payments and today == start date has zero interest
00:19 +247 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals raw totals keep paise precision
00:19 +248 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_1 rounds the payable total to the nearest rupee
00:19 +249 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_10 rounds the payable total to the nearest ten rupees
00:19 +250 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps every period and payment appears with running balances
00:19 +251 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps pending interest never compounds
00:19 +252 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps a two year period with no payments accrues linearly
00:19 +253 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps borrow loans carry their direction through the snapshot
00:19 +254 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects non-positive amounts
00:19 +255 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects a payment dated before the loan start
00:19 +256 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks payments on a settled loan until it is reopened
00:19 +257 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks moving the start date past an existing payment
00:19 +258 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks a settled date before the loan start
00:19 +259 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blank person names are rejected
00:19 +260 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules the calculator refuses an inconsistent ledger
00:19 +261 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form reports the exact split and the balances after saving
00:19 +262 -2: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form replaces the payment being edited instead of double counting
00:19 +263 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: paismal replay is chronological and follows anchor-day accrual
00:19 +264 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: combined interest is paid before any principal, oldest first
00:19 +265 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: interest-first clears both loans before principal and advances eligible cursors
00:19 +266 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: principal overflows oldest first and excess never makes it negative
00:19 +267 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: one loan matches existing calculator across payment rules
00:19 +268 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: payments cannot be allocated to loans that have not started
00:19 +269 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: same-day payments are replayed by created timestamp then id
00:19 +270 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: interest-only and principal-only respect their allocation limits
00:19 +271 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: settled loans participate through settlement day but not afterward
00:19 +272 -2: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: future and deleted payments do not change the as-of ledger
00:19 +273 -2: /home/runner/work/Byaj/Byaj/test/state/lending_visibility_test.dart: legacy borrowing stays in SQLite but is excluded from the lending stream
00:19 +274 -2: /home/runner/work/Byaj/Byaj/test/state/person_sort_test.dart: all person sort orders, active dates and missing dates
00:20 +275 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a fresh install has no PIN and is not locked
00:20 +276 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a stored PIN locks the app on start-up
00:20 +277 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: setPin stores exactly four digits and disarms the current session
00:20 +278 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a PIN that is not exactly four digits is refused
00:20 +279 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: checkPin verifies without unlocking
00:20 +280 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: verifyPin unlocks on a match and refuses a wrong PIN
00:20 +281 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: clearPin refuses a wrong PIN and keeps the stored one
00:20 +282 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards biometric unlock is a no-op while the app is not locked
00:20 +283 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards a short background trip stays inside the 30 second grace period
00:20 +284 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards a resume with no matching pause never re-locks
00:20 +285 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate a cancelled prompt is a refusal
00:20 +286 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate a wrong PIN is a refusal
00:20 +287 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate the current PIN opens the gate
00:20 +288 -2: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate with no PIN configured the gate is open, not stuck
00:20 +289 -2: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Noto Sans Devanagari is registered as a fallback, not the primary font
00:20 +290 -2: /home/runner/work/Byaj/Byaj/test/widget_test.dart: both brightnesses are built from a matching palette
00:20 +291 -2: /home/runner/work/Byaj/Byaj/test/widget_test.dart: money text uses tabular figures so columns line up
00:20 +292 -2: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:20 +293 -2: /home/runner/work/Byaj/Byaj/test/widget_test.dart: lend and borrow stay visually distinct
00:20 +294 -2: Some tests failed.

Failing tests:
  /home/runner/work/Byaj/Byaj/test/data/pdf_statement_test.dart: generates a PDF for a Devanagari person with a loan and payment
  /home/runner/work/Byaj/Byaj/test/ui/interest_due_date_test.dart: person card and loan detail display the replayed due date
--> exit=1
FAILED: Test (exit 1)

===================================================================
### Build release APK
===================================================================
$ flutter build apk --release
Upgrading build.gradle.kts
Running Gradle task 'assembleRelease'...                        

FAILURE: Build failed with an exception.

* Where:
Settings file '/home/runner/work/Byaj/Byaj/android/settings.gradle.kts' line: 20

* What went wrong:
Error resolving plugin [id: 'dev.flutter.flutter-plugin-loader', version: '1.0.0']
> A problem occurred configuring project ':gradle'.
   > Could not resolve all artifacts for configuration 'classpath'.
      > Could not resolve org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
        Required by:
            buildscript of project ':gradle'
            buildscript of project ':gradle' > org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7 > org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.5.7
         > Repository Gradle Central Plugin Repository is disabled due to earlier error below:
            > Could not resolve org.jetbrains.kotlin:kotlin-gradle-plugins-bom:2.2.20.
               > Could not get resource 'https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-gradle-plugins-bom/2.2.20/kotlin-gradle-plugins-bom-2.2.20.pom'.
                  > Could not GET 'https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-gradle-plugins-bom/2.2.20/kotlin-gradle-plugins-bom-2.2.20.pom'. Received status code 429 from server: Too Many Requests
> There are 5 more failures with identical causes.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 26s
Running Gradle task 'assembleRelease'...                           27.2s
[!] Gradle threw an error while downloading artifacts from the network.
Retrying Gradle Build: #1, wait time: 100ms
Running Gradle task 'assembleRelease'...                        

FAILURE: Build failed with an exception.

* Where:
Settings file '/home/runner/work/Byaj/Byaj/android/settings.gradle.kts' line: 20

* What went wrong:
Error resolving plugin [id: 'dev.flutter.flutter-plugin-loader', version: '1.0.0']
> A problem occurred configuring project ':gradle'.
   > Could not resolve all artifacts for configuration 'classpath'.
      > Could not resolve org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
        Required by:
            buildscript of project ':gradle'
            buildscript of project ':gradle' > org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7 > org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.5.7
         > Repository Gradle Central Plugin Repository is disabled due to earlier error below:
            > Could not resolve org.jetbrains.kotlin:kotlin-gradle-plugins-bom:2.2.20.
               > Could not get resource 'https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-gradle-plugins-bom/2.2.20/kotlin-gradle-plugins-bom-2.2.20.pom'.
                  > Could not GET 'https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-gradle-plugins-bom/2.2.20/kotlin-gradle-plugins-bom-2.2.20.pom'. Received status code 429 from server: Too Many Requests
> There are 5 more failures with identical causes.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 6s
Running Gradle task 'assembleRelease'...                            6.7s
[!] Gradle threw an error while downloading artifacts from the network.
Gradle task assembleRelease failed with exit code 1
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
### Build split-per-ABI release APKs
===================================================================
$ flutter build apk --release --split-per-abi
Running Gradle task 'assembleRelease'...                        

FAILURE: Build failed with an exception.

* Where:
Settings file '/home/runner/work/Byaj/Byaj/android/settings.gradle.kts' line: 20

* What went wrong:
Error resolving plugin [id: 'dev.flutter.flutter-plugin-loader', version: '1.0.0']
> A problem occurred configuring project ':gradle'.
   > Could not resolve all artifacts for configuration 'classpath'.
      > Could not resolve org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
        Required by:
            buildscript of project ':gradle'
            buildscript of project ':gradle' > org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7 > org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.5.7
         > Repository Gradle Central Plugin Repository is disabled due to earlier error below:
            > Could not resolve org.jetbrains.kotlin:kotlin-gradle-plugins-bom:2.2.20.
               > Could not get resource 'https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-gradle-plugins-bom/2.2.20/kotlin-gradle-plugins-bom-2.2.20.pom'.
                  > Could not GET 'https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-gradle-plugins-bom/2.2.20/kotlin-gradle-plugins-bom-2.2.20.pom'. Received status code 429 from server: Too Many Requests
> There are 5 more failures with identical causes.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 6s
Running Gradle task 'assembleRelease'...                            6.7s
[!] Gradle threw an error while downloading artifacts from the network.
Retrying Gradle Build: #1, wait time: 100ms
Running Gradle task 'assembleRelease'...                        

FAILURE: Build failed with an exception.

* Where:
Settings file '/home/runner/work/Byaj/Byaj/android/settings.gradle.kts' line: 20

* What went wrong:
Error resolving plugin [id: 'dev.flutter.flutter-plugin-loader', version: '1.0.0']
> A problem occurred configuring project ':gradle'.
   > Could not resolve all artifacts for configuration 'classpath'.
      > Could not resolve org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
        Required by:
            buildscript of project ':gradle'
            buildscript of project ':gradle' > org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7 > org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.5.7
         > Repository Gradle Central Plugin Repository is disabled due to earlier error below:
            > Could not resolve org.jetbrains.kotlin:kotlin-gradle-plugins-bom:2.2.20.
               > Could not get resource 'https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-gradle-plugins-bom/2.2.20/kotlin-gradle-plugins-bom-2.2.20.pom'.
                  > Could not GET 'https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-gradle-plugins-bom/2.2.20/kotlin-gradle-plugins-bom-2.2.20.pom'. Received status code 429 from server: Too Many Requests
> There are 5 more failures with identical causes.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 6s
Running Gradle task 'assembleRelease'...                            6.7s
[!] Gradle threw an error while downloading artifacts from the network.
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
no merged release manifest found

===================================================================
### Summary
===================================================================
FAILED=1
```
