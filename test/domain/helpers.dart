import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:byaj_book/domain/models.dart';

/// Shared builders for the domain tests.
///
/// Amounts in these helpers are written in rupees and converted to paise, so an
/// expected value reads exactly like the acceptance criteria ("₹1,20,000").

/// Date-only calendar date (UTC midnight).
DateTime d(int year, int month, int day) => DateTime.utc(year, month, day);

/// Anchor-day period between two date-only values.
PeriodBetween period(DateTime start, DateTime end) => periodBetween(start, end);

/// Whole rupees -> paise.
int rs(int rupees) => rupees * 100;

/// Rupees + paise -> paise, for fractional expectations like ₹833.33.
int rsp(int rupees, [int paise = 0]) => rupees * 100 + paise;

LoanSpec buildLoan({
  int id = 1,
  int personId = 1,
  LoanDirection direction = LoanDirection.lend,
  int principalPaise = 50000000,
  DateTime? startDate,
  int rateScaled = 20000,
  RateMode rateMode = RateMode.monthlyRupees,
  InterestType interestType = InterestType.simple,
  CompoundingFrequency compoundingFreq = CompoundingFrequency.yearly,
  bool compoundExemption = false,
  RoundingMode rounding = RoundingMode.none,
  LoanStatus status = LoanStatus.active,
  DateTime? settledDate,
}) {
  return LoanSpec(
    id: id,
    personId: personId,
    direction: direction,
    originalPrincipalPaise: principalPaise,
    startDate: startDate ?? d(2017, 1, 1),
    interest: InterestSpec(
      rateScaled: rateScaled,
      rateMode: rateMode,
      interestType: interestType,
      compoundingFreq: compoundingFreq,
      compoundExemption: compoundExemption,
    ),
    rounding: rounding,
    status: status,
    settledDate: settledDate,
    createdAtMs: 0,
  );
}

PaymentSpec buildPayment({
  required int id,
  required DateTime date,
  required int amountPaise,
  int loanId = 1,
  AllocationRule rule = AllocationRule.interestFirst,
  int createdAtMs = 0,
  bool isDeleted = false,
}) {
  return PaymentSpec(
    id: id,
    loanId: loanId,
    date: date,
    amountPaise: amountPaise,
    allocationRule: rule,
    createdAtMs: createdAtMs,
    isDeleted: isDeleted,
  );
}
