/// Offline PDF statements with bundled Latin and Devanagari typefaces.
library;

import 'dart:typed_data';

import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/ui/format.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

const String _latinRegularAsset = 'assets/fonts/NotoSans-Regular.ttf';
const String _latinBoldAsset = 'assets/fonts/NotoSans-Bold.ttf';

const String _notoRegularAsset = 'assets/fonts/NotoSansDevanagari-Regular.ttf';
const String _notoBoldAsset = 'assets/fonts/NotoSansDevanagari-Bold.ttf';

/// One row of a person or loan statement.
class StatementPerson {
  const StatementPerson({required this.name, this.phone, this.notes});

  final String name;
  final String? phone;
  final String? notes;
}

class StatementLoan {
  const StatementLoan({
    required this.direction,
    required this.originalPrincipalPaise,
    required this.rateScaled,
    required this.rateMode,
    required this.startDate,
    required this.isSettled,
    this.settledDate,
    this.notes,
  });

  final LoanDirection direction;
  final int originalPrincipalPaise;
  final int rateScaled;
  final RateMode rateMode;
  final DateTime startDate;
  final bool isSettled;
  final DateTime? settledDate;
  final String? notes;
}

/// A human-readable, dated history event for a person statement.
class StatementEvent {
  const StatementEvent({required this.date, required this.type,
    required this.label, required this.amountPaise, this.note});
  final DateTime date;
  final LogType type;
  final String label;
  final int amountPaise;
  final String? note;
}

/// The date rows used in a person statement, shared with regression tests.
List<List<String>> statementLoanDateRows({
  required StatementLoan loan,
  required LoanSnapshot snapshot,
  required String locale,
}) {
  final hindi = locale.startsWith('hi');
  String date(DateTime value) => DateFormat('dd/MM/yyyy', 'en').format(value);
  return [
    [hindi ? 'आरंभ' : 'Start', date(loan.startDate)],
    if (snapshot.interestDueFromDate != loan.startDate)
      [hindi ? 'ब्याज देय की शुरुआत' : 'Interest due from', date(snapshot.interestDueFromDate)],
    [hindi ? 'अवधि' : 'Duration', formatElapsed(snapshot.interestDueElapsed)],
  ];
}

class PdfExporter {
  const PdfExporter._();

  static Future<pw.Font> _notoRegular() async =>
      pw.Font.ttf(await rootBundle.load(_notoRegularAsset));

  static Future<pw.Font> _notoBold() async =>
      pw.Font.ttf(await rootBundle.load(_notoBoldAsset));

  /// Formats paise as `5,00,000.00` (no symbol) for tight table columns.
  ///
  /// Delegates to the app-wide formatter rather than grouping here, so a PDF
  /// statement and the screen it was printed from cannot drift apart.
  static String _amount(int paise, String locale) =>
      formatMoneyBare(paise, locale: locale);

  static String _date(DateTime date, String locale) =>
      DateFormat('dd/MM/yyyy', 'en').format(date);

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

    final latinRegular = pw.Font.ttf(await rootBundle.load(_latinRegularAsset));
    final latinBold = pw.Font.ttf(await rootBundle.load(_latinBoldAsset));
    final document = pw.Document(
      theme: pw.ThemeData.withFont(
        base: latinRegular,
        bold: latinBold,
        fontFallback: [regular, bold, latinRegular, latinBold],
      ),
    );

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
                locale.startsWith('hi') ? 'मूलधन' : 'Original principal',
                _amount(loan.originalPrincipalPaise, locale),
              ],
              [
                locale.startsWith('hi') ? 'दर' : 'Rate',
                rateLabel,
              ],
              [
                locale.startsWith('hi') ? 'आरंभ' : 'Start date',
                _date(loan.startDate, locale),
              ],
              if (snapshot.interestDueFromDate != loan.startDate)
                [
                  locale.startsWith('hi') ? 'ब्याज देय की शुरुआत' : 'Interest due from',
                  _date(snapshot.interestDueFromDate, locale),
                ],
              [locale.startsWith('hi') ? 'अवधि' : 'Duration', formatElapsed(snapshot.interestDueElapsed)],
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
          pw.SizedBox(height: 14),
          pw.Text(locale.startsWith('hi') ? 'अब तक का कुल' : 'Total till now',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          _totalsBox(locale: locale, rows: [
            [locale.startsWith('hi') ? 'तारीख' : 'Date', _date(DateTime.now(), locale)],
            [locale.startsWith('hi') ? 'चालू ऋण' : 'Active loans', loan.isSettled ? '0' : '1'],
            [locale.startsWith('hi') ? 'निपटाए गए ऋण' : 'Settled loans', loan.isSettled ? '1' : '0'],
            [locale.startsWith('hi') ? 'दिया गया मूलधन' : 'Original principal given', '₹ ${_amount(loan.originalPrincipalPaise, locale)}'],
            [locale.startsWith('hi') ? 'प्राप्त भुगतान' : 'Payments received', '₹ ${_amount(snapshot.totalPaidPaise, locale)}'],
            [locale.startsWith('hi') ? 'शेष चालू मूलधन' : 'Active principal remaining', '₹ ${_amount(loan.isSettled ? 0 : snapshot.principalPaise, locale)}'],
            [locale.startsWith('hi') ? 'अब तक का ब्याज' : 'Interest till now', '₹ ${_amount(loan.isSettled ? 0 : snapshot.totalInterestOwedPaise, locale)}'],
            [locale.startsWith('hi') ? 'कुल देय' : 'Total payable', '₹ ${_amount(loan.isSettled ? 0 : snapshot.totalPayablePaise, locale)}'],
          ]),
        ],
      ),
    );

    return document.save();
  }

  /// Statement covering every loan of one person.
  static Future<Uint8List> personStatement({
    required StatementPerson person,
    required List<({StatementLoan loan, LoanSnapshot snapshot})> entries,
    List<StatementEvent> events = const [],
    required String locale,
    required String appTitle,
  }) async {
    final regular = await _notoRegular();
    final bold = await _notoBold();

    final latinRegular = pw.Font.ttf(await rootBundle.load(_latinRegularAsset));
    final latinBold = pw.Font.ttf(await rootBundle.load(_latinBoldAsset));
    final document = pw.Document(
      theme: pw.ThemeData.withFont(
          base: latinRegular,
          bold: latinBold,
          fontFallback: [regular, bold, latinRegular, latinBold],
        ),
    );

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(28, 28, 28, 32),
        build: (context) => [
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(12),
            decoration: const pw.BoxDecoration(color: PdfColor.fromInt(0xFF0B6E4F)),
            child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Text(appTitle, style: pw.TextStyle(fontSize: 20,
                  color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
              pw.Text(locale.startsWith('hi') ? 'खाता विवरण' : 'Person statement',
                  style: const pw.TextStyle(color: PdfColors.white, fontSize: 10)),
            ]),
          ),
          pw.SizedBox(height: 8),
          pw.Text(person.name,
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          if (person.phone != null)
            pw.Text(person.phone!,
                style:
                    const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
          pw.Divider(thickness: 1.2),
          pw.SizedBox(height: 8),
          pw.Text(
            '${locale.startsWith('hi') ? 'दिनांक' : 'Statement date'}: ${_date(DateTime.now(), locale)}',
            style: const pw.TextStyle(fontSize: 10),
          ),
          if (person.notes != null && person.notes!.isNotEmpty)
            pw.Text(person.notes!, style: const pw.TextStyle(fontSize: 10)),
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
                    '#${entry.snapshot.loanId} - ${entry.loan.isSettled ? 'SETTLED' : 'ACTIVE'} - '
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
            _kvTable(rows: [
              ['Original principal', '₹ ${_amount(entry.loan.originalPrincipalPaise, locale)}'],
              if (entry.loan.settledDate != null)
                ['Settled on', _date(entry.loan.settledDate!, locale)],
              ...statementLoanDateRows(loan: entry.loan, snapshot: entry.snapshot, locale: locale),
              if (entry.loan.notes != null && entry.loan.notes!.isNotEmpty)
                ['Notes', entry.loan.notes!],
            ]),
            pw.SizedBox(height: 6),
            _ledgerTable(snapshot: entry.snapshot, locale: locale),
            pw.SizedBox(height: 16),
          ],
          if (events.isNotEmpty) ...[
            pw.Text(locale.startsWith('hi') ? 'लेनदेन इतिहास' : 'Transaction history',
                style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 6),
            for (final event in events)
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: const pw.BoxDecoration(color: PdfColors.grey100),
                child: pw.Row(children: [
                  pw.SizedBox(width: 80, child: pw.Text(_date(event.date, locale),
                      style: const pw.TextStyle(fontSize: 9))),
                  pw.Expanded(child: pw.Text(
                      event.note == null || event.note!.isEmpty ? event.label : '${event.label} — ${event.note}',
                      style: pw.TextStyle(fontSize: 9, color: _eventColor(event.type)))),
                  pw.Text('₹ ${_amount(event.amountPaise, locale)}',
                      style: pw.TextStyle(fontSize: 9, color: _eventColor(event.type))),
                ]),
              ),
            pw.SizedBox(height: 12),
          ],
          pw.Text(locale.startsWith('hi') ? 'अब तक का कुल' : 'Total till now',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          _totalsBox(locale: locale, rows: [
            [locale.startsWith('hi') ? 'तारीख' : 'Date', _date(DateTime.now(), locale)],
            [locale.startsWith('hi') ? 'चालू ऋण' : 'Active loans', '${entries.where((e) => !e.loan.isSettled).length}'],
            [locale.startsWith('hi') ? 'निपटाए गए ऋण' : 'Settled loans', '${entries.where((e) => e.loan.isSettled).length}'],
            [locale.startsWith('hi') ? 'दिया गया मूलधन' : 'Original principal given', '₹ ${_amount(entries.fold<int>(0, (a, e) => a + e.loan.originalPrincipalPaise), locale)}'],
            [locale.startsWith('hi') ? 'प्राप्त भुगतान' : 'Payments received', '₹ ${_amount(entries.fold<int>(0, (a, e) => a + e.snapshot.totalPaidPaise), locale)}'],
            [locale.startsWith('hi') ? 'शेष चालू मूलधन' : 'Active principal remaining', '₹ ${_amount(entries.where((e) => !e.loan.isSettled).fold<int>(0, (a, e) => a + e.snapshot.principalPaise), locale)}'],
            [locale.startsWith('hi') ? 'अब तक का ब्याज' : 'Interest till now', '₹ ${_amount(entries.where((e) => !e.loan.isSettled).fold<int>(0, (a, e) => a + e.snapshot.totalInterestOwedPaise), locale)}'],
            [locale.startsWith('hi') ? 'कुल देय' : 'Total payable', '₹ ${_amount(entries.where((e) => !e.loan.isSettled).fold<int>(0, (a, e) => a + e.snapshot.totalPayablePaise), locale)}'],
          ]),
        ],
      ),
    );

    return document.save();
  }

  static PdfColor _eventColor(LogType type) => switch (type) {
        LogType.loanCreated => PdfColors.red900,
        LogType.paymentAdded => PdfColors.green900,
        LogType.loanSettled => PdfColors.grey700,
        LogType.loanEdited || LogType.paymentEdited => PdfColors.orange900,
        LogType.loanReopened => PdfColors.blue900,
        LogType.loanDeleted || LogType.paymentDeleted => PdfColors.red800,
      };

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
                child: pw.Text(row[1], style: pw.TextStyle(fontSize: 9.5,
                    color: row[0] == 'Original principal' ? PdfColors.red900 : PdfColors.black)),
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

    final data = <List<dynamic>>[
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
              ? pw.Text(_amount(step.payment!.amountPaise, locale),
                  style: const pw.TextStyle(fontSize: 8.5, color: PdfColors.green900))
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
        0: pw.FixedColumnWidth(70),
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
