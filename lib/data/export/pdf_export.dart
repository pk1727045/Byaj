/// PDF statements.
///
/// The `pdf` package's built-in fonts (Helvetica, standard PDF-14) are
/// WinAnsi-encoded: they contain neither the rupee sign nor any Devanagari
/// glyph, so without an embedded fallback every name and every amount would come
/// out as blank boxes. Both bundled Noto faces are embedded and registered as
/// `fontFallback`, which lets Helvetica keep handling Latin while Devanagari and
/// `U+20B9` fall through to Noto. Noto is deliberately *not* the primary font -
/// it has no Latin letters at all.
library;

import 'dart:typed_data';

import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

const String _notoRegularAsset = 'assets/fonts/NotoSansDevanagari-Regular.ttf';
const String _notoBoldAsset = 'assets/fonts/NotoSansDevanagari-Bold.ttf';

/// One row of a person or loan statement.
class StatementPerson {
  const StatementPerson({required this.name, this.phone});

  final String name;
  final String? phone;
}

class StatementLoan {
  const StatementLoan({
    required this.direction,
    required this.originalPrincipalPaise,
    required this.rateScaled,
    required this.rateMode,
    required this.interestType,
    required this.startDate,
    required this.isSettled,
    this.settledDate,
    this.notes,
  });

  final LoanDirection direction;
  final int originalPrincipalPaise;
  final int rateScaled;
  final RateMode rateMode;
  final InterestType interestType;
  final DateTime startDate;
  final bool isSettled;
  final DateTime? settledDate;
  final String? notes;
}

class PdfExporter {
  const PdfExporter._();

  static Future<pw.Font> _notoRegular() async =>
      pw.Font.ttf(await rootBundle.load(_notoRegularAsset));

  static Future<pw.Font> _notoBold() async =>
      pw.Font.ttf(await rootBundle.load(_notoBoldAsset));

  /// Formats paise as `5,00,000.00` (no symbol) for tight table columns.
  static String _amount(int paise, String locale) {
    final negative = paise < 0;
    final magnitude = paise.abs();
    final rupees = magnitude ~/ paisePerRupee;
    final fraction = (magnitude % paisePerRupee)
        .toString()
        .padLeft(2, '0');
    final grouped = NumberFormat.decimalPattern(locale).format(rupees);
    return '${negative ? '-' : ''}$grouped.$fraction';
  }

  static String _date(DateTime date, String locale) =>
      DateFormat('dd/MM/yyyy', locale).format(date);

  /// `2%` / `1.25%` from the 4-decimal scaled rate, using integer arithmetic.
  static String _rate(int rateScaled) {
    final whole = rateScaled ~/ 10000;
    final fraction = rateScaled % 10000;
    if (fraction == 0) {
      return '$whole%';
    }
    final digits = fraction.toString().padLeft(4, '0').replaceAll(RegExp(r'0+$'), '');
    return '$whole.$digits%';
  }

  /// Full statement for a single loan, including the step-by-step audit ledger.
  static Future<Uint8List> loanStatement({
    required StatementPerson person,
    required StatementLoan loan,
    required LoanSnapshot snapshot,
    required String locale,
    required String appTitle,
  }) async {
    final regular = await _notoRegular();
    final bold = await _notoBold();

    final document = pw.Document(
      theme: pw.ThemeData.withFont(
        base: regular,
        bold: bold,
        fontFallback: [regular, bold],
      ),
    );

    final directionLabel = loan.direction == LoanDirection.lend
        ? (locale.startsWith('hi') ? 'दिया गया' : 'LENT')
        : (locale.startsWith('hi') ? 'लिया गया' : 'BORROWED');
    final rateLabel = loan.rateMode == RateMode.annualPercent
        ? '${_rate(loan.rateScaled)} per year'
        : '${_rate(loan.rateScaled)} per month';

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(28, 28, 28, 32),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          child: pw.Text(
            '$appTitle - ${context.pageNumber}/${context.pagesCount}',
            style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(appTitle,
                      style: pw.TextStyle(
                          fontSize: 20, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    locale.startsWith('hi') ? 'ऋण विवरण' : 'Loan statement',
                    style: const pw.TextStyle(
                        fontSize: 11, color: PdfColors.grey700),
                  ),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  pw.Text(
                    locale.startsWith('hi')
                        ? 'दिनांक: ${_date(DateTime.now(), locale)}'
                        : 'Generated: ${_date(DateTime.now(), locale)}',
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                  pw.Text(
                    loan.isSettled
                        ? (locale.startsWith('hi') ? 'निपटाया गया' : 'SETTLED')
                        : (locale.startsWith('hi') ? 'चालू' : 'ACTIVE'),
                    style: const pw.TextStyle(fontSize: 9),
                  ),
                ],
              ),
            ],
          ),
          pw.Divider(thickness: 1.2),
          pw.SizedBox(height: 8),
          _kvTable(
            rows: [
              [
                locale.startsWith('hi') ? 'नाम' : 'Name',
                person.name,
              ],
              if (person.phone != null)
                [
                  locale.startsWith('hi') ? 'फ़ोन' : 'Phone',
                  person.phone!,
                ],
              [
                locale.startsWith('hi') ? 'दिशा' : 'Direction',
                directionLabel,
              ],
              [
                locale.startsWith('hi') ? 'मूलधन' : 'Original principal',
                _amount(loan.originalPrincipalPaise, locale),
              ],
              [
                locale.startsWith('hi') ? 'दर' : 'Rate',
                '$rateLabel - ${loan.interestType == InterestType.simple ? 'simple' : 'compound'}',
              ],
              [
                locale.startsWith('hi') ? 'आरंभ' : 'Start date',
                _date(loan.startDate, locale),
              ],
              if (loan.isSettled && loan.settledDate != null)
                [
                  locale.startsWith('hi') ? 'निपटान' : 'Settled on',
                  _date(loan.settledDate!, locale),
                ],
              if (loan.notes != null && loan.notes!.isNotEmpty)
                [
                  locale.startsWith('hi') ? 'टिप्पणी' : 'Notes',
                  loan.notes!,
                ],
            ],
          ),
          pw.SizedBox(height: 14),
          _totalsBox(
            locale: locale,
            rows: [
              [
                locale.startsWith('hi') ? 'वर्तमान मूलधन' : 'Current principal',
                _amount(snapshot.principalPaise, locale),
              ],
              [
                locale.startsWith('hi') ? 'बकाया ब्याज' : 'Pending interest',
                _amount(snapshot.pendingInterestPaise, locale),
              ],
              [
                locale.startsWith('hi') ? 'जोड़ा गया ब्याज' : 'Accrued interest',
                _amount(snapshot.currentPeriodInterestPaise, locale),
              ],
              [
                locale.startsWith('hi') ? 'कुल देय' : 'Total payable',
                _amount(snapshot.totalPayablePaise, locale),
              ],
            ],
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            locale.startsWith('hi') ? 'लेखा विवरण' : 'Audit ledger',
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          _ledgerTable(snapshot: snapshot, locale: locale),
          if (snapshot.hasOverpayment) ...[
            pw.SizedBox(height: 12),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                border: pw.Border.all(color: PdfColors.grey400),
              ),
              child: pw.Text(
                'Overpayment recorded: '
                '${_amount(snapshot.totalOverpaymentPaise, locale)}',
                style: const pw.TextStyle(fontSize: 9),
              ),
            ),
          ],
        ],
      ),
    );

    return document.save();
  }

  /// Statement covering every loan of one person.
  static Future<Uint8List> personStatement({
    required StatementPerson person,
    required List<({StatementLoan loan, LoanSnapshot snapshot})> entries,
    required int netPaise,
    required String locale,
    required String appTitle,
  }) async {
    final regular = await _notoRegular();
    final bold = await _notoBold();

    final document = pw.Document(
      theme: pw.ThemeData.withFont(
          base: regular,
          bold: bold,
          fontFallback: [regular, bold],
        ),
    );

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(28, 28, 28, 32),
        build: (context) => [
          pw.Text(appTitle,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 4),
          pw.Text(person.name,
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          if (person.phone != null)
            pw.Text(person.phone!,
                style:
                    const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
          pw.Divider(thickness: 1.2),
          pw.SizedBox(height: 8),
          _totalsBox(
            locale: locale,
            rows: [
              [
                locale.startsWith('hi') ? 'शुद्ध स्थिति' : 'Net position',
                '${netPaise < 0 ? '-' : ''}${_amount(netPaise.abs(), locale)}',
              ],
            ],
          ),
          pw.SizedBox(height: 14),
          for (final entry in entries) ...[
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                border: pw.Border.all(color: PdfColors.grey300),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    '${entry.loan.direction == LoanDirection.lend ? 'LEND' : 'BORROW'} - '
                    '${_date(entry.loan.startDate, locale)} - '
                    '${_rate(entry.loan.rateScaled)} '
                    '${entry.loan.rateMode == RateMode.annualPercent ? 'p.a.' : 'p.m.'}',
                    style: const pw.TextStyle(
                        fontSize: 10, fontWeight: pw.FontWeight.bold),
                  ),
                  pw.Text(
                    _amount(entry.snapshot.totalPayablePaise, locale),
                    style: const pw.TextStyle(fontSize: 10),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 6),
            _ledgerTable(snapshot: entry.snapshot, locale: locale),
            pw.SizedBox(height: 16),
          ],
        ],
      ),
    );

    return document.save();
  }

  // ------------------------------------------------------------- fragments

  static pw.Widget _kvTable({required List<List<String>> rows}) {
    return pw.Table(
      columnWidths: const {
        0: pw.FlexColumnWidth(1.2),
        1: pw.FlexColumnWidth(2.4),
      },
      children: [
        for (final row in rows)
          pw.TableRow(
            children: [
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 2),
                child: pw.Text(row[0],
                    style: const pw.TextStyle(
                        fontSize: 9.5, color: PdfColors.grey700)),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 2),
                child: pw.Text(row[1], style: const pw.TextStyle(fontSize: 9.5)),
              ),
            ],
          ),
      ],
    );
  }

  static pw.Widget _totalsBox({
    required String locale,
    required List<List<String>> rows,
  }) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Table(
        columnWidths: const {
          0: pw.FlexColumnWidth(2),
          1: pw.FlexColumnWidth(1),
        },
        children: [
          for (final row in rows)
            pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 2),
                  child: pw.Text(row[0],
                      style: const pw.TextStyle(fontSize: 10)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 2),
                  child: pw.Text(row[1],
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(
                          fontSize: 10, fontWeight: pw.FontWeight.bold)),
                ),
              ],
            ),
        ],
      ),
    );
  }

  static pw.Widget _ledgerTable({
    required LoanSnapshot snapshot,
    required String locale,
  }) {
    final headers = [
      locale.startsWith('hi') ? 'तारीख़' : 'Date',
      locale.startsWith('hi') ? 'विवरण' : 'Description',
      locale.startsWith('hi') ? 'ब्याज' : 'Interest',
      locale.startsWith('hi') ? 'भुगतान' : 'Payment',
      locale.startsWith('hi') ? 'मूलधन' : 'Principal',
      locale.startsWith('hi') ? 'बकाया' : 'Pending',
    ];

    final data = <List<String>>[
      for (final step in snapshot.steps)
        [
          _date(step.from, locale),
          switch (step.kind) {
            LedgerStepKind.accrual =>
              'Interest for ${step.period?.years ?? 0}y '
                  '${step.period?.months ?? 0}m ${step.period?.days ?? 0}d',
            LedgerStepKind.currentPeriod =>
              'Interest to ${_date(step.to, locale)}',
            LedgerStepKind.payment =>
              'Payment (${step.payment!.allocationRule.wireName})',
          },
          step.kind == LedgerStepKind.payment ? '' : _amount(step.interestPaise, locale),
          step.kind == LedgerStepKind.payment
              ? _amount(step.payment!.amountPaise, locale)
              : '',
          _amount(step.principalAfterPaise, locale),
          _amount(step.pendingInterestAfterPaise, locale),
        ],
    ];

    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: data,
      headerStyle: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
      cellStyle: const pw.TextStyle(fontSize: 8.5),
      cellPadding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 3),
      columnWidths: const {
        0: pw.FixedColumnWidth(52),
        1: pw.FlexColumnWidth(2.2),
        2: pw.FlexColumnWidth(1),
        3: pw.FlexColumnWidth(1),
        4: pw.FlexColumnWidth(1),
        5: pw.FlexColumnWidth(1),
      },
      oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey100),
    );
  }
}
