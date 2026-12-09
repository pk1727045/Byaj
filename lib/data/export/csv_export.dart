/// CSV export of the append-only history.
///
/// Amounts are written as plain decimal rupee strings (`120000.00`), never with
/// locale grouping, so the file stays machine-readable and stable regardless of
/// the phone's language. A UTF-8 BOM is prefixed so Excel opens Devanagari names
/// correctly instead of guessing a legacy codepage.
library;

import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/domain/paise.dart';

const String csvByteOrderMark = '\uFEFF';

String _escape(Object? value) {
  final text = value?.toString() ?? '';
  if (text.contains(',') ||
      text.contains('"') ||
      text.contains('\n') ||
      text.contains('\r')) {
    return '"${text.replaceAll('"', '""')}"';
  }
  return text;
}

String _row(List<Object?> cells) => cells.map(_escape).join(',');

/// Full history export, in the order given (the History screen passes newest
/// first).
String historyCsv(List<TransactionLogRow> logs) {
  final buffer = StringBuffer(csvByteOrderMark);
  buffer.writeln(
    _row([
      'Event date',
      'Created (UTC ms)',
      'Person',
      'Person ID',
      'Loan ID',
      'Event',
      'Amount (rupees)',
      'Principal before (rupees)',
      'Pending interest before (rupees)',
      'Principal after (rupees)',
      'Pending interest after (rupees)',
      'Note',
    ]),
  );
  for (final log in logs.where((row) => row.direction == 'LEND')) {
    buffer.writeln(
      _row([
        log.eventDate,
        log.timestampMs,
        log.personNameSnapshot,
        log.personId,
        log.loanId,
        log.type,
        paiseToPlainString(log.amountPaise),
        paiseToPlainString(log.beforePrincipalPaise),
        paiseToPlainString(log.beforePendingInterestPaise),
        paiseToPlainString(log.afterPrincipalPaise),
        paiseToPlainString(log.afterPendingInterestPaise),
        log.note,
      ]),
    );
  }
  return buffer.toString();
}

/// Export of every live payment across all loans.
String paymentsCsv(List<PaymentRow> payments) {
  final buffer = StringBuffer(csvByteOrderMark);
  buffer.writeln(
    _row([
      'Payment ID',
      'Person ID',
      'Loan ID',
      'Date',
      'Amount (rupees)',
      'Allocation',
      'Note',
    ]),
  );
  for (final payment in payments) {
    buffer.writeln(
      _row([
        payment.id,
        payment.personId,
        payment.loanId,
        payment.date,
        paiseToPlainString(payment.amountPaise),
        payment.allocationRule,
        payment.note,
      ]),
    );
  }
  return buffer.toString();
}
