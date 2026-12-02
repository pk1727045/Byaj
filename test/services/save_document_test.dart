import 'dart:typed_data';
import 'package:byaj_book/services/file_share.dart';
import 'package:flutter/services.dart' show MethodChannel, PlatformException;
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('byaj/save_document');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));
  test('passes exact UTF-8 filename and bytes, propagates success and cancel', () async {
    final bytes = Uint8List.fromList([0, 1, 2, 255]);
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'save');
      expect(call.arguments['fileName'], 'byaj_नवीन_01-12-2026.pdf');
      expect(call.arguments['bytes'], bytes);
      expect(call.arguments['mimeType'], 'application/pdf');
      return true;
    });
    expect(await FileSharer.saveBytesToDeviceStorage(fileName: 'byaj_नवीन_01-12-2026.pdf', bytes: bytes, mimeType: 'application/pdf'), isTrue);
    messenger.setMockMethodCallHandler(channel, (_) async => false);
    expect(await FileSharer.saveBytesToDeviceStorage(fileName: 'x.json', bytes: bytes, mimeType: 'application/json'), isFalse);
  });
  test('write errors propagate to the UI', () async {
    messenger.setMockMethodCallHandler(channel, (_) async => throw PlatformException(code: 'save_failed'));
    await expectLater(FileSharer.saveBytesToDeviceStorage(fileName: 'x.json', bytes: Uint8List.fromList([1]), mimeType: 'application/json'), throwsA(isA<PlatformException>()));
  });
}
