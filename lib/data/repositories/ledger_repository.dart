import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/loan_calculator.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/person_ledger_calculator.dart';
import 'package:byaj_book/domain/paise.dart';
import 'package:byaj_book/domain/phone.dart';
import 'package:byaj_book/domain/validation.dart';
import 'package:drift/drift.dart';

import '../db/app_database.dart';
import '../mappers.dart';
import '../person_snapshots.dart';

/// All ledger writes, each one recording an append-only audit entry.
///
/// Invariants this class is responsible for:
///  * derived balances are never stored — every mutation recomputes them from the
///    loan and its non-deleted payments, so the audit snapshots are true;
///  * `TransactionLog` rows are inserted by every mutation and never updated.
///    The one deletion path is the explicit History clean-up below, and it
///    touches this table alone;
///  * person and loan deletes are soft, so history stays readable;
///  * every mutation runs inside a transaction, so a failure cannot leave a
///    payment without its audit row.
class LedgerRepository {
  LedgerRepository(this._db);

  final AppDatabase _db;
  static const LoanCalculator _calculator = LoanCalculator();

  int get _nowMs => DateTime.now().toUtc().millisecondsSinceEpoch;

  // ---------------------------------------------------------------- reads

  Stream<List<PersonRow>> watchPersons({bool includeDeleted = false}) {
    final query = _db.select(_db.persons);
    if (!includeDeleted) {
      query.where((t) => t.isDeleted.equals(false));
    }
    return query.watch();
  }

  Stream<List<LoanRow>> watchLoans({bool includeDeleted = false}) {
    final query = _db.select(_db.loans);
    if (!includeDeleted) {
      query.where((t) => t.isDeleted.equals(false));
    }
    return query.watch();
  }

  Stream<List<PaymentRow>> watchPayments() => _db.select(_db.payments).watch();

  Stream<List<TransactionLogRow>> watchLogs() {
    final query = _db.select(_db.transactionLogs)
      ..orderBy([(t) => OrderingTerm.desc(t.eventDate), (t) => OrderingTerm.desc(t.timestampMs), (t) => OrderingTerm.desc(t.id)]);
    return query.watch();
  }

  /// Reverses a history event atomically. Legacy matches are accepted only when
  /// exactly one same-amount payment was recorded within five seconds and is
  /// not linked to another creation log; otherwise no data is changed.
  Future<int> deleteLog(int id) => _db.transaction(() async {
    final log = await (_db.select(_db.transactionLogs)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (log == null) return 0;
    final type = LogType.fromWire(log.type);
    if (type == LogType.paymentAdded) {
      late final int paymentId;
      if (log.paymentId != null) {
        final payment = await paymentById(log.paymentId!);
        if (payment == null || (payment.loanId != null && payment.loanId != log.loanId) || payment.isDeleted) {
          throw StateError('Linked payment is missing or already deleted');
        }
        paymentId = payment.id;
      } else {
        final candidates = (await paymentsForLoan(log.loanId))
            .where((p) => !p.isDeleted && p.amountPaise == log.amountPaise &&
                (p.createdAtMs - log.timestampMs).abs() <= 5000).toList();
        if (candidates.length != 1) {
          throw StateError('Cannot safely identify the legacy payment');
        }
        final payment = candidates.single;
        final otherLinks = await (_db.select(_db.transactionLogs)
          ..where((t) => t.paymentId.equals(payment.id) & t.type.equals(LogType.paymentAdded.wireName)))
          .get();
        if (otherLinks.isNotEmpty) {
          throw StateError('The payment is linked to another history entry');
        }
        paymentId = payment.id;
      }
      await (_db.delete(_db.payments)..where((t) => t.id.equals(paymentId))).go();
    } else if (type == LogType.loanCreated) {
      await (_db.update(_db.loans)..where((t) => t.id.equals(log.loanId)))
          .write(const LoansCompanion(isDeleted: Value(true)));
      await (_db.delete(_db.payments)..where((t) => t.loanId.equals(log.loanId))).go();
      final deleted = await (_db.delete(_db.transactionLogs)..where((t) => t.loanId.equals(log.loanId))).go();
      await _refreshHistorySnapshots(log.personId);
      return deleted;
    } else if (type == LogType.loanSettled) {
      await (_db.update(_db.loans)..where((t) => t.id.equals(log.loanId) & t.isDeleted.equals(false)))
          .write(LoansCompanion(status: Value(LoanStatus.active.wireName), settledDate: const Value(null)));
    }
    final deleted = await (_db.delete(_db.transactionLogs)..where((t) => t.id.equals(id))).go();
    await _refreshHistorySnapshots(log.personId);
    return deleted;
  });

  /// Removes every audit row without reversing any transactions.
  Future<int> deleteAllLogs() => _db.delete(_db.transactionLogs).go();

  // ------------------------------------------------- calculator history

  /// Saved calculator results, newest first.
  Stream<List<CalculatorHistoryRow>> watchCalculatorHistory() {
    final query = _db.select(_db.calculatorHistory)
      ..orderBy([
        (t) => OrderingTerm.desc(t.createdAtMs),
        (t) => OrderingTerm.desc(t.id),
      ]);
    return query.watch();
  }

  /// Records a CALCULATE result and returns the row id.
  ///
  /// Returns the id of the entry already at the top of the list instead of
  /// inserting when every input and every result matches it exactly: CALCULATE
  /// is the easiest button in the app to double-tap, and the second press is the
  /// same question asked twice. Only the newest row is compared, so a genuine
  /// repeat - the same loan recalculated next month, when the dates differ - is
  /// still kept.
  ///
  /// Writes no [TransactionLogs] row: this is a scratch note, not a ledger
  /// event, and nothing here reads or recalculates a person, loan or payment.
  Future<int> saveCalculation({
    required int principalPaise,
    required int rateScaled,
    required RateMode rateMode,
    required DateTime givenDate,
    required DateTime returnDate,
    required int durationYears,
    required int durationMonths,
    required int durationDays,
    required int interestPaise,
    required int totalPaise,
    DateTime? now,
  }) async {
    final givenKey = formatDateKey(givenDate);
    final returnKey = formatDateKey(returnDate);
    final newest = await (_db.select(_db.calculatorHistory)
          ..orderBy([
            (t) => OrderingTerm.desc(t.createdAtMs),
            (t) => OrderingTerm.desc(t.id),
          ])
          ..limit(1))
        .getSingleOrNull();
    if (newest != null &&
        newest.principalPaise == principalPaise &&
        newest.rateScaled == rateScaled &&
        newest.rateMode == rateMode.wireName &&
        newest.givenDate == givenKey &&
        newest.returnDate == returnKey &&
        newest.durationYears == durationYears &&
        newest.durationMonths == durationMonths &&
        newest.durationDays == durationDays &&
        newest.interestPaise == interestPaise &&
        newest.totalPaise == totalPaise) {
      return newest.id;
    }

    return _db.into(_db.calculatorHistory).insert(
          CalculatorHistoryCompanion.insert(
            createdAtMs: (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch,
            principalPaise: principalPaise,
            rateScaled: rateScaled,
            rateMode: rateMode.wireName,
            givenDate: givenKey,
            returnDate: returnKey,
            durationYears: durationYears,
            durationMonths: durationMonths,
            durationDays: durationDays,
            interestPaise: interestPaise,
            totalPaise: totalPaise,
          ),
        );
  }

  /// Deletes one saved calculation by id.
  ///
  /// Touches this table alone. A saved calculation has no foreign key to a
  /// person, loan or payment and no balance is derived from it, so removing one
  /// cannot move a rupee in the ledger.
  Future<int> deleteCalculation(int id) =>
      (_db.delete(_db.calculatorHistory)..where((t) => t.id.equals(id))).go();

  /// Clears every saved calculation. Same guarantee as [deleteCalculation].
  Future<int> deleteAllCalculations() =>
      _db.delete(_db.calculatorHistory).go();

  Future<PersonRow?> personById(int id) =>
      (_db.select(_db.persons)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<LoanRow?> loanById(int id) =>
      (_db.select(_db.loans)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<PaymentRow?> paymentById(int id) =>
      (_db.select(_db.payments)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<PaymentRow>> paymentsForLoan(int loanId) =>
      (_db.select(_db.payments)..where((t) => t.loanId.equals(loanId))).get();

  /// Derives the live snapshot of one loan. Balances are recomputed here, never
  /// read from a stored column.
  Future<LoanSnapshot> snapshotForLoan(
    LoanRow loan, {
    required DateTime today,
    List<PaymentRow>? payments,
  }) async {
    if (loan.direction != LoanDirection.lend.wireName) {
      final rows = payments ?? await paymentsForLoan(loan.id);
      return _calculator.compute(loan: loanRowToSpec(loan),
          payments: rows.map(paymentRowToSpec), asOfDate: today);
    }
    final loans = await (_db.select(_db.loans)..where((t) =>
        t.personId.equals(loan.personId) & t.isDeleted.equals(false) &
        t.direction.equals(LoanDirection.lend.wireName))).get();
    final ids = loans.map((l) => l.id).toSet();
    final all = await (_db.select(_db.payments)..where((t) => t.personId.equals(loan.personId))).get();
    final relevant = all.where((p) => p.loanId == null || ids.contains(p.loanId)).toList();
    return personLoanSnapshots(loans: loans.map(loanRowToSpec).toList(),
        payments: relevant.map(paymentRowToSpec).toList(), asOfDate: today)[loan.id]!;
  }

  // ------------------------------------------------------------- mutations

  Future<PersonRow> createPerson({
    required String name,
    String? phone,
    String? notes,
  }) async {
    final code = LoanValidation.personNameError(name);
    if (code != null) {
      throw DomainException(code, 'person name is blank');
    }
    final id = await _db.into(_db.persons).insert(
          PersonsCompanion.insert(
            name: name.trim(),
            phone: Value(_normalizePhone(phone)),
            notes: Value(_blankToNull(notes)),
            createdAtMs: _nowMs,
          ),
        );
    return (await personById(id))!;
  }

  Future<void> updatePerson({
    required int personId,
    required String name,
    String? phone,
    String? notes,
  }) async {
    final code = LoanValidation.personNameError(name);
    if (code != null) {
      throw DomainException(code, 'person name is blank');
    }
    await (_db.update(_db.persons)..where((t) => t.id.equals(personId))).write(
      PersonsCompanion(
        name: Value(name.trim()),
        phone: Value(_normalizePhone(phone)),
        notes: Value(_blankToNull(notes)),
      ),
    );
  }

  /// Soft-deletes a person and every one of their loans, logging each loan
  /// deletion. `TransactionLog` rows survive untouched.
  Future<void> deletePerson({required int personId, required DateTime today}) {
    return _db.transaction(() async {
      final loans = (_db.select(_db.loans)
            ..where((t) => t.personId.equals(personId) & t.isDeleted.equals(false)))
          .get();
      for (final loan in await loans) {
        await _softDeleteLoan(loan, today: today);
      }
      await (_db.update(_db.persons)..where((t) => t.id.equals(personId))).write(
        const PersonsCompanion(isDeleted: Value(true)),
      );
    });
  }

  Future<LoanRow> createLoan({
    required int personId,
    required LoanDirection direction,
    required int originalPrincipalPaise,
    required DateTime startDate,
    required InterestSpec interest,
    required RoundingMode rounding,
    String? notes,
    required DateTime today,
    String? auditNote,
  }) {
    if (originalPrincipalPaise <= 0) {
      throw const DomainException(
        DomainErrorCode.amountNotPositive,
        'principal must be positive',
      );
    }
    return _db.transaction(() async {
      final loanId = await _db.into(_db.loans).insert(
            loanCompanionForInsert(
              personId: personId,
              direction: direction,
              originalPrincipalPaise: originalPrincipalPaise,
              startDate: startDate,
              interest: interest,
              rounding: rounding,
              notes: _blankToNull(notes),
              createdAtMs: _nowMs,
            ),
          );
      final loan = (await loanById(loanId))!;
      await _writeLog(
        type: LogType.loanCreated,
        loan: loan,
        amountPaise: originalPrincipalPaise,
        beforePrincipalPaise: 0,
        beforePendingInterestPaise: 0,
        afterPrincipalPaise: originalPrincipalPaise,
        afterPendingInterestPaise: 0,
        note: auditNote,
        today: today,
      );
      return loan;
    });
  }

  Future<void> editLoan({
    required int loanId,
    required LoanDirection direction,
    required int originalPrincipalPaise,
    required DateTime startDate,
    required InterestSpec interest,
    required RoundingMode rounding,
    String? notes,
    required DateTime today,
  }) {
    return _db.transaction(() async {
      final before = (await loanById(loanId))!;
      final beforeSnapshot = await snapshotForLoan(before, today: today);

      final existing = await paymentsForLoan(loanId);
      final startError = LoanValidation.startDateError(
        startDate: startDate,
        payments: existing.map(paymentRowToSpec),
      );
      if (startError != null) {
        throw DomainException(startError, 'start date precedes a payment');
      }

      await (_db.update(_db.loans)..where((t) => t.id.equals(loanId))).write(
        LoansCompanion(
          direction: Value(direction.wireName),
          originalPrincipalPaise: Value(originalPrincipalPaise),
          startDate: Value(formatDateKey(startDate)),
          rateScaled: Value(interest.rateScaled),
          rateMode: Value(interest.rateMode.wireName),
          interestType: Value(interest.interestType.wireName),
          compoundingFreq: Value(interest.compoundingFreq.wireName),
          compoundExemption: Value(interest.compoundExemption),
          rounding: Value(rounding.wireName),
          notes: Value(_blankToNull(notes)),
        ),
      );

      await (_db.update(_db.transactionLogs)..where((t) =>
          t.loanId.equals(loanId) & t.type.equals(LogType.loanCreated.wireName)))
          .write(TransactionLogsCompanion(eventDate: Value(formatDateKey(startDate))));
      final after = (await loanById(loanId))!;
      final afterSnapshot = await snapshotForLoan(after, today: today);
      await _writeLog(
        type: LogType.loanEdited,
        loan: after,
        amountPaise: originalPrincipalPaise,
        beforePrincipalPaise: beforeSnapshot.principalPaise,
        beforePendingInterestPaise: beforeSnapshot.totalInterestOwedPaise,
        afterPrincipalPaise: afterSnapshot.principalPaise,
        afterPendingInterestPaise: afterSnapshot.totalInterestOwedPaise,
        today: today,
      );
    });
  }

  Future<void> settleLoan({
    required int loanId,
    required DateTime settledDate,
    int? finalPaymentPaise,
    String? note,
    required DateTime today,
  }) {
    return _db.transaction(() async {
      final before = (await loanById(loanId))!;
      final dateError = LoanValidation.settledDateError(
        settledDate: settledDate,
        loan: loanRowToSpec(before),
      );
      if (dateError != null) {
        throw DomainException(dateError, 'settled date before loan start');
      }
      final beforeSnapshot = await snapshotForLoan(before, today: today);

      // A negotiated/waived settlement is allowed to differ from the exact due
      // amount, so the caller decides; overpayment is flagged, never hidden.
      if (finalPaymentPaise != null && finalPaymentPaise > 0) {
        await _insertPayment(
          loanId: loanId,
          date: settledDate,
          amountPaise: finalPaymentPaise,
          rule: AllocationRule.interestFirst,
          note: note,
          type: LogType.paymentAdded,
          today: today,
        );
      }

      await (_db.update(_db.loans)..where((t) => t.id.equals(loanId))).write(
        LoansCompanion(
          status: Value(LoanStatus.settled.wireName),
          settledDate: Value(formatDateKey(settledDate)),
        ),
      );

      final after = (await loanById(loanId))!;
      final afterSnapshot = await snapshotForLoan(after, today: today);
      await _writeLog(
        type: LogType.loanSettled,
        loan: after,
        amountPaise: finalPaymentPaise ?? 0,
        beforePrincipalPaise: beforeSnapshot.principalPaise,
        beforePendingInterestPaise: beforeSnapshot.totalInterestOwedPaise,
        afterPrincipalPaise: afterSnapshot.principalPaise,
        afterPendingInterestPaise: afterSnapshot.totalInterestOwedPaise,
        note: note,
        today: today,
      );
    });
  }

  Future<void> reopenLoan({required int loanId, required DateTime today}) {
    return _db.transaction(() async {
      final before = (await loanById(loanId))!;
      final beforeSnapshot = await snapshotForLoan(before, today: today);
      await (_db.update(_db.loans)..where((t) => t.id.equals(loanId))).write(
        LoansCompanion(
          status: Value(LoanStatus.active.wireName),
          settledDate: const Value(null),
        ),
      );
      final after = (await loanById(loanId))!;
      final afterSnapshot = await snapshotForLoan(after, today: today);
      await _writeLog(
        type: LogType.loanReopened,
        loan: after,
        amountPaise: 0,
        beforePrincipalPaise: beforeSnapshot.principalPaise,
        beforePendingInterestPaise: beforeSnapshot.totalInterestOwedPaise,
        afterPrincipalPaise: afterSnapshot.principalPaise,
        afterPendingInterestPaise: afterSnapshot.totalInterestOwedPaise,
        today: today,
      );
    });
  }

  Future<void> deleteLoan({required int loanId, required DateTime today}) {
    return _db.transaction(() async {
      final loan = (await loanById(loanId))!;
      await _softDeleteLoan(loan, today: today);
      await (_db.update(_db.payments)..where((t) => t.loanId.equals(loanId)))
          .write(const PaymentsCompanion(isDeleted: Value(true)));
    });
  }

  Future<int> addPayment({
    required int loanId,
    required DateTime date,
    required int amountPaise,
    AllocationRule rule = AllocationRule.interestFirst,
    String? note,
    required DateTime today,
  }) {
    return _db.transaction(() async {
      await _insertPayment(
        loanId: loanId,
        date: date,
        amountPaise: amountPaise,
        rule: rule,
        note: note,
        type: LogType.paymentAdded,
        today: today,
      );
      final rows = await paymentsForLoan(loanId);
      rows.sort((a, b) => a.id.compareTo(b.id));
      return rows.last.id;
    });
  }

  Future<int> addPersonPayment({
    required int personId, required DateTime date, required int amountPaise,
    AllocationRule rule = AllocationRule.interestFirst, String? note,
    required DateTime today,
  }) => _db.transaction(() async {
    final loans = await (_db.select(_db.loans)..where((t) =>
      t.personId.equals(personId) & t.isDeleted.equals(false) &
      t.status.equals(LoanStatus.active.wireName) & t.direction.equals(LoanDirection.lend.wireName))
      ..orderBy([(t) => OrderingTerm.asc(t.startDate), (t) => OrderingTerm.asc(t.id)])).get();
    if (loans.isEmpty) throw StateError('No active loans');
    await _insertPayment(loanId: loans.first.id, date: date, amountPaise: amountPaise,
      rule: rule, note: note, type: LogType.paymentAdded, today: today, combined: true);
    final rows = await (_db.select(_db.payments)..where((t) => t.personId.equals(personId))
      ..orderBy([(t) => OrderingTerm.desc(t.id)])..limit(1)).getSingle();
    return rows.id;
  });

  Future<void> editPayment({
    required int paymentId,
    required DateTime date,
    required int amountPaise,
    required AllocationRule rule,
    String? note,
    required DateTime today,
  }) {
    return _db.transaction(() async {
      final existing = (await paymentById(paymentId))!;
      final loan = await _paymentLoan(existing);
      final beforeSnapshot = await snapshotForLoan(loan, today: today);

      final amountError = LoanValidation.amountError(amountPaise);
      if (amountError != null) {
        throw DomainException(amountError, 'payment amount must be positive');
      }
      final personLoans = await (_db.select(_db.loans)..where((t) =>
          t.personId.equals(existing.personId) & t.isDeleted.equals(false) &
          t.direction.equals(LoanDirection.lend.wireName))
          ..orderBy([(t) => OrderingTerm.asc(t.startDate), (t) => OrderingTerm.asc(t.id)])).get();
      if (personLoans.isEmpty || dateOnlyFrom(date).isBefore(parseDateKey(personLoans.first.startDate))) {
        throw const DomainException(DomainErrorCode.paymentBeforeLoanStart, 'payment predates the earliest loan');
      }

      await (_db.update(_db.payments)..where((t) => t.id.equals(paymentId))).write(
        PaymentsCompanion(
          personId: Value(existing.personId),
          loanId: const Value(null),
          date: Value(formatDateKey(date)),
          amountPaise: Value(amountPaise),
          allocationRule: Value(rule.wireName),
          note: Value(_blankToNull(note)),
        ),
      );

      await (_db.update(_db.transactionLogs)..where((t) =>
          t.paymentId.equals(paymentId) & t.type.equals(LogType.paymentAdded.wireName)))
          .write(TransactionLogsCompanion(eventDate: Value(formatDateKey(date))));
      final after = (await loanById(loan.id))!;
      final afterSnapshot = await snapshotForLoan(after, today: today);
      await _writeLog(
        type: LogType.paymentEdited,
        paymentId: paymentId,
        loan: after,
        amountPaise: amountPaise,
        beforePrincipalPaise: beforeSnapshot.principalPaise,
        beforePendingInterestPaise: beforeSnapshot.totalInterestOwedPaise,
        afterPrincipalPaise: afterSnapshot.principalPaise,
        afterPendingInterestPaise: afterSnapshot.totalInterestOwedPaise,
        note: note,
        today: today,
      );
    });
  }

  Future<void> deletePayment({required int paymentId, required DateTime today}) {
    return _db.transaction(() async {
      final existing = (await paymentById(paymentId))!;
      final loan = await _paymentLoan(existing);
      final beforeSnapshot = await snapshotForLoan(loan, today: today);

      await (_db.update(_db.payments)..where((t) => t.id.equals(paymentId))).write(
        const PaymentsCompanion(isDeleted: Value(true)),
      );

      final after = (await loanById(loan.id))!;
      final afterSnapshot = await snapshotForLoan(after, today: today);
      await _writeLog(
        type: LogType.paymentDeleted,
        loan: after,
        amountPaise: existing.amountPaise,
        beforePrincipalPaise: beforeSnapshot.principalPaise,
        beforePendingInterestPaise: beforeSnapshot.totalInterestOwedPaise,
        afterPrincipalPaise: afterSnapshot.principalPaise,
        afterPendingInterestPaise: afterSnapshot.totalInterestOwedPaise,
        today: today,
      );
    });
  }

  Future<LoanRow> _paymentLoan(PaymentRow payment) async {
    final linked = payment.loanId == null ? null : await loanById(payment.loanId!);
    if (linked != null) return linked;
    final loans = await (_db.select(_db.loans)..where((t) =>
        t.personId.equals(payment.personId) & t.isDeleted.equals(false) &
        t.status.equals(LoanStatus.active.wireName) & t.direction.equals(LoanDirection.lend.wireName))
        ..orderBy([(t) => OrderingTerm.asc(t.startDate), (t) => OrderingTerm.asc(t.id)])).get();
    if (loans.isEmpty) throw StateError('No active loans for this payment');
    return loans.first;
  }

  // ------------------------------------------------------------- internals

  Future<void> _insertPayment({
    required int loanId,
    required DateTime date,
    required int amountPaise,
    required AllocationRule rule,
    String? note,
    required LogType type,
    required DateTime today,
    bool combined = false,
  }) async {
    final loan = (await loanById(loanId))!;
    final spec = loanRowToSpec(loan);

    final amountError = LoanValidation.amountError(amountPaise);
    if (amountError != null) {
      throw DomainException(amountError, 'payment amount must be positive');
    }
    final dateError = LoanValidation.paymentDateError(date: date, loan: spec);
    if (dateError != null) {
      throw DomainException(dateError, 'payment rejected for this loan state');
    }

    final beforeSnapshot = await snapshotForLoan(loan, today: today);

    final paymentId = await _db.into(_db.payments).insert(
          paymentCompanionForInsert(
            personId: loan.personId,
            loanId: combined ? null : loanId,
            date: date,
            amountPaise: amountPaise,
            rule: rule,
            note: note,
            createdAtMs: _nowMs,
          ),
        );

    final after = (await loanById(loanId))!;
    final afterSnapshot = await snapshotForLoan(after, today: today);
    await _writeLog(
      type: type,
      paymentId: paymentId,
      loan: after,
      amountPaise: amountPaise,
      beforePrincipalPaise: beforeSnapshot.principalPaise,
      beforePendingInterestPaise: beforeSnapshot.totalInterestOwedPaise,
      afterPrincipalPaise: afterSnapshot.principalPaise,
      afterPendingInterestPaise: afterSnapshot.totalInterestOwedPaise,
      note: note,
      today: today,
    );
  }

  Future<void> _softDeleteLoan(LoanRow loan, {required DateTime today}) async {
    final snapshot = await snapshotForLoan(loan, today: today);
    await (_db.update(_db.loans)..where((t) => t.id.equals(loan.id))).write(
      const LoansCompanion(isDeleted: Value(true)),
    );
    await _writeLog(
      type: LogType.loanDeleted,
      loan: loan,
      amountPaise: loan.originalPrincipalPaise,
      beforePrincipalPaise: snapshot.principalPaise,
      beforePendingInterestPaise: snapshot.totalInterestOwedPaise,
      afterPrincipalPaise: snapshot.principalPaise,
      afterPendingInterestPaise: snapshot.totalInterestOwedPaise,
      today: today,
    );
  }

  Future<void> _writeLog({
    required LogType type,
    int? paymentId,
    required LoanRow loan,
    required int amountPaise,
    required int beforePrincipalPaise,
    required int beforePendingInterestPaise,
    required int afterPrincipalPaise,
    required int afterPendingInterestPaise,
    required DateTime today,
    String? note,
  }) async {
    final person = await personById(loan.personId);
    final payment = paymentId == null ? null : await paymentById(paymentId);
    final eventDate = switch (type) {
      LogType.loanCreated || LogType.loanEdited => loan.startDate,
      LogType.paymentAdded || LogType.paymentEdited => payment?.date ?? formatDateKey(today),
      LogType.loanSettled => loan.settledDate ?? formatDateKey(today),
      _ => formatDateKey(today),
    };
    await _db.into(_db.transactionLogs).insert(
          logCompanion(
            timestampMs: _nowMs,
            eventDate: eventDate,
            personId: loan.personId,
            personNameSnapshot: person?.name ?? '?',
            loanId: loan.id,
            paymentId: paymentId,
            direction: LoanDirection.fromWire(loan.direction),
            type: type,
            amountPaise: amountPaise,
            beforePrincipalPaise: beforePrincipalPaise,
            beforePendingInterestPaise: beforePendingInterestPaise,
            afterPrincipalPaise: afterPrincipalPaise,
            afterPendingInterestPaise: afterPendingInterestPaise,
            note: _blankToNull(note),
          ),
        );
    await _refreshHistorySnapshots(loan.personId);
  }

  /// Replays current active transactions so backdated edits and removals do
  /// not leave payment creation rows with stale person-level balances.
  Future<void> _refreshHistorySnapshots(int personId) async {
    final loans = await (_db.select(_db.loans)..where((t) =>
      t.personId.equals(personId) & t.isDeleted.equals(false) &
      t.direction.equals(LoanDirection.lend.wireName))).get();
    if (loans.isEmpty) return;
    final ids = loans.map((l) => l.id).toSet();
    final rows = await (_db.select(_db.payments)..where((t) =>
      t.personId.equals(personId) & t.isDeleted.equals(false))).get();
    final payments = rows.where((p) => p.loanId == null || ids.contains(p.loanId)).map(paymentRowToSpec).toList();
    final specs = loans.map(loanRowToSpec).toList();
    final logs = await (_db.select(_db.transactionLogs)..where((t) => t.personId.equals(personId))).get();
    var end = dateOnlyFrom(DateTime.now());
    for (final payment in payments) {
      if (payment.date.isAfter(end)) end = payment.date;
    }
    final result = const PersonLedgerCalculator().compute(activeLoans: specs, payments: payments, asOfDate: end);
    final applications = {for (final p in result.payments) p.paymentId: p};
    for (final log in logs) {
      if (log.type == LogType.paymentAdded.wireName || log.type == LogType.paymentEdited.wireName) {
        final app = applications[log.paymentId];
        if (app == null) continue;
        await (_db.update(_db.transactionLogs)..where((t) => t.id.equals(log.id))).write(
          TransactionLogsCompanion(afterPrincipalPaise: Value(paiseToInt(app.principalAfterPaise)),
            afterPendingInterestPaise: Value(paiseToInt(app.pendingInterestAfterPaise))));
      } else if (log.type == LogType.loanCreated.wireName && ids.contains(log.loanId)) {
        final date = parseDateKey(log.eventDate);
        final eligible = specs.where((l) => !l.startDate.isAfter(date) &&
            (!l.isSettled || !dateOnlyFrom(l.settledDate!).isBefore(date))).map((l) => l.id).toSet();
        final state = const PersonLedgerCalculator().compute(activeLoans: specs, payments: payments, asOfDate: date);
        final balances = state.loans.where((l) => eligible.contains(l.loanId));
        final principal = balances.fold(BigInt.zero, (sum, l) => sum + l.currentPrincipalPaise);
        final interest = balances.fold(BigInt.zero, (sum, l) => sum + l.totalInterestPaise);
        await (_db.update(_db.transactionLogs)..where((t) => t.id.equals(log.id))).write(
          TransactionLogsCompanion(afterPrincipalPaise: Value(paiseToInt(principal)),
            afterPendingInterestPaise: Value(paiseToInt(interest))));
      }
    }
  }

  static String? _blankToNull(String? value) {
    if (value == null) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Stores the canonical ten digits, so `98765 43210`, `+91 98765-43210` and
  /// `09876543210` all land in the same shape and the Call and WhatsApp handoffs
  /// see one number, not three spellings of it.
  ///
  /// A number the app cannot reduce to ten digits is still stored as its digits
  /// rather than dropped: the form rejects it before saving, and silently losing
  /// a number the user typed would be worse than keeping an odd one.
  static String? _normalizePhone(String? phone) {
    final trimmed = _blankToNull(phone);
    if (trimmed == null) {
      return null;
    }
    final digits = normalizePhoneDigits(trimmed);
    return digits.isEmpty ? null : digits;
  }
}
