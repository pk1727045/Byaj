# CI build report

run: 46378125805 - commit dd81107827a48d52f487f9fce5a8848eaa33a03a - ref arena/650487fa-byaj

```text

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
  file_picker 8.3.7 (13.4.1 available)
  flutter_riverpod 2.6.1 (3.5.0 available)
  flutter_secure_storage 9.2.4 (11.2.0 available)
  flutter_secure_storage_linux 1.2.3 (3.0.3 available)
  flutter_secure_storage_macos 3.1.3 (4.0.0 available)
  flutter_secure_storage_platform_interface 1.1.2 (2.1.1 available)
  flutter_secure_storage_web 1.2.1 (2.1.1 available)
  flutter_secure_storage_windows 3.1.2 (4.2.2 available)
  js 0.6.7 (0.7.2 available)
  local_auth 2.3.0 (3.0.2 available)
  local_auth_android 1.0.56 (2.3.0 available)
  local_auth_darwin 1.6.1 (2.0.5 available)
  local_auth_windows 1.0.11 (2.0.2 available)
  material_color_utilities 0.13.0 (0.13.1 available)
  qr 3.0.3 (4.0.1 available)
  riverpod 2.6.1 (3.5.0 available)
  share_plus 10.1.4 (13.3.1 available)
  share_plus_platform_interface 5.0.2 (7.2.0 available)
  sqlite3_flutter_libs 0.5.42 (0.6.0+eol available)
  test_api 0.7.14 (0.7.15 available)
  vector_math 2.4.3 (2.4.4 available)
  win32 5.15.0 (6.4.0 available)
Got dependencies!
23 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.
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
- file_picker 8.3.7 [flutter flutter_web_plugins flutter_plugin_android_lifecycle plugin_platform_interface ffi path win32 cross_file web]
- flutter 0.0.0 [characters collection listen material_color_utilities meta vector_math sky_engine]
- flutter_localizations 0.0.0 [flutter intl path]
- flutter_riverpod 2.6.1 [collection flutter meta riverpod state_notifier]
- flutter_secure_storage 9.2.4 [flutter flutter_secure_storage_linux flutter_secure_storage_macos flutter_secure_storage_platform_interface flutter_secure_storage_web flutter_secure_storage_windows meta]
- intl 0.20.3 [clock meta path]
- local_auth 2.3.0 [flutter local_auth_android local_auth_darwin local_auth_platform_interface local_auth_windows]
- path 1.9.1
- path_provider 2.1.6 [flutter path_provider_android path_provider_foundation path_provider_linux path_provider_platform_interface path_provider_windows]
- pdf 3.13.1 [archive barcode bidi crypto image meta path_parsing vector_math xml]
- share_plus 10.1.4 [cross_file meta mime flutter flutter_web_plugins share_plus_platform_interface file url_launcher_web url_launcher_windows url_launcher_linux url_launcher_platform_interface ffi web win32]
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
- fake_async 1.3.3 [clock collection]
- ffi 2.2.0
- file 7.0.1 [meta path]
- fixnum 1.1.1
- flutter_plugin_android_lifecycle 2.0.35 [flutter]
- flutter_secure_storage_linux 1.2.3 [flutter flutter_secure_storage_platform_interface]
- flutter_secure_storage_macos 3.1.3 [flutter flutter_secure_storage_platform_interface]
- flutter_secure_storage_platform_interface 1.1.2 [flutter plugin_platform_interface]
- flutter_secure_storage_web 1.2.1 [flutter flutter_secure_storage_platform_interface flutter_web_plugins js]
- flutter_secure_storage_windows 3.1.2 [ffi flutter flutter_secure_storage_platform_interface path path_provider win32]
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
- js 0.6.7 [meta]
- json_annotation 4.12.0 [meta]
- leak_tracker 11.0.2 [clock collection meta path vm_service]
- leak_tracker_flutter_testing 3.0.10 [flutter leak_tracker leak_tracker_testing matcher meta]
- leak_tracker_testing 3.0.2 [leak_tracker matcher meta]
- lints 6.1.0
- listen 1.0.1 [meta]
- local_auth_android 1.0.56 [flutter flutter_plugin_android_lifecycle intl local_auth_platform_interface]
- local_auth_darwin 1.6.1 [flutter intl local_auth_platform_interface]
- local_auth_platform_interface 1.1.0 [flutter plugin_platform_interface]
- local_auth_windows 1.0.11 [flutter local_auth_platform_interface]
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
- share_plus_platform_interface 5.0.2 [cross_file flutter meta mime plugin_platform_interface path_provider uuid]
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
- win32 5.15.0 [ffi]
- xdg_directories 1.1.0 [meta path]
- xml 7.1.0 [args collection meta petitparser]
- yaml 3.1.4 [collection source_span string_scanner]
- yaml_edit 2.2.4 [collection meta source_span yaml]
--> exit=0

===================================================================
### Code generation (Drift)
===================================================================
$ dart run build_runner build --delete-conflicting-outputs
  compiling builders/aot
  30s compiling builders/aot
W These options have been removed and were ignored: --delete-conflicting-outputs
  0s drift_dev on 116 inputs; lib/data/backup/backup_codec.dart
W drift_dev on lib/data/backup/backup_codec.dart:
  Could not resolve Dart library package:byaj_book/data/backup/backup_codec.dart
  16:1: The library directive must appear before all other directives.
  1s drift_dev on 116 inputs: 1 output; spent 1s sdk; lib/data/db/app_database.dart
  6s drift_dev on 116 inputs: 13 output; spent 4s analyzing, 1s sdk; lib/features/history/history_page.dart
W drift_dev on lib/data/backup/backup_codec.dart:
  Could not resolve Dart library package:byaj_book/data/backup/backup_codec.dart
  16:1: The library directive must appear before all other directives.
  6s drift_dev on 116 inputs: 29 skipped, 56 output, 31 no-op; spent 4s analyzing, 1s sdk
  0s source_gen:combining_builder on 58 inputs; lib/data/backup/backup_codec.dart
  0s source_gen:combining_builder on 58 inputs: 29 skipped, 1 output, 28 no-op
  Built with build_runner/aot in 37s; wrote 57 outputs.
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
total 40
drwxr-xr-x 2 runner runner  4096 Nov 30 08:01 .
drwxr-xr-x 8 runner runner  4096 Nov 30 08:00 ..
-rw-r--r-- 1 runner runner  2796 Nov 30 08:00 app_en.arb
-rw-r--r-- 1 runner runner  2714 Nov 30 08:00 app_hi.arb
-rw-r--r-- 1 runner runner 11097 Nov 30 08:02 app_localizations.dart
-rw-r--r-- 1 runner runner  3115 Nov 30 08:02 app_localizations_en.dart
-rw-r--r-- 1 runner runner  4123 Nov 30 08:02 app_localizations_hi.dart

===================================================================
### Analyze
===================================================================
$ flutter analyze --no-fatal-infos
Analyzing Byaj...                                               

  error • The library directive must appear before all other directives. Try moving the library directive before any other directives • lib/data/backup/backup_codec.dart:16:1 • library_directive_not_first
  error • The function 'Value' isn't defined. Try importing the library that defines 'Value', correcting the name to the name of an existing function, or defining a function named 'Value' • lib/data/mappers.dart:66:24 • undefined_function
  error • The function 'Value' isn't defined. Try importing the library that defines 'Value', correcting the name to the name of an existing function, or defining a function named 'Value' • lib/data/mappers.dart:69:12 • undefined_function
  error • The function 'Value' isn't defined. Try importing the library that defines 'Value', correcting the name to the name of an existing function, or defining a function named 'Value' • lib/data/mappers.dart:87:11 • undefined_function
  error • The function 'Value' isn't defined. Try importing the library that defines 'Value', correcting the name to the name of an existing function, or defining a function named 'Value' • lib/data/mappers.dart:118:11 • undefined_function
  error • Undefined class 'InterestSpec'. Try changing the name to the name of an existing class, or creating a class with the name 'InterestSpec' • lib/data/repositories/ledger_repository.dart:144:14 • undefined_class
  error • Undefined class 'InterestSpec'. Try changing the name to the name of an existing class, or creating a class with the name 'InterestSpec' • lib/data/repositories/ledger_repository.dart:190:14 • undefined_class
  error • The argument type 'String' can't be assigned to the parameter type 'num'.  • lib/domain/paise.dart:22:7 • argument_type_not_assignable
   info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/features/calculator/calculator_page.dart:1:1 • deprecated_member_use
   info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/features/history/history_page.dart:1:1 • deprecated_member_use
   info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/features/ledger/ledger_page.dart:1:1 • deprecated_member_use
   info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/features/settings/settings_page.dart:1:1 • deprecated_member_use
   info • 'GlobalMaterialLocalizations' is deprecated and shouldn't be used. Use GlobalMaterialLocalizations from package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/l10n/app_localizations.dart:90:5 • deprecated_member_use
   info • 'GlobalCupertinoLocalizations' is deprecated and shouldn't be used. Use GlobalCupertinoLocalizations from package:cupertino_ui/cupertino_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/l10n/app_localizations.dart:91:5 • deprecated_member_use
   info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:1:1 • deprecated_member_use
  error • Undefined name 'appLocaleProvider'. Try correcting the name to one that is defined, or defining the name • lib/main.dart:23:25 • undefined_identifier
   info • 'GlobalMaterialLocalizations' is deprecated and shouldn't be used. Use GlobalMaterialLocalizations from package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:27:9 • deprecated_member_use
   info • 'GlobalCupertinoLocalizations' is deprecated and shouldn't be used. Use GlobalCupertinoLocalizations from package:cupertino_ui/cupertino_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/main.dart:29:9 • deprecated_member_use
   info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/state/app_settings.dart:10:1 • deprecated_member_use
   info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/app_shell.dart:1:1 • deprecated_member_use
   info • 'package:flutter/material.dart' is deprecated and shouldn't be used. Use package:material_ui/material_ui.dart instead. This feature was deprecated after v3.47.0-0.0.pre. Try replacing the use of the deprecated member with the replacement • lib/ui/theme.dart:11:1 • deprecated_member_use
   info • The import of 'package:flutter/services.dart' is unnecessary because all of the used elements are also provided by the import of 'package:flutter/material.dart'. Try removing the import directive • lib/ui/theme.dart:12:8 • unnecessary_import
   info • The imported package 'material_ui' isn't a dependency of the importing package. Try adding a dependency for 'material_ui' in the 'pubspec.yaml' file • test/widget_test.dart:9:8 • depend_on_referenced_packages
  error • Target of URI doesn't exist: 'package:material_ui/material_ui.dart'. Try creating the file referenced by the URI, or try using a URI for a file that does exist • test/widget_test.dart:9:8 • uri_does_not_exist
  error • The name 'MyApp' isn't a class. Try correcting the name to match an existing class • test/widget_test.dart:16:35 • creation_with_non_type
  error • Undefined name 'Icons'. Try correcting the name to one that is defined, or defining the name • test/widget_test.dart:23:34 • undefined_identifier

26 issues found. (ran in 5.4s)
--> exit=1
FAILED: Analyze (exit 1)

===================================================================
### Test
===================================================================
$ flutter test --reporter expanded
00:00 +0: loading /home/runner/work/Byaj/Byaj/test/widget_test.dart
Error: Couldn't resolve the package 'material_ui' in 'package:material_ui/material_ui.dart'.
test/widget_test.dart:9:8: Error: Not found: 'package:material_ui/material_ui.dart'
import 'package:material_ui/material_ui.dart';
       ^
test/widget_test.dart:16:35: Error: Couldn't find constructor 'MyApp'.
    await tester.pumpWidget(const MyApp());
                                  ^^^^^
test/widget_test.dart:23:34: Error: Undefined name 'Icons'.
    await tester.tap(find.byIcon(Icons.add));
                                 ^^^^^
lib/main.dart:23:25: Error: The getter 'appLocaleProvider' isn't defined for the type 'ByajBookApp'.
 - 'ByajBookApp' is from 'package:byaj_book/main.dart' ('lib/main.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'appLocaleProvider'.
      locale: ref.watch(appLocaleProvider),
                        ^^^^^^^^^^^^^^^^^
00:00 +0 -1: loading /home/runner/work/Byaj/Byaj/test/widget_test.dart [E]
  Failed to load "/home/runner/work/Byaj/Byaj/test/widget_test.dart":
  Compilation failed for testPath=/home/runner/work/Byaj/Byaj/test/widget_test.dart: Error: Couldn't resolve the package 'material_ui' in 'package:material_ui/material_ui.dart'.
  test/widget_test.dart:9:8: Error: Not found: 'package:material_ui/material_ui.dart'
  import 'package:material_ui/material_ui.dart';
         ^
  test/widget_test.dart:16:35: Error: Couldn't find constructor 'MyApp'.
      await tester.pumpWidget(const MyApp());
                                    ^^^^^
  test/widget_test.dart:23:34: Error: Undefined name 'Icons'.
      await tester.tap(find.byIcon(Icons.add));
                                   ^^^^^
  lib/main.dart:23:25: Error: The getter 'appLocaleProvider' isn't defined for the type 'ByajBookApp'.
   - 'ByajBookApp' is from 'package:byaj_book/main.dart' ('lib/main.dart').
  Try correcting the name to the name of an existing getter, or defining a getter or field named 'appLocaleProvider'.
        locale: ref.watch(appLocaleProvider),
                          ^^^^^^^^^^^^^^^^^
  .
  Error: The Dart compiler exited unexpectedly.
  package:flutter_tools/src/base/common.dart 36:3  throwToolExit
  package:flutter_tools/src/compile.dart 1029:11   DefaultResidentCompiler._compile.<fn>
  dart:async/future_impl.dart 961:45               Future._propagateToListeners.handleValueCallback
  dart:async/future_impl.dart 990:13               Future._propagateToListeners
  dart:async/future_impl.dart 874:9                Future._propagateToListeners
  dart:async/future_impl.dart 732:5                Future._completeWithValue
  dart:async/future_impl.dart 816:7                Future._asyncCompleteWithValue.<fn>
  dart:async/zone.dart 474:14                      Zone.runGuarded
  dart:async/zone.dart 604:18                      Zone.bindCallbackGuarded.<fn>
  dart:async/schedule_microtask.dart 40:35         _microtaskLoop
  dart:async/schedule_microtask.dart 49:5          _startMicrotaskLoop
  dart:isolate-patch/isolate_patch.dart 127:13     _runPendingImmediateCallback
  dart:isolate-patch/isolate_patch.dart 193:5      _RawReceivePort._handleMessage
  
lib/domain/paise.dart:22:18: Error: The argument type 'String' can't be assigned to the parameter type 'num'.
      valuePaise.toString(),
                 ^
00:00 +0 -2: loading /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart [E]
  Failed to load "/home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart":
  Compilation failed for testPath=/home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: lib/domain/paise.dart:22:18: Error: The argument type 'String' can't be assigned to the parameter type 'num'.
        valuePaise.toString(),
                   ^
  .
00:00 +0 -2: loading /home/runner/work/Byaj/Byaj/test/widget_test.dart [E]
  Error: The Dart compiler exited unexpectedly.
  package:flutter_tools/src/base/common.dart 36:3  throwToolExit
  package:flutter_tools/src/compile.dart 1029:11   DefaultResidentCompiler._compile.<fn>
  dart:async/future_impl.dart 961:45               Future._propagateToListeners.handleValueCallback
  dart:async/future_impl.dart 990:13               Future._propagateToListeners
  dart:async/future_impl.dart 874:9                Future._propagateToListeners
  dart:async/future_impl.dart 732:5                Future._completeWithValue
  dart:async/future_impl.dart 816:7                Future._asyncCompleteWithValue.<fn>
  dart:async/zone.dart 474:14                      Zone.runGuarded
  dart:async/zone.dart 604:18                      Zone.bindCallbackGuarded.<fn>
  dart:async/schedule_microtask.dart 40:35         _microtaskLoop
  dart:async/schedule_microtask.dart 49:5          _startMicrotaskLoop
  dart:isolate-patch/isolate_patch.dart 127:13     _runPendingImmediateCallback
  dart:isolate-patch/isolate_patch.dart 193:5      _RawReceivePort._handleMessage
  
lib/domain/paise.dart:22:18: Error: The argument type 'String' can't be assigned to the parameter type 'num'.
      valuePaise.toString(),
                 ^
00:00 +0 -3: loading /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart [E]
  Failed to load "/home/runner/work/Byaj/Byaj/test/domain/interest_test.dart":
  Compilation failed for testPath=/home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: lib/domain/paise.dart:22:18: Error: The argument type 'String' can't be assigned to the parameter type 'num'.
        valuePaise.toString(),
                   ^
  .
00:00 +0 -3: loading /home/runner/work/Byaj/Byaj/test/widget_test.dart [E]
  Error: The Dart compiler exited unexpectedly.
  package:flutter_tools/src/base/common.dart 36:3  throwToolExit
  package:flutter_tools/src/compile.dart 1029:11   DefaultResidentCompiler._compile.<fn>
  dart:async/future_impl.dart 961:45               Future._propagateToListeners.handleValueCallback
  dart:async/future_impl.dart 990:13               Future._propagateToListeners
  dart:async/future_impl.dart 874:9                Future._propagateToListeners
  dart:async/future_impl.dart 732:5                Future._completeWithValue
  dart:async/future_impl.dart 816:7                Future._asyncCompleteWithValue.<fn>
  dart:async/zone.dart 474:14                      Zone.runGuarded
  dart:async/zone.dart 604:18                      Zone.bindCallbackGuarded.<fn>
  dart:async/schedule_microtask.dart 40:35         _microtaskLoop
  dart:async/schedule_microtask.dart 49:5          _startMicrotaskLoop
  dart:isolate-patch/isolate_patch.dart 127:13     _runPendingImmediateCallback
  dart:isolate-patch/isolate_patch.dart 193:5      _RawReceivePort._handleMessage
  
00:00 +0 -3: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization reduces to lowest terms
00:00 +1 -3: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization keeps the denominator positive
00:00 +2 -3: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization zero always normalizes to 0/1
00:00 +3 -3: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational normalization rejects a zero denominator
00:00 +4 -3: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact 10% p.a. / 12 stays 1/120, never a float
00:00 +5 -3: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact compound growth (1.24)^2 is exactly 1.5376
00:00 +5 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact compound growth (1.24)^2 is exactly 1.5376 [E]
  Expected: BigInt:<3844>
    Actual: BigInt:<961>
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/domain/rational_test.dart 47:7                 main.<fn>.<fn>
  
00:00 +5 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact pow(0) is one and pow(1) is the value itself
00:00 +6 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact rejects negative exponents
00:00 +7 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact multiply and divide keep exactness
00:00 +8 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact division by zero throws
00:00 +9 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact comparison uses cross multiplication
00:00 +10 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise rounds .5 up, below .5 down
00:00 +11 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise ₹1,00,000 at 10% p.a. for one month is ₹833.33
00:00 +12 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise negative ties round away from zero
00:00 +13 -4: /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: half-up rounding to paise whole rupees rounding
00:00 +14 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: daysInMonth handles leap years
00:00 +15 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 1 month lands on the last day of February
00:00 +16 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 2 months returns to the 31st of March
00:00 +17 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) 31 Jan + 13 months crosses the year boundary
00:00 +18 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) a normal day is unaffected by clamping
00:00 +19 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: addMonthsClamped (month-end anchor rule) time components are ignored (date-only)
00:00 +20 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) whole years
00:00 +21 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) half a month is exactly 1/2, not 0.5-ish
00:00 +22 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 28 Feb is exactly 1 month
00:00 +23 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 29 Feb in a leap year is 1 month
00:00 +24 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) month-end anchors: 31 Jan -> 31 Mar is exactly 2 months
00:00 +25 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leftover days are counted from the clamped anchor
00:00 +26 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) leap year adds an extra day between 28 Feb and 1 Mar
00:00 +27 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) years + months + days decompose correctly
00:00 +28 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) same start and end date is a zero period
00:00 +29 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: periodBetween (anchor-day algorithm) rejects an end date before the start date
00:00 +30 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip formats as YYYY-MM-DD with zero padding
00:00 +31 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip parses back to the same date-only value
00:00 +32 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip strips local time when parsing to date-only
00:00 +33 -4: /home/runner/work/Byaj/Byaj/test/domain/date_utils_test.dart: date key round-trip rejects impossible and malformed dates
00:00 +34 -4: Some tests failed.

Failing tests:
  /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart: loading /home/runner/work/Byaj/Byaj/test/domain/interest_test.dart
  /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart: loading /home/runner/work/Byaj/Byaj/test/domain/loan_calculator_test.dart
  /home/runner/work/Byaj/Byaj/test/domain/rational_test.dart: Rational arithmetic is exact compound growth (1.24)^2 is exactly 1.5376
  /home/runner/work/Byaj/Byaj/test/widget_test.dart: loading /home/runner/work/Byaj/Byaj/test/widget_test.dart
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

WARNING: Your app uses the following plugins that apply Kotlin Gradle Plugin (KGP): share_plus
Future versions of Flutter will fail to build if your app uses plugins that apply KGP.

Please check the changelogs of these plugins and upgrade to a version that supports Built-in Kotlin.
If no such version exists, report the issue to the plugin. If necessary, here is a guide on filing
an issue against a plugin: https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin/for-app-developers#report-incompatible-kotlin-gradle-plugin-usage-to-plugin-authors

If you are a plugin author, please migrate your plugin to Built-in Kotlin using this guide: https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin/for-plugin-authors
lib/main.dart:23:25: Error: The getter 'appLocaleProvider' isn't defined for the type 'ByajBookApp'.
 - 'ByajBookApp' is from 'package:byaj_book/main.dart' ('lib/main.dart').
Try correcting the name to the name of an existing getter, or defining a getter or field named 'appLocaleProvider'.
      locale: ref.watch(appLocaleProvider),
                        ^^^^^^^^^^^^^^^^^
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

BUILD FAILED in 3m 18s
Running Gradle task 'assembleRelease'...                          198.7s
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
manifest: build/app/intermediates/merged_manifests/release/processReleaseManifest/AndroidManifest.xml
--- permissions declared ---
android:name="android.permission.USE_BIOMETRIC"
android:name="android.permission.USE_FINGERPRINT"
PASS: no INTERNET permission in merged release manifest

===================================================================
### Summary
===================================================================
FAILED=1
```
