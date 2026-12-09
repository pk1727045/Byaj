import 'dart:convert';

import 'package:byaj_book/data/export/pdf_export.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/loan_calculator.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:pdf/pdf.dart';

import '../domain/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled regular and bold font chains cover Latin, rupee and Hindi', () async {
    for (final weight in ['Regular', 'Bold']) {
      final latin = TtfParser(await rootBundle.load('assets/fonts/NotoSans-$weight.ttf'));
      final hindi = TtfParser(await rootBundle.load('assets/fonts/NotoSansDevanagari-$weight.ttf'));
      for (final cp in 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789 ₹.,-/'.runes) {
        expect(latin.charToGlyphIndexMap[cp] ?? 0, greaterThan(0), reason: 'Latin U+${cp.toRadixString(16)} $weight');
      }
      for (final cp in 'नवीन कुमार मेघीपुर'.runes.where((cp) => cp != 32)) {
        expect(hindi.charToGlyphIndexMap[cp] ?? 0, greaterThan(0), reason: 'Hindi U+${cp.toRadixString(16)} $weight');
      }
    }
  });

  test('generates a PDF for a Devanagari person with a loan and payment', () async {
    await initializeDateFormatting();
    final loan = buildLoan(startDate: d(2024, 7, 9));
    final payment = buildPayment(id: 1, date: d(2024, 8, 9), amountPaise: rs(1000));
    final snapshot = const LoanCalculator().compute(loan: loan, payments: [payment], asOfDate: d(2024, 9, 9));
    final statementLoan = StatementLoan(direction: LoanDirection.lend,
      originalPrincipalPaise: loan.originalPrincipalPaise, rateScaled: loan.interest.rateScaled,
      rateMode: loan.interest.rateMode, startDate: loan.startDate, isSettled: false);
    final rows = statementLoanDateRows(loan: statementLoan, snapshot: snapshot, locale: 'en');
    expect(rows, contains(equals(['Start', '09/07/2024'])));
    expect(rows, contains(equals(['Interest due from', '09/08/2024'])));
    expect(rows, contains(equals(['Duration', '1 mth'])));
    final hindi = statementLoanDateRows(loan: statementLoan, snapshot: snapshot, locale: 'hi');
    expect(hindi, contains(equals(['ब्याज देय की शुरुआत', '09/08/2024'])));
    final original = const LoanCalculator().compute(loan: loan, payments: [], asOfDate: d(2024, 9, 9));
    expect(statementLoanDateRows(loan: statementLoan, snapshot: original, locale: 'en')
        .any((row) => row.first == 'Interest due from'), isFalse);
    final bytes = await PdfExporter.personStatement(
      person: const StatementPerson(name: 'नवीन कुमार (मेघीपुर)', phone: '9876543210'),
      entries: [(loan: StatementLoan(direction: LoanDirection.lend,
          originalPrincipalPaise: loan.originalPrincipalPaise,
          rateScaled: loan.interest.rateScaled, rateMode: loan.interest.rateMode,
          startDate: loan.startDate, isSettled: false), snapshot: snapshot)],
      locale: 'hi', appTitle: 'Byaj Book',
    );
    expect(bytes.length, greaterThan(1000));
    expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
  });
}
