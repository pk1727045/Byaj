/// The one place the release version is written down in Dart.
///
/// `pubspec.yaml` carries the same number for the APK (`version: 1.1.0+2`) and
/// the backup format stamps it into every export, so a file can later be read
/// back by a build that knows what produced it. Keeping it here means the
/// Settings screen and the backup header can never disagree.
library;

const String appVersion = '1.1.0';
