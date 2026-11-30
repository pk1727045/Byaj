package dev.byajbook.byaj_book

import io.flutter.embedding.android.FlutterFragmentActivity

/// Byaj Book entry point.
///
/// Extends [FlutterFragmentActivity] rather than the default `FlutterActivity`
/// because `local_auth` renders its biometric prompt through a FragmentActivity;
/// with the plain activity the plugin fails at runtime.
class MainActivity : FlutterFragmentActivity()
