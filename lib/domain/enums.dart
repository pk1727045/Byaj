/// Wire-stable enum codes for the whole app.
///
/// Every enum here is persisted as its [wireName] string in SQLite columns and
/// in the JSON backup file. The wire names are part of the on-disk contract:
/// changing one is a schema migration, never a rename.
///
/// This file (and everything else in `lib/domain`) is pure Dart: no Flutter and
/// no Drift imports, so it can be unit tested on the Dart VM alone.
library;

/// Implemented by every enum below so lookups need no reflection.
abstract interface class WireCoded {
  String get wireName;
}

/// Resolves a persisted wire code back to its enum value.
///
/// Unknown codes throw instead of silently defaulting: a mis-decoded direction
/// would flip the sign of real money, and a mis-decoded rate mode would change
/// interest. Loud failure is the safe behaviour for a ledger.
T wireToEnum<T extends WireCoded>(List<T> values, String wire, String field) {
  for (final value in values) {
    if (value.wireName == wire) {
      return value;
    }
  }
  throw FormatException('Unknown $field code "$wire"');
}

/// Direction of money from the point of view of the app user.
enum LoanDirection implements WireCoded {
  /// The user lent money to the person (user is the lender).
  lend('LEND'),

  /// The user borrowed money from the person (user is the borrower).
  borrow('BORROW');

  const LoanDirection(this.wireName);

  @override
  final String wireName;

  static LoanDirection fromWire(String wire) =>
      wireToEnum(LoanDirection.values, wire, 'direction');
}

/// How the stored `rateScaled` integer is interpreted.
///
/// `rateScaled` always carries 4 decimal places of rate:
/// `2%` -> `20000`, `1.25%` -> `12500`.
enum RateMode implements WireCoded {
  /// Village style: "N rupees per hundred per month".
  /// `rateScaled 20000` == 2 rupees per 100 per month == 2% per month.
  /// Monthly ratio = rateScaled / 1,000,000.
  monthlyRupees('MONTHLY_RUPEES'),

  /// Bank style: annual percentage rate, divided by 12 only as an exact
  /// rational (rateScaled / 12,000,000), never as a decimal.
  annualPercent('ANNUAL_PERCENT');

  const RateMode(this.wireName);

  @override
  final String wireName;

  static RateMode fromWire(String wire) =>
      wireToEnum(RateMode.values, wire, 'rateMode');
}

/// Interest model for a loan.
enum InterestType implements WireCoded {
  simple('SIMPLE'),
  compound('COMPOUND');

  const InterestType(this.wireName);

  @override
  final String wireName;

  static InterestType fromWire(String wire) =>
      wireToEnum(InterestType.values, wire, 'interestType');
}

/// Compounding period length, only meaningful when [InterestType.compound].
enum CompoundingFrequency implements WireCoded {
  yearly('YEARLY', 12),
  halfYearly('HALF_YEARLY', 6),
  quarterly('QUARTERLY', 3),
  monthly('MONTHLY', 1);

  const CompoundingFrequency(this.wireName, this.monthsPerPeriod);

  @override
  final String wireName;

  /// Length of one compounding period in whole months.
  final int monthsPerPeriod;

  static CompoundingFrequency fromWire(String wire) =>
      wireToEnum(CompoundingFrequency.values, wire, 'compoundingFreq');
}

/// Rounding applied to *displayed / final payable* totals only.
///
/// Intermediate period accruals are never rounded by this; they are rounded
/// half-up to the nearest paise, which is exact to 1/100 rupee.
enum RoundingMode implements WireCoded {
  none('NONE', 1),
  rupee1('RUPEE_1', 100),
  rupee10('RUPEE_10', 1000);

  const RoundingMode(this.wireName, this.stepPaise);

  @override
  final String wireName;

  /// Rounding step expressed in paise (1 paise == 0.01 rupee).
  final int stepPaise;

  static RoundingMode fromWire(String wire) =>
      wireToEnum(RoundingMode.values, wire, 'rounding');
}

/// Lifecycle state of a loan.
enum LoanStatus implements WireCoded {
  active('ACTIVE'),
  settled('SETTLED');

  const LoanStatus(this.wireName);

  @override
  final String wireName;

  static LoanStatus fromWire(String wire) =>
      wireToEnum(LoanStatus.values, wire, 'status');
}

/// How a payment is split between pending interest and principal.
enum AllocationRule implements WireCoded {
  /// Default: clear pending interest first, remainder reduces principal.
  interestFirst('INTEREST_FIRST'),

  /// Whole payment reduces principal; pending interest is untouched.
  principalOnly('PRINCIPAL_ONLY'),

  /// Whole payment clears pending interest; principal is untouched.
  interestOnly('INTEREST_ONLY');

  const AllocationRule(this.wireName);

  @override
  final String wireName;

  static AllocationRule fromWire(String wire) =>
      wireToEnum(AllocationRule.values, wire, 'allocationRule');
}

/// Append-only audit event kinds written to `TransactionLog`.
enum LogType implements WireCoded {
  loanCreated('LOAN_CREATED'),
  paymentAdded('PAYMENT_ADDED'),
  paymentEdited('PAYMENT_EDITED'),
  paymentDeleted('PAYMENT_DELETED'),
  loanEdited('LOAN_EDITED'),
  loanSettled('LOAN_SETTLED'),
  loanReopened('LOAN_REOPENED'),
  loanDeleted('LOAN_DELETED');

  const LogType(this.wireName);

  @override
  final String wireName;

  static LogType fromWire(String wire) =>
      wireToEnum(LogType.values, wire, 'type');
}
