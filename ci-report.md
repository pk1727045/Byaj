# CI build report

run: 49751559965 - commit 05b5d230cc360a17d2f236f4106ec56c2872cd68 - ref arena/650487fa-byaj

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
Flutter 3.50.3 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 493b58a7f9 (6 days ago) • 2026-12-10 11:52:49 -0800
Engine • hash c2f14115add05f48beb96e5b5fbd13086b6e8dd7 (revision 9512202666) (6 days ago) • 2026-12-10 00:27:21.000Z
Tools • Dart 3.14.3 • DevTools 2.61.0
--> exit=0

===================================================================
### Install dependencies
===================================================================
$ flutter pub get
Resolving dependencies...
Downloading packages...
  _fe_analyzer_shared 111.0.0 (112.0.0 available)
! analyzer 14.7.0 (overridden) (14.8.0 available)
  bidi 2.0.13 (3.0.0 available)
  cross_file 0.3.5+5 (0.4.0 available)
  flutter_riverpod 2.6.1 (3.5.0 available)
  material_color_utilities 0.13.0 (0.13.1 available)
  qr 3.0.3 (4.0.1 available)
  riverpod 2.6.1 (3.5.0 available)
  sqlite3_flutter_libs 0.5.42 (0.6.0+eol available)
  test_api 0.7.14 (0.7.16 available)
  vector_math 2.4.3 (2.4.4 available)
Got dependencies!
11 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.
Upgrading analysis_options.yaml to exclude build and platform directories.
--> exit=0

===================================================================
### Resolved dependency versions
===================================================================
$ flutter pub deps --style=compact
Dart SDK 3.14.3
Flutter SDK 3.50.3
byaj_book 1.1.0+2

dependencies:
- drift 2.36.0 [async convert collection meta stream_channel sqlite3 path stack_trace web]
- file_picker 13.6.3 [flutter file_picker_platform_interface android_file_picker file_picker_darwin file_picker_linux windows_file_picker file_picker_web cross_file]
- flutter 0.0.0 [characters collection listen material_color_utilities meta vector_math sky_engine]
- flutter_localizations 0.0.0 [flutter intl path]
- flutter_riverpod 2.6.1 [collection flutter meta riverpod state_notifier]
- flutter_secure_storage 11.2.0 [flutter flutter_secure_storage_darwin flutter_secure_storage_linux flutter_secure_storage_platform_interface flutter_secure_storage_web flutter_secure_storage_windows meta]
- intl 0.20.3 [clock meta path]
- local_auth 3.0.4 [flutter local_auth_android local_auth_darwin local_auth_platform_interface local_auth_windows]
- path 1.9.1
- path_provider 2.1.6 [flutter path_provider_android path_provider_foundation path_provider_linux path_provider_platform_interface path_provider_windows]
- pdf 3.13.1 [archive barcode bidi crypto image meta path_parsing vector_math xml]
- share_plus 13.3.1 [cross_file meta mime flutter flutter_web_plugins share_plus_platform_interface file url_launcher_web url_launcher_windows url_launcher_linux url_launcher_platform_interface ffi web win32]
- sqlite3_flutter_libs 0.5.42 [flutter]
- url_launcher 6.3.3 [flutter url_launcher_android url_launcher_ios url_launcher_linux url_launcher_macos url_launcher_platform_interface url_launcher_web url_launcher_windows]

dev dependencies:
- build_runner 2.17.1 [analyzer args async build build_config build_daemon built_collection built_value collection convert crypto dart_style glob graphs http_multi_server io json_annotation logging meta mime package_config path pool pub_semver shelf shelf_web_socket stream_transform watcher web_socket_channel yaml]
- drift_dev 2.36.0 [charcode collection recase meta path json_annotation stream_transform args logging cli_util yaml yaml_edit io drift sqlite3 sqlparser analyzer source_span package_config pub_semver build build_config dart_style source_gen string_scanner]
- flutter_lints 6.0.0 [lints]
- flutter_test 0.0.0 [flutter test_api matcher path fake_async clock stack_trace vector_math leak_tracker_flutter_testing collection meta stream_channel]

dependency overrides:
- analyzer 14.7.0 [_fe_analyzer_shared collection convert crypto glob meta package_config path pub_semver source_span watcher yaml]

transitive dependencies:
- _fe_analyzer_shared 111.0.0 [meta]
- android_file_picker 2.4.1 [flutter file_picker_platform_interface cross_file path]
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
- file_picker_darwin 2.7.1 [flutter file_picker_platform_interface cross_file path]
- file_picker_linux 2.1.0 [flutter file_picker_platform_interface cross_file dbus path]
- file_picker_platform_interface 4.5.0 [flutter plugin_platform_interface cross_file path]
- file_picker_web 4.4.0 [flutter flutter_web_plugins file_picker_platform_interface cross_file meta path web]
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
- http_parser 4.1.3 [collection source_span string_scanner typed_data]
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
- local_auth_android 2.4.0 [flutter flutter_plugin_android_lifecycle local_auth_platform_interface meta]
- local_auth_darwin 2.2.0 [flutter local_auth_platform_interface meta]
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
- sqlparser 0.46.0 [meta collection source_span charcode]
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
- uuid 4.7.0 [crypto fixnum]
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
  25s compiling builders/aot
  0s drift_dev on 360 inputs; lib/app_info.dart
  1s drift_dev on 360 inputs: 1 output; lib/data/backup/backup_codec.dart
  3s drift_dev on 360 inputs: 6 output; spent 2s analyzing; lib/data/mappers.dart
  7s drift_dev on 360 inputs: 21 output; spent 5s analyzing, 1s resolving; lib/features/calculator/calculator_modes_page.dart
  9s drift_dev on 360 inputs: 22 output; spent 7s analyzing, 1s resolving; lib/features/calculator/calculator_page.dart
  10s drift_dev on 360 inputs: 88 skipped, 176 output, 93 no-op; spent 7s analyzing, 1s resolving; test/ui/tab_navigation_test.dart.types.temp.dart
  10s drift_dev on 360 inputs: 90 skipped, 176 output, 94 no-op; spent 7s analyzing, 1s resolving
  0s source_gen:combining_builder on 180 inputs; lib/app_info.dart
  0s source_gen:combining_builder on 180 inputs: 90 skipped, 1 output, 89 no-op
  Built with build_runner/aot in 36s; wrote 177 outputs.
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
total 156
drwxr-xr-x 2 runner runner  4096 Dec 16 08:17 .
drwxr-xr-x 9 runner runner  4096 Dec 16 08:16 ..
-rw-r--r-- 1 runner runner 15711 Dec 16 08:16 app_en.arb
-rw-r--r-- 1 runner runner 24215 Dec 16 08:16 app_hi.arb
-rw-r--r-- 1 runner runner 50823 Dec 16 08:17 app_localizations.dart
-rw-r--r-- 1 runner runner 20792 Dec 16 08:17 app_localizations_en.dart
-rw-r--r-- 1 runner runner 29288 Dec 16 08:17 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Analyzing Byaj...                                               
No issues found! (ran in 9.0s)
--> exit=0

===================================================================
### Test
===================================================================
$ flutter test --reporter expanded
00:00 +0: loading /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart
00:00 +0: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: the ledger starts with audit rows for the loan and the payment
00:00 +1: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a calculation is stored exactly as it was computed
00:00 +2: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting a linked payment recalculates the loan
00:00 +3: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording a double-tapped CALCULATE does not write a second row
00:00 +4: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: actual event dates are sorted and stay in sync after edits
00:00 +5: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: actual event dates are sorted and stay in sync after edits
00:00 +6: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording the list the screen shows is newest first
00:00 +7: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: v4 payments migrate with person id and nullable loan link
00:00 +8: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: v4 payments migrate with person id and nullable loan link
00:00 +9: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: recording recording writes no audit row
00:00 +10: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: v3 migration backfills actual dates and preserves rows
00:00 +11: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting deleting one calculation leaves the ledger untouched
00:00 +12: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: legacy payment can be matched safely by creation time
00:00 +13: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: deleting deleting all calculations leaves the ledger untouched
00:00 +14: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: ambiguous legacy matching fails without modifying data
00:00 +15: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: ambiguous legacy matching fails without modifying data
00:00 +16: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration the schema is at version 5
00:00 +17: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: editing payment preserves its exact id on the edit history entry
00:00 +18: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration upgrading v2 adds payment links without losing ledger rows
00:00 +19: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: deleting a loan marks its payments deleted
00:00 +20: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration upgrading from v1 creates the calculator history table
00:00 +21: /home/runner/work/Byaj/Byaj/test/data/history_delete_test.dart: loan-created deletion removes its payments and history
00:00 +22: /home/runner/work/Byaj/Byaj/test/data/calculator_history_test.dart: migration upgrading from v1 keeps every existing ledger row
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
00:00 +32: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: settled and active loans share payments without double counting
00:00 +32: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: older files a backup from a newer app is refused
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
00:00 +33: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: settled and active loans share payments without double counting
00:00 +33: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing corrupt JSON is rejected before the database is touched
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
00:00 +34: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: settled and active loans share payments without double counting
00:00 +34: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a payment pointing at an unknown loan is rejected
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
00:01 +35: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a payment pointing at an unknown loan is rejected
00:01 +36: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: deleting a payment restores the original accrual date without changing the loan
00:01 +36: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a failure halfway through the insert rolls the whole restore back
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
00:01 +37: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: a bad file changes nothing a failure halfway through the insert rolls the whole restore back
00:01 +38: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: editing a legacy loan-linked payment uses earliest person date and unlinks it
00:01 +38: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the export filename carries a timestamp to the second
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
00:01 +39: /home/runner/work/Byaj/Byaj/test/data/backup_roundtrip_test.dart: the export filename carries a timestamp to the second
00:01 +40: /home/runner/work/Byaj/Byaj/test/data/person_ledger_integration_test.dart: combined ledger, history reversal and backup round trip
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
00:03 +68: /home/runner/work/Byaj/Byaj/test/ui/chip_theme_test.dart: filter chips use contrasting colors in Brightness.light
00:04 +69: /home/runner/work/Byaj/Byaj/test/ui/chip_theme_test.dart: filter chips use contrasting colors in Brightness.dark
00:04 +70: /home/runner/work/Byaj/Byaj/test/ui/motion_test.dart: rupee counter finishes with exact Indian grouping
00:04 +71: /home/runner/work/Byaj/Byaj/test/ui/motion_test.dart: reduced motion is respected and loader disposes
00:04 +72: /home/runner/work/Byaj/Byaj/test/ui/motion_test.dart: active loader disposes its ticker
00:08 +73: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:08 +74: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:09 +75: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:09 +76: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:09 +77: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:09 +78: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:09 +79: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: person menu and action chooser have the requested options
00:09 +80: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: export chooser fits hi Brightness.dark whatsapp=false
00:09 +81: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: active loan card offers edit and confirmed delete
00:09 +82: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: active loan card offers edit and confirmed delete
00:09 +83: /home/runner/work/Byaj/Byaj/test/ui/person_actions_test.dart: active loan card offers edit and confirmed delete
00:09 +84: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: selecting ExportChoice.save returns its action
00:09 +85: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: selecting ExportChoice.share returns its action
00:09 +86: /home/runner/work/Byaj/Byaj/test/ui/export_choice_test.dart: cancelling returns null
00:10 +87: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: PinField reports the PIN on the fourth digit and not before
00:10 +88: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:10 +89: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:11 +90: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:11 +91: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:11 +92: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp en Brightness.light
00:11 +93: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates removal verifies the PIN and disables biometrics
00:11 +94: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates removal verifies the PIN and disables biometrics
00:11 +95: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates removal verifies the PIN and disables biometrics
00:11 +96: /home/runner/work/Byaj/Byaj/test/ui/history_navigation_test.dart: history button fits and opens history at 360dp hi Brightness.dark
00:12 +97: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates turning Biometric Unlock off needs the current PIN
00:12 +98: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates cancelling the PIN prompt leaves Biometric Unlock on
00:12 +99: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates changing the PIN asks for the old one first
00:12 +100: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +101: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +102: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +103: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +104: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +105: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +106: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +107: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +108: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +109: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +110: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +111: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +112: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +113: /home/runner/work/Byaj/Byaj/test/ui/pin_lock_test.dart: settings security gates with no PIN yet, setting one skips the old-PIN step
00:12 +114: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form a ten-digit number validates
00:12 +115: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form a ten-digit number validates
00:13 +116: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form a blank field validates
00:13 +117: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form nine digits are refused and the field still holds them
00:13 +118: /home/runner/work/Byaj/Byaj/test/ui/phone_input_test.dart: in a real form pasting a long number is capped, not rejected
00:13 +119: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +120: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +121: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +122: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +123: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +124: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +125: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +126: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +127: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +128: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +129: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +130: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:13 +131: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:14 +132: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:14 +133: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.light
00:14 +134: /home/runner/work/Byaj/Byaj/test/ui/money_input_test.dart: Indian grouping while typing every keystroke from 1 to 12 digits is accepted
00:14 +135: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +136: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +137: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +138: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +139: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +140: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +141: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +142: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +143: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +144: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +145: /home/runner/work/Byaj/Byaj/test/ui/lending_only_test.dart: ledger shows lending only in Brightness.dark
00:14 +146: /home/runner/work/Byaj/Byaj/test/ui/event_color_test.dart: all history event colors are semantic and legible
00:14 +147: /home/runner/work/Byaj/Byaj/test/ui/event_color_test.dart: all history event colors are semantic and legible
00:15 +148: /home/runner/work/Byaj/Byaj/test/ui/tab_navigation_test.dart: bottom navigation has three tabs in the correct order
00:16 +149: /home/runner/work/Byaj/Byaj/test/ui/emi_page_test.dart: calculator mode switches without losing simple calculator
00:17 +150: /home/runner/work/Byaj/Byaj/test/ui/emi_page_test.dart: out of range loan input keeps slider safe at 360dp
00:17 +151: /home/runner/work/Byaj/Byaj/test/ui/interest_due_date_test.dart: person card and loan detail display the replayed due date
00:18 +152: /home/runner/work/Byaj/Byaj/test/ui/interest_due_date_test.dart: person card and loan detail display the replayed due date
00:18 +153: /home/runner/work/Byaj/Byaj/test/ui/emi_page_test.dart: person plan pre-fills and reset never changes ledger
00:19 +154: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: history balance labels contain one rupee symbol per amount
00:19 +155: /home/runner/work/Byaj/Byaj/test/ui/history_compact_test.dart: three history controls fit at 360dp in en Brightness.light
00:19 +156: /home/runner/work/Byaj/Byaj/test/ui/person_payment_form_test.dart: person payment has no loan picker and previews the combined split
00:19 +157: /home/runner/work/Byaj/Byaj/test/ui/person_payment_form_test.dart: person payment has no loan picker and previews the combined split
00:19 +158: /home/runner/work/Byaj/Byaj/test/ui/person_payment_form_test.dart: person payment has no loan picker and previews the combined split
00:20 +159: /home/runner/work/Byaj/Byaj/test/ui/person_payment_form_test.dart: person payment has no loan picker and previews the combined split
00:20 +160: /home/runner/work/Byaj/Byaj/test/services/save_document_test.dart: passes exact UTF-8 filename and bytes, propagates success and cancel
00:20 +161: /home/runner/work/Byaj/Byaj/test/services/save_document_test.dart: write errors propagate to the UI
00:20 +162: /home/runner/work/Byaj/Byaj/test/services/statement_filename_test.dart: preserves Latin and Devanagari names in dated file names
00:21 +163: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: daysInMonth handles leap years
00:21 +164: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 1 month lands on the last day of February
00:21 +165: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 2 months returns to the 31st of March
00:21 +166: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 13 months crosses the year boundary
00:21 +167: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) a normal day is unaffected by clamping
00:21 +168: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) time components are ignored (date-only)
00:21 +169: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) whole years
00:21 +170: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) half a month is exactly 1/2, not 0.5-ish
00:21 +171: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 28 Feb is exactly 1 month
00:21 +172: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 29 Feb in a leap year is 1 month
00:21 +173: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 31 Mar is exactly 2 months
00:21 +174: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leftover days are counted from the clamped anchor
00:21 +175: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leap year adds an extra day between 28 Feb and 1 Mar
00:21 +176: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) years + months + days decompose correctly
00:21 +177: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) same start and end date is a zero period
00:21 +178: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) rejects an end date before the start date
00:21 +179: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip formats as YYYY-MM-DD with zero padding
00:21 +180: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip parses back to the same date-only value
00:21 +181: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip strips local time when parsing to date-only
00:21 +182: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip rejects impossible and malformed dates
00:21 +183: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:21 +184: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization keeps the denominator positive
00:21 +185: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization zero always normalizes to 0/1
00:21 +186: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization rejects a zero denominator
00:21 +187: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact 10% p.a. / 12 stays 1/120, never a float
00:21 +188: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact compound growth (1.24)^2 is exactly 1.5376
00:21 +189: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact pow(0) is one and pow(1) is the value itself
00:21 +190: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact rejects negative exponents
00:21 +191: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact multiply and divide keep exactness
00:21 +192: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact division by zero throws
00:21 +193: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact comparison uses cross multiplication
00:21 +194: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise rounds .5 up, below .5 down
00:21 +195: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise ₹1,00,000 at 10% p.a. for one month is ₹833.33
00:21 +196: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise negative ties round away from zero
00:21 +197: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise whole rupees rounding
00:21 +198: /home/runner/work/Byaj/Byaj/test/domain/emi_engine_test.dart: reference default exact paise and effective rate
00:21 +199: /home/runner/work/Byaj/Byaj/test/domain/emi_engine_test.dart: extra amount is divided without interest
00:21 +200: /home/runner/work/Byaj/Byaj/test/domain/emi_engine_test.dart: zero rate and zero loan are supported
00:21 +201: /home/runner/work/Byaj/Byaj/test/domain/emi_engine_test.dart: weighted rate and schedule rounding have no principal drift
00:21 +202: /home/runner/work/Byaj/Byaj/test/domain/emi_engine_test.dart: rate scenarios omit negatives and retain current rate
00:21 +203: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month ₹5,00,000 at 2%/month, 01-Jan-2017 -> 16-Jan-2017 is ₹5,000
00:21 +204: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month same-day accrual is exactly zero
00:21 +205: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test C: simple interest over a partial month zero principal accrues nothing
00:21 +206: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹5,00,000 at 2%/month for 12 months is ₹1,20,000
00:21 +207: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test A/B baseline: simple interest over whole years ₹4,70,000 at 2%/month for 12 months is ₹1,12,800
00:21 +208: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption OFF
00:21 +209: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest yearly compounding, 01-Jan-2020 -> 01-Jul-2021, exemption ON
00:21 +210: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest half-yearly compounding over 18 months has no partial period
00:21 +211: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest quarterly compounding over 18 months
00:21 +212: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest monthly compounding for 12 months is exact to the paise
00:21 +213: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest partial period with leftover days uses a 195/30 factor
00:21 +214: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: Test D: compound interest exemption ON only changes the partial period
00:21 +215: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for 12 months is exactly ₹10,000
00:21 +216: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 10% p.a. for one month is ₹833.33 (1/120, not a decimal)
00:21 +217: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision 12% p.a. for 6 months is exactly ₹6,000
00:21 +218: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: ANNUAL_PERCENT keeps full precision the monthly ratio of 10% p.a. is exactly 1/120
00:21 +219: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 2 rupees per hundred per month == 1/50
00:21 +220: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: MONTHLY_RUPEES scale 1.25% per month (rateScaled 12500) is exactly 1/80
00:21 +221: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 28 Feb accrues a full month
00:21 +222: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 29 Feb (leap year) accrues a full month
00:21 +223: /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: month-end anchors drive accrual, not raw day counts 31 Jan -> 31 Mar accrues exactly two months
00:22 +224: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString formats whole rupees with two decimals
00:22 +225: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString pads single-digit paise
00:22 +226: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToPlainString keeps the sign for negative amounts
00:22 +227: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise accepts whole rupees and up to two decimals
00:22 +228: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise rejects anything else
00:22 +229: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: parseRupeesToPaise round-trips through the input formatter
00:22 +230: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString omits the fraction when it is zero
00:22 +231: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: paiseToInputString keeps the fraction otherwise
00:22 +232: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers rateToInputString trims trailing zeros only
00:22 +233: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled accepts at most four decimals
00:22 +234: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers parseRateToScaled rejects malformed or over-precise input
00:22 +235: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: rateScaled text helpers round-trips a village rate exactly
00:22 +236: /home/runner/work/Byaj/Byaj/test/domain/paise_input_test.dart: roundHalfUpToStep half rounds up, below half rounds down
00:22 +237: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple accrued interest at 01-Jan-2018 is ₹1,20,000
00:22 +238: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple paying ₹20,000 leaves principal ₹5,00,000 and pending ₹1,00,000
00:22 +239: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple at 01-Jan-2019: ₹1,20,000 current, ₹2,20,000 owed, ₹7,20,000 total
00:22 +240: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 clears pending interest and reduces principal to ₹4,70,000
00:22 +241: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: Test B: same loan, ₹1,50,000 paid on 01-Jan-2018 at 01-Jan-2019: interest ₹1,12,800, total ₹5,82,800
00:22 +242: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: payment exactly equal to pending interest clears pending interest and leaves principal untouched
00:22 +243: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard clamps principal at zero and flags the excess
00:22 +244: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard a zero principal stops all later accrual
00:22 +245: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: overpayment guard the preview reports the overpayment before saving
00:22 +246: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation reduces principal and leaves pending interest untouched
00:22 +247: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: PRINCIPAL_ONLY allocation flags overpayment when the payment exceeds principal
00:22 +248: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation clears part of the pending interest and keeps principal
00:22 +249: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: INTEREST_ONLY allocation flags overpayment beyond the pending interest
00:22 +250: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date apply in (createdAt, id) order and accrue interest only once
00:22 +251: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date order changes the split but never the final balances
00:22 +252: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: two payments on the same date id breaks a tie when createdAt is identical
00:22 +253: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch deleting a payment restores the full interest owed
00:22 +254: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch editing the amount changes the split
00:22 +255: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: edit and delete recalculate from scratch soft-deleted payments are ignored, live ones still count
00:22 +256: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan stops at its settled date, not at today
00:22 +257: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual a settled loan still replays the payments it already holds
00:22 +258: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: settled loans freeze accrual settled status without a settled date is not treated as settled
00:22 +259: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates an as-of date before the loan start accrues nothing
00:22 +260: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: degenerate dates a loan with no payments and today == start date has zero interest
00:22 +261: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals raw totals keep paise precision
00:22 +262: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_1 rounds the payable total to the nearest rupee
00:22 +263: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: display rounding applies only to final totals RUPEE_10 rounds the payable total to the nearest ten rupees
00:22 +264: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps every period and payment appears with running balances
00:22 +265: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps pending interest never compounds
00:22 +266: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps a two year period with no payments accrues linearly
00:22 +267: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: audit ledger steps borrow loans carry their direction through the snapshot
00:22 +268: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects non-positive amounts
00:22 +269: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules rejects a payment dated before the loan start
00:22 +270: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks payments on a settled loan until it is reopened
00:22 +271: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks moving the start date past an existing payment
00:22 +272: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blocks a settled date before the loan start
00:22 +273: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules blank person names are rejected
00:22 +274: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: validation rules the calculator refuses an inconsistent ledger
00:22 +275: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form reports the exact split and the balances after saving
00:22 +276: /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: preview for the payment form replaces the payment being edited instead of double counting
00:22 +277: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: paismal replay is chronological and follows anchor-day accrual
00:22 +278: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: combined interest is paid before any principal, oldest first
00:22 +279: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: interest-first clears both loans before principal and advances eligible cursors
00:22 +280: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: principal overflows oldest first and excess never makes it negative
00:22 +281: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: one loan matches existing calculator across payment rules
00:22 +282: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: payments cannot be allocated to loans that have not started
00:22 +283: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: same-day payments are replayed by created timestamp then id
00:22 +284: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: interest-only and principal-only respect their allocation limits
00:22 +285: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: settled loans participate through settlement day but not afterward
00:22 +286: /home/runner/work/Byaj/Byaj/test/domain/person_ledger_calculator_test.dart: future and deleted payments do not change the as-of ledger
00:23 +287: /home/runner/work/Byaj/Byaj/test/state/lending_visibility_test.dart: legacy borrowing stays in SQLite but is excluded from the lending stream
00:23 +288: /home/runner/work/Byaj/Byaj/test/state/person_sort_test.dart: all person sort orders, active dates and missing dates
00:23 +289: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a fresh install has no PIN and is not locked
00:23 +290: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a stored PIN locks the app on start-up
00:23 +291: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: setPin stores exactly four digits and disarms the current session
00:23 +292: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: a PIN that is not exactly four digits is refused
00:23 +293: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: checkPin verifies without unlocking
00:23 +294: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: verifyPin unlocks on a match and refuses a wrong PIN
00:23 +295: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: clearPin refuses a wrong PIN and keeps the stored one
00:23 +296: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards biometric unlock is a no-op while the app is not locked
00:23 +297: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards a short background trip stays inside the 30 second grace period
00:23 +298: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the re-arm and loop guards a resume with no matching pause never re-locks
00:23 +299: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate a cancelled prompt is a refusal
00:23 +300: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate a wrong PIN is a refusal
00:23 +301: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate the current PIN opens the gate
00:23 +302: /home/runner/work/Byaj/Byaj/test/state/lock_controller_test.dart: the security gate with no PIN configured the gate is open, not stuck
00:23 +303: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Noto Sans Devanagari is registered as a fallback, not the primary font
00:23 +304: /home/runner/work/Byaj/Byaj/test/widget_test.dart: both brightnesses are built from a matching palette
00:23 +305: /home/runner/work/Byaj/Byaj/test/widget_test.dart: money text uses tabular figures so columns line up
00:23 +306: /home/runner/work/Byaj/Byaj/test/widget_test.dart: Devanagari and Latin text both lay out without error
00:24 +307: /home/runner/work/Byaj/Byaj/test/widget_test.dart: lend and borrow stay visually distinct
00:24 +308: All tests passed!
--> exit=0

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

BUILD FAILED in 29s
Running Gradle task 'assembleRelease'...                           29.8s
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
Running Gradle task 'assembleRelease'...                            6.8s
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
Running Gradle task 'assembleRelease'...                            6.8s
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
