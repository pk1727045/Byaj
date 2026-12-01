import 'package:byaj_book/services/file_share.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final date = DateTime(2026, 12, 1);
  test('preserves Latin and Devanagari names in dated file names', () {
    expect(statementFileName('Rahul', date), 'byaj_Rahul_01-12-2026.pdf');
    expect(statementFileName('नवीन कुमार (मेघीपुर)', date),
        'byaj_नवीन_कुमार_मेघीपुर_01-12-2026.pdf');
    expect(statementFileName(' /:*? ', date), 'byaj_statement_01-12-2026.pdf');
    expect(statementFileName(' _A---B_ ', date), 'byaj_A_B_01-12-2026.pdf');
  });
}
