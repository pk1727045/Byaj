import 'dart:convert' show utf8;
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show MethodChannel, PlatformException, MissingPluginException;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// A safe, Unicode-preserving file name shared by all statement exports.
String statementFileName(String name, DateTime createdAt) {
  final cleaned = name
      .replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}\s_-]', unicode: true), '')
      .replaceAll(RegExp(r'[\s_-]+', unicode: true), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');
  final day = createdAt.day.toString().padLeft(2, '0');
  final month = createdAt.month.toString().padLeft(2, '0');
  final year = createdAt.year.toString().padLeft(4, '0');
  return 'byaj_${cleaned.isEmpty ? 'statement' : cleaned}_$day-$month-$year.pdf';
}

/// Shares generated files (PDF statement, CSV, JSON backup) through the Android
/// share sheet, which is what makes "send to WhatsApp" work without any network
/// permission in this app - WhatsApp itself does the sending.
///
/// Written against the share_plus 11+ instance API (`SharePlus.instance`); the
/// old static `Share.shareXFiles` was removed. share_plus 13.x is also what
/// makes the dependency set resolvable alongside file_picker 13.x.
class FileSharer {
  const FileSharer._();

  static Future<File> _writeTemp({
    required String fileName,
    required Uint8List bytes,
  }) async {
    final directory = await getTemporaryDirectory();
    final file = File(p.join(directory.path, fileName));
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  /// Shares binary content under [fileName].
  ///
  /// Returns `true` when the share sheet was handed the file. A dismissed sheet
  /// is not an error worth surfacing: the file was still written and the user
  /// chose not to send it.
  static Future<bool> shareBytes({
    required Uint8List bytes,
    required String fileName,
    String? subject,
    String? text,
    String mimeType = 'application/octet-stream',
  }) async {
    final file = await _writeTemp(fileName: fileName, bytes: bytes);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: mimeType, name: fileName)],
        subject: subject,
        text: text,
      ),
    );
    return true;
  }

  /// Attempts a direct WhatsApp attachment; falls back to the system share sheet.
  static Future<void> shareWhatsAppPdf({
    required Uint8List bytes,
    required String fileName,
    String? number,
    String? subject,
  }) async {
    final file = await _writeTemp(fileName: fileName, bytes: bytes);
    var launched = false;
    if (number != null && RegExp(r'^91[0-9]{10}$').hasMatch(number)) {
      try {
        launched = await const MethodChannel('byaj/whatsapp_pdf')
                .invokeMethod<bool>('share', {'path': file.path, 'number': number}) ??
            false;
      } on PlatformException {
        launched = false;
      } on MissingPluginException {
        launched = false;
      }
    }
    if (!launched) {
      await SharePlus.instance.share(ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf', name: fileName)],
        subject: subject,
      ));
    }
  }

  /// Saves exact bytes using Android's document picker. False means cancelled;
  /// platform errors propagate to the caller for localized feedback.
  static Future<bool> saveBytesToDeviceStorage({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
  }) async =>
      await const MethodChannel('byaj/save_document').invokeMethod<bool>('save', {
        'fileName': fileName,
        'bytes': bytes,
        'mimeType': mimeType,
      }) ?? false;

  /// Shares text content (CSV, JSON) as a UTF-8 file.
  static Future<bool> shareText({
    required String content,
    required String fileName,
    String? subject,
    String mimeType = 'text/plain',
  }) {
    return shareBytes(
      bytes: Uint8List.fromList(utf8.encode(content)),
      fileName: fileName,
      subject: subject,
      mimeType: mimeType,
    );
  }

  /// Saves content to the app's documents directory and returns the path, used
  /// when the user wants a local copy rather than a share target.
  static Future<String> saveToDocuments({
    required String content,
    required String fileName,
  }) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, fileName));
    await file.writeAsString(content, flush: true);
    return file.path;
  }
}
