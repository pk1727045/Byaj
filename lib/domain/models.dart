import 'date_utils.dart';
import 'enums.dart';
import 'interest.dart';
import 'paise.dart';

/// Immutable value objects for the money engine.
///
/// These are pure Dart: the Drift row classes in `lib/data` are mapped to and
/// from them by the repositories, which keeps `lib/domain` free of Flutter and
/// Drift and lets the whole engine run under `dart test`.

/// A loan as the calculation engine sees it.
///
/// Live balances are *not* stored here — they are always recomputed from the
/// loan plus its non-deleted payments.
class LoanSpec {
  const LoanSpec({
    required this.id,
    required this.personId,
    required this.direction,
    required this.originalPrincipalPaise,
    required this.startDate,
    required this.interest,
    this.rounding = RoundingMode.none,
    this.status = LoanStatus.active,
    this.settledDate,
    this.notes,
    this.isDeleted = false,
    this.createdAtMs = 0,
  });

  final int id;
  final int personId;
  final LoanDirection direction;

  /// The amount originally lent/borrowed, in paise.
  final int originalPrincipalPaise;

  /// Date-only (UTC midnight) start date.
  final DateTime startDate;

  final InterestSpec interest;

  /// Display rounding for final payable totals.
  final RoundingMode rounding;

  final LoanStatus status;

  /// Date-only settlement date; accrual freezes here when settled.
  final DateTime? settledDate;

  final String? notes;
  final bool isDeleted;
  final int createdAtMs;

  bool get isSettled => status == LoanStatus.settled && settledDate != null;

  bool get isLend => direction == LoanDirection.lend;

  LoanSpec copyWith({
    int? id,
    int? personId,
    LoanDirection? direction,
    int? originalPrincipalPaise,
    DateTime? startDate,
    InterestSpec? interest,
    RoundingMode? rounding,
    LoanStatus? status,
    DateTime? settledDate,
    String? notes,
    bool? isDeleted,
    int? createdAtMs,
  }) {
    return LoanSpec(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      direction: direction ?? this.direction,
      originalPrincipalPaise:
          originalPrincipalPaise ?? this.originalPrincipalPaise,
      startDate: startDate ?? this.startDate,
      interest: interest ?? this.interest,
      rounding: rounding ?? this.rounding,
      status: status ?? this.status,
      settledDate: settledDate ?? this.settledDate,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAtMs: createdAtMs ?? this.createdAtMs,
    );
  }
}

/// A single payment against a loan.
class PaymentSpec {
  const PaymentSpec({
    required this.id,
    required this.loanId,
    required this.date,
    required this.amountPaise,
    this.allocationRule = AllocationRule.interestFirst,
    this.note,
    this.isDeleted = false,
    this.createdAtMs = 0,
  });

  final int id;
  final int loanId;

  /// Date-only (UTC midnight) payment date.
  final DateTime date;

  /// Must be > 0; enforced by `LoanValidation`, not by an assert, so a corrupt
  /// row surfaces as a validation error instead of a debug-only crash.
  final int amountPaise;

  final AllocationRule allocationRule;
  final String? note;
  final bool isDeleted;
  final int createdAtMs;

  PaymentSpec copyWith({
    int? id,
    int? loanId,
    DateTime? date,
    int? amountPaise,
    AllocationRule? allocationRule,
    String? note,
    bool? isDeleted,
    int? createdAtMs,
  }) {
    return PaymentSpec(
      id: id ?? this.id,
      loanId: loanId ?? this.loanId,
      date: date ?? this.date,
      amountPaise: amountPaise ?? this.amountPaise,
      allocationRule: allocationRule ?? this.allocationRule,
      note: note ?? this.note,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAtMs: createdAtMs ?? this.createdAtMs,
    );
  }
}

/// The result of applying one payment: how it split, and the balances after it.
class PaymentApplication {
  const PaymentApplication({
    required this.paymentId,
    required this.date,
    required this.amountPaise,
    required this.allocationRule,
    required this.toInterestPaise,
    required this.toPrincipalPaise,
    required this.overpaymentPaise,
    required this.principalAfterPaise,
    required this.pendingInterestAfterPaise,
  });

  final int paymentId;
  final DateTime date;
  final int amountPaise;
  final AllocationRule allocationRule;

  /// Portion of the payment that cleared pending interest.
  final int toInterestPaise;

  /// Portion of the payment that reduced principal.
  final int toPrincipalPaise;

  /// Portion that exceeded what was owed under this allocation rule. Principal
  /// and pending interest are clamped at zero; this is the flagged remainder.
  final int overpaymentPaise;

  final int principalAfterPaise;
  final int pendingInterestAfterPaise;

  bool get hasOverpayment => overpaymentPaise > 0;
}

/// What a step in the audit ledger represents.
enum LedgerStepKind {
  /// Interest accrued between two payments.
  accrual,

  /// Interest accrued after the last payment, up to today or the settled date.
  currentPeriod,

  /// A payment being applied.
  payment,
}

/// One row of the step-by-step ledger shown on the Loan Detail screen.
class LedgerStep {
  const LedgerStep({
    required this.kind,
    required this.from,
    required this.to,
    required this.principalPaise,
    required this.principalAfterPaise,
    required this.pendingInterestAfterPaise,
    this.interestPaise = 0,
    this.period,
    this.payment,
  });

  final LedgerStepKind kind;

  /// For accrual steps: the period start. For payment steps: the payment date.
  final DateTime from;

  /// For accrual steps: the period end. For payment steps: the payment date.
  final DateTime to;

  /// Principal the interest of this step was computed on
  /// (for payment steps: principal before the payment).
  final int principalPaise;

  final int interestPaise;

  /// Only for accrual steps: the month/day breakdown of the period.
  final PeriodBetween? period;

  /// Only for payment steps.
  final PaymentApplication? payment;

  final int principalAfterPaise;
  final int pendingInterestAfterPaise;
}

/// Fully derived, immutable state of a loan at a point in time.
class LoanSnapshot {
  const LoanSnapshot({
    required this.loanId,
    required this.personId,
    required this.direction,
    required this.asOfDate,
    required this.originalPrincipalPaise,
    required this.principalPaise,
    required this.pendingInterestPaise,
    required this.currentPeriodInterestPaise,
    required this.totalPrincipalPaidPaise,
    required this.totalInterestPaidPaise,
    required this.totalOverpaymentPaise,
    required this.steps,
    required this.paymentsApplied,
    required this.rounding,
    required this.isSettled,
    required this.settledDate,
    required this.elapsed,
    required this.interestDueFromDate,
  });

  final int loanId;
  final int personId;
  final LoanDirection direction;

  /// The date accrual was run to (settled date when settled, else today).
  final DateTime asOfDate;

  final int originalPrincipalPaise;

  /// Outstanding principal right now.
  final int principalPaise;

  /// Interest that has accrued and not yet been paid, excluding the current
  /// unfinished period.
  final int pendingInterestPaise;

  /// Interest accrued in the current (unfinished) period.
  final int currentPeriodInterestPaise;

  /// `pendingInterest + currentPeriodInterest`, before display rounding.
  int get totalInterestOwedPaise =>
      pendingInterestPaise + currentPeriodInterestPaise;

  /// `principal + totalInterestOwed`, before display rounding.
  int get totalPayablePaise => principalPaise + totalInterestOwedPaise;

  /// Interest owed after the loan's display rounding ([RoundingMode]).
  int get roundedTotalInterestPaise =>
      applyRoundingToPaise(totalInterestOwedPaise, rounding);

  /// Amount payable right now after display rounding. This is what "Use exact
  /// due amount" pre-fills when settling.
  int get settlementDuePaise =>
      applyRoundingToPaise(totalPayablePaise, rounding);

  final int totalPrincipalPaidPaise;
  final int totalInterestPaidPaise;

  /// Sum of every flagged overpayment on this loan.
  final int totalOverpaymentPaise;

  int get totalPaidPaise =>
      totalPrincipalPaidPaise + totalInterestPaidPaise + totalOverpaymentPaise;

  /// Step-by-step audit ledger, oldest first.
  final List<LedgerStep> steps;

  final List<PaymentApplication> paymentsApplied;

  final RoundingMode rounding;
  final bool isSettled;
  final DateTime? settledDate;

  /// Whole elapsed time from loan start to [asOfDate], for the
  /// `X yrs Y mths Z days` label.
  final PeriodBetween elapsed;

  /// Start of the current accrual period, advanced on each eligible payment.
  final DateTime interestDueFromDate;

  /// Current period duration, ending at the snapshot's as-of or settlement date.
  PeriodBetween get interestDueElapsed => periodBetween(
      interestDueFromDate, asOfDate.isBefore(interestDueFromDate) ? interestDueFromDate : asOfDate);

  bool get isLend => direction == LoanDirection.lend;

  bool get hasOverpayment => totalOverpaymentPaise > 0;

  bool get isFullyRepaid => principalPaise == 0 && totalInterestOwedPaise == 0;
}
