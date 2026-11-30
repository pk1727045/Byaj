import 'package:url_launcher/url_launcher.dart';

/// Call and WhatsApp handoff.
///
/// The normalization rules are pure functions so they can be unit tested without
/// a device: an Indian 10-digit mobile becomes `91XXXXXXXXXX` for `wa.me`, which
/// requires the country code and rejects anything shorter.
class ContactHandoff {
  const ContactHandoff._();

  /// Digits only, or `null` when nothing usable is left.
  static String? digitsOnly(String? phone) {
    if (phone == null) {
      return null;
    }
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.isEmpty ? null : digits;
  }

  /// E.164-style number for `wa.me`, without the leading `+`.
  ///
  /// Accepts `9876543210`, `09876543210`, `+91 98765 43210` and `919876543210`.
  static String? whatsappNumber(String? phone) {
    final digits = digitsOnly(phone);
    if (digits == null) {
      return null;
    }
    if (digits.length == 10) {
      return '91$digits';
    }
    if (digits.length == 11 && digits.startsWith('0')) {
      return '91${digits.substring(1)}';
    }
    if (digits.length >= 11 && digits.length <= 15) {
      return digits;
    }
    return null;
  }

  /// `tel:` URI for the dialer, or `null` when there is no number.
  static Uri? telUri(String? phone) {
    final digits = digitsOnly(phone);
    if (digits == null) {
      return null;
    }
    return Uri(scheme: 'tel', path: digits);
  }

  /// `https://wa.me/...` URI, or `null` when the number is unusable.
  static Uri? whatsappUri(String? phone, {String? message}) {
    final number = whatsappNumber(phone);
    if (number == null) {
      return null;
    }
    final uri = Uri.parse('https://wa.me/$number');
    if (message == null || message.trim().isEmpty) {
      return uri;
    }
    return uri.replace(queryParameters: {'text': message});
  }

  /// Opens the dialer. Returns false when nothing could handle the intent.
  static Future<bool> call(String? phone) async {
    final uri = telUri(phone);
    if (uri == null) {
      return false;
    }
    if (!await canLaunchUrl(uri)) {
      return false;
    }
    return launchUrl(uri);
  }

  /// Opens WhatsApp (or the browser, which redirects into it).
  static Future<bool> openWhatsApp(String? phone, {String? message}) async {
    final uri = whatsappUri(phone, message: message);
    if (uri == null) {
      return false;
    }
    if (!await canLaunchUrl(uri)) {
      return false;
    }
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
