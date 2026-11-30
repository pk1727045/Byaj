import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/loan_calculator.dart';
import 'package:byaj_book/domain/models.dart';
import 'package:byaj_book/domain/validation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

const calculator = LoanCalculator();

void main() {
  group('Test A: ₹5,00,000 at 2%/month from 01-Jan-2017, simple', () {
    final loan = buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));

    test('accrued interest at 01-Jan-2018 is ₹1,20,000', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: const [],
        asOfDate: d(2018, 1, 1),
      );
      expect(snapshot.currentPeriodInterestPaise, rs(120000));
      expect(snapshot.principalPaise, rs(500000));
      expect(snapshot.totalPayablePaise, rs(620000));
    });

    test('paying ₹20,000 leaves principal ₹5,00,000 and pending ₹1,00,000', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2018, 1, 1),
            amountPaise: rs(20000),
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2018, 1, 1),
      );
      expect(snapshot.principalPaise, rs(500000));
      expect(snapshot.pendingInterestPaise, rs(100000));
      expect(snapshot.currentPeriodInterestPaise, 0);
      expect(snapshot.totalInterestOwedPaise, rs(100000));
    });

    test('at 01-Jan-2019: ₹1,20,000 current, ₹2,20,000 owed, ₹7,20,000 total',
        () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2018, 1, 1),
            amountPaise: rs(20000),
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2019, 1, 1),
      );
      expect(snapshot.currentPeriodInterestPaise, rs(120000));
      expect(snapshot.pendingInterestPaise, rs(100000));
      expect(snapshot.totalInterestOwedPaise, rs(220000));
      expect(snapshot.totalPayablePaise, rs(720000));
      expect(snapshot.elapsed.years, 2);
      expect(snapshot.elapsed.months, 0);
      expect(snapshot.elapsed.days, 0);
    });
  });

  group('Test B: same loan, ₹1,50,000 paid on 01-Jan-2018', () {
    final loan = buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));
    final payments = [
      buildPayment(
        id: 1,
        date: d(2018, 1, 1),
        amountPaise: rs(150000),
        createdAtMs: 1,
      ),
    ];

    test('clears pending interest and reduces principal to ₹4,70,000', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: payments,
        asOfDate: d(2018, 1, 1),
      );
      final application = snapshot.paymentsApplied.single;
      expect(application.toInterestPaise, rs(120000));
      expect(application.toPrincipalPaise, rs(30000));
      expect(snapshot.principalPaise, rs(470000));
      expect(snapshot.pendingInterestPaise, 0);
    });

    test('at 01-Jan-2019: interest ₹1,12,800, total ₹5,82,800', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: payments,
        asOfDate: d(2019, 1, 1),
      );
      expect(snapshot.currentPeriodInterestPaise, rsp(112800));
      expect(snapshot.principalPaise, rs(470000));
      expect(snapshot.totalPayablePaise, rsp(582800));
    });
  });

  group('payment exactly equal to pending interest', () {
    test('clears pending interest and leaves principal untouched', () {
      final loan =
          buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2018, 1, 1),
            amountPaise: rs(120000),
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2018, 1, 1),
      );
      final application = snapshot.paymentsApplied.single;
      expect(application.toInterestPaise, rs(120000));
      expect(application.toPrincipalPaise, 0);
      expect(application.overpaymentPaise, 0);
      expect(application.hasOverpayment, isFalse);
      expect(snapshot.pendingInterestPaise, 0);
      expect(snapshot.principalPaise, rs(500000));
    });
  });

  group('overpayment guard', () {
    final loan = buildLoan(
      principalPaise: rs(10000),
      rateScaled: 0,
      startDate: d(2020, 1, 1),
    );

    test('clamps principal at zero and flags the excess', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 2, 1),
            amountPaise: rs(15000),
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2020, 2, 1),
      );
      final application = snapshot.paymentsApplied.single;
      expect(application.toPrincipalPaise, rs(10000));
      expect(application.overpaymentPaise, rs(5000));
      expect(application.hasOverpayment, isTrue);
      expect(snapshot.principalPaise, 0);
      expect(snapshot.pendingInterestPaise, 0);
      expect(snapshot.totalOverpaymentPaise, rs(5000));
      expect(snapshot.hasOverpayment, isTrue);
      expect(snapshot.isFullyRepaid, isTrue);
    });

    test('a zero principal stops all later accrual', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 2, 1),
            amountPaise: rs(15000),
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2030, 1, 1),
      );
      expect(snapshot.currentPeriodInterestPaise, 0);
      expect(snapshot.totalPayablePaise, 0);
    });

    test('the preview reports the overpayment before saving', () {
      final candidate = buildPayment(
        id: 99,
        date: d(2020, 2, 1),
        amountPaise: rs(15000),
        createdAtMs: 2,
      );
      final preview = LoanCalculator.previewPayment(
        loan: loan,
        existingPayments: const [],
        candidate: candidate,
      );
      expect(preview.overpaymentPaise, rs(5000));
      expect(preview.toPrincipalPaise, rs(10000));
      expect(preview.principalAfterPaise, 0);
    });
  });

  group('PRINCIPAL_ONLY allocation', () {
    final loan = buildLoan(
      principalPaise: rs(100000),
      startDate: d(2020, 1, 1),
    );

    test('reduces principal and leaves pending interest untouched', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 2, 1),
            amountPaise: rs(5000),
            rule: AllocationRule.principalOnly,
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2020, 3, 1),
      );
      final application = snapshot.paymentsApplied.single;
      expect(application.toInterestPaise, 0);
      expect(application.toPrincipalPaise, rs(5000));
      expect(snapshot.pendingInterestPaise, rs(2000));
      expect(snapshot.principalPaise, rs(95000));
      // Next month accrues on the reduced principal: 95,000 * 2% = ₹1,900.
      expect(snapshot.currentPeriodInterestPaise, rs(1900));
      expect(snapshot.totalInterestOwedPaise, rs(3900));
      expect(snapshot.totalPayablePaise, rs(98900));
    });

    test('flags overpayment when the payment exceeds principal', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 2, 1),
            amountPaise: rs(120000),
            rule: AllocationRule.principalOnly,
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2020, 2, 1),
      );
      final application = snapshot.paymentsApplied.single;
      expect(application.toPrincipalPaise, rs(100000));
      expect(application.overpaymentPaise, rs(20000));
      expect(snapshot.principalPaise, 0);
    });
  });

  group('INTEREST_ONLY allocation', () {
    final loan = buildLoan(
      principalPaise: rs(100000),
      startDate: d(2020, 1, 1),
    );

    test('clears part of the pending interest and keeps principal', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 2, 1),
            amountPaise: rs(1000),
            rule: AllocationRule.interestOnly,
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2020, 2, 1),
      );
      final application = snapshot.paymentsApplied.single;
      expect(application.toInterestPaise, rs(1000));
      expect(application.toPrincipalPaise, 0);
      expect(snapshot.pendingInterestPaise, rs(1000));
      expect(snapshot.principalPaise, rs(100000));
    });

    test('flags overpayment beyond the pending interest', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 2, 1),
            amountPaise: rs(3000),
            rule: AllocationRule.interestOnly,
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2020, 2, 1),
      );
      final application = snapshot.paymentsApplied.single;
      expect(application.toInterestPaise, rs(2000));
      expect(application.overpaymentPaise, rs(1000));
      expect(snapshot.pendingInterestPaise, 0);
      expect(snapshot.principalPaise, rs(100000));
    });
  });

  group('two payments on the same date', () {
    final loan = buildLoan(
      principalPaise: rs(100000),
      startDate: d(2020, 1, 1),
    );

    test('apply in (createdAt, id) order and accrue interest only once', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 2, 1),
            amountPaise: rs(1000),
            createdAtMs: 100,
          ),
          buildPayment(
            id: 2,
            date: d(2020, 2, 1),
            amountPaise: rs(1500),
            createdAtMs: 200,
          ),
        ],
        asOfDate: d(2020, 2, 1),
      );
      // ₹2,000 accrued; first payment takes ₹1,000, the second takes the
      // remaining ₹1,000 of interest and ₹500 of principal.
      expect(snapshot.paymentsApplied[0].toInterestPaise, rs(1000));
      expect(snapshot.paymentsApplied[0].toPrincipalPaise, 0);
      expect(snapshot.paymentsApplied[1].toInterestPaise, rs(1000));
      expect(snapshot.paymentsApplied[1].toPrincipalPaise, rs(500));
      expect(snapshot.pendingInterestPaise, 0);
      expect(snapshot.principalPaise, rs(99500));
      // Interest accrues once; the same-day second payment adds no accrual row.
      expect(snapshot.steps, hasLength(4));
      expect(snapshot.steps[0].kind, LedgerStepKind.accrual);
      expect(snapshot.steps[0].interestPaise, rs(2000));
      expect(snapshot.steps[1].kind, LedgerStepKind.payment);
      expect(snapshot.steps[2].kind, LedgerStepKind.payment);
      expect(
        snapshot.steps.where((s) => s.kind == LedgerStepKind.accrual).length,
        1,
      );
    });

    test('order changes the split but never the final balances', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 2, 1),
            amountPaise: rs(1500),
            createdAtMs: 100,
          ),
          buildPayment(
            id: 2,
            date: d(2020, 2, 1),
            amountPaise: rs(1000),
            createdAtMs: 200,
          ),
        ],
        asOfDate: d(2020, 2, 1),
      );
      expect(snapshot.paymentsApplied[0].toInterestPaise, rs(1500));
      expect(snapshot.paymentsApplied[1].toInterestPaise, rs(500));
      expect(snapshot.paymentsApplied[1].toPrincipalPaise, rs(500));
      expect(snapshot.pendingInterestPaise, 0);
      expect(snapshot.principalPaise, rs(99500));
    });

    test('id breaks a tie when createdAt is identical', () {
      final a = buildPayment(
        id: 7,
        date: d(2020, 2, 1),
        amountPaise: rs(100),
        createdAtMs: 5,
      );
      final b = buildPayment(
        id: 3,
        date: d(2020, 2, 1),
        amountPaise: rs(100),
        createdAtMs: 5,
      );
      final ordered = LoanValidation.effectivePayments([a, b]);
      expect(ordered.first.id, 3);
      expect(ordered.last.id, 7);
    });
  });

  group('edit and delete recalculate from scratch', () {
    final loan = buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));
    final original = buildPayment(
      id: 1,
      date: d(2018, 1, 1),
      amountPaise: rs(20000),
      createdAtMs: 1,
    );

    test('deleting a payment restores the full interest owed', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [original.copyWith(isDeleted: true)],
        asOfDate: d(2018, 1, 1),
      );
      // With no live payment the year runs unbroken, so the whole ₹1,20,000
      // sits in the current period rather than in carried pending interest.
      expect(snapshot.paymentsApplied, isEmpty);
      expect(snapshot.pendingInterestPaise, 0);
      expect(snapshot.currentPeriodInterestPaise, rs(120000));
      expect(snapshot.totalInterestOwedPaise, rs(120000));
      expect(snapshot.principalPaise, rs(500000));
    });

    test('editing the amount changes the split', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [original.copyWith(amountPaise: rs(150000))],
        asOfDate: d(2018, 1, 1),
      );
      expect(snapshot.pendingInterestPaise, 0);
      expect(snapshot.principalPaise, rs(470000));
    });

    test('soft-deleted payments are ignored, live ones still count', () {
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          original.copyWith(isDeleted: true),
          buildPayment(
            id: 2,
            date: d(2018, 1, 1),
            amountPaise: rs(20000),
            createdAtMs: 2,
          ),
        ],
        asOfDate: d(2018, 1, 1),
      );
      expect(snapshot.paymentsApplied.single.paymentId, 2);
      expect(snapshot.pendingInterestPaise, rs(100000));
    });
  });

  group('settled loans freeze accrual', () {
    test('a settled loan stops at its settled date, not at today', () {
      final loan = buildLoan(
        principalPaise: rs(100000),
        startDate: d(2020, 1, 1),
        status: LoanStatus.settled,
        settledDate: d(2020, 6, 1),
      );
      final snapshot = calculator.compute(
        loan: loan,
        payments: const [],
        asOfDate: d(2025, 1, 1),
      );
      expect(snapshot.isSettled, isTrue);
      expect(snapshot.asOfDate, d(2020, 6, 1));
      // 5 months at 2% on ₹1,00,000 == ₹10,000.
      expect(snapshot.currentPeriodInterestPaise, rs(10000));
      expect(snapshot.totalPayablePaise, rs(110000));
      expect(snapshot.elapsed.months, 5);
    });

    test('a settled loan still replays the payments it already holds', () {
      final loan = buildLoan(
        principalPaise: rs(100000),
        startDate: d(2020, 1, 1),
        status: LoanStatus.settled,
        settledDate: d(2020, 6, 1),
      );
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2020, 3, 1),
            amountPaise: rs(5000),
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2025, 1, 1),
      );
      final application = snapshot.paymentsApplied.single;
      // ₹4,000 accrued by 01-Mar, so ₹4,000 goes to interest and ₹1,000 to
      // principal, leaving ₹99,000 outstanding.
      expect(application.toInterestPaise, rs(4000));
      expect(application.toPrincipalPaise, rs(1000));
      expect(snapshot.principalPaise, rs(99000));
      expect(snapshot.pendingInterestPaise, 0);
      // 01-Mar -> 01-Jun (the settled date) is 3 months on ₹99,000 == ₹5,940.
      expect(snapshot.currentPeriodInterestPaise, rs(5940));
      expect(snapshot.totalPayablePaise, rs(104940));
    });

    test('settled status without a settled date is not treated as settled', () {
      final loan = buildLoan(
        principalPaise: rs(100000),
        startDate: d(2020, 1, 1),
        status: LoanStatus.settled,
      );
      final snapshot = calculator.compute(
        loan: loan,
        payments: const [],
        asOfDate: d(2020, 2, 1),
      );
      expect(snapshot.isSettled, isFalse);
      expect(snapshot.asOfDate, d(2020, 2, 1));
    });
  });

  group('degenerate dates', () {
    test('an as-of date before the loan start accrues nothing', () {
      final loan = buildLoan(
        principalPaise: rs(100000),
        startDate: d(2020, 1, 1),
      );
      final snapshot = calculator.compute(
        loan: loan,
        payments: const [],
        asOfDate: d(2019, 12, 31),
      );
      expect(snapshot.currentPeriodInterestPaise, 0);
      expect(snapshot.principalPaise, rs(100000));
      expect(snapshot.elapsed.isZero, isTrue);
    });

    test('a loan with no payments and today == start date has zero interest',
        () {
      final loan = buildLoan(
        principalPaise: rs(100000),
        startDate: d(2020, 1, 1),
      );
      final snapshot = calculator.compute(
        loan: loan,
        payments: const [],
        asOfDate: d(2020, 1, 1),
      );
      expect(snapshot.totalPayablePaise, rs(100000));
    });
  });

  group('display rounding applies only to final totals', () {
    LoanSpec loanWith(RoundingMode rounding) => buildLoan(
          principalPaise: rs(1000),
          startDate: d(2020, 1, 1),
          rateScaled: 100000,
          rateMode: RateMode.annualPercent,
          rounding: rounding,
        );

    test('raw totals keep paise precision', () {
      final snapshot = calculator.compute(
        loan: loanWith(RoundingMode.none),
        payments: const [],
        asOfDate: d(2020, 2, 1),
      );
      // ₹1,000 at 10% p.a. for one month: ₹8.33 interest.
      expect(snapshot.currentPeriodInterestPaise, rsp(8, 33));
      expect(snapshot.totalPayablePaise, rsp(1008, 33));
      expect(snapshot.settlementDuePaise, rsp(1008, 33));
    });

    test('RUPEE_1 rounds the payable total to the nearest rupee', () {
      final snapshot = calculator.compute(
        loan: loanWith(RoundingMode.rupee1),
        payments: const [],
        asOfDate: d(2020, 2, 1),
      );
      expect(snapshot.totalPayablePaise, rsp(1008, 33));
      expect(snapshot.settlementDuePaise, rs(1008));
      expect(snapshot.roundedTotalInterestPaise, rs(8));
    });

    test('RUPEE_10 rounds the payable total to the nearest ten rupees', () {
      final snapshot = calculator.compute(
        loan: loanWith(RoundingMode.rupee10),
        payments: const [],
        asOfDate: d(2020, 2, 1),
      );
      expect(snapshot.totalPayablePaise, rsp(1008, 33));
      expect(snapshot.settlementDuePaise, rs(1010));
    });
  });

  group('audit ledger steps', () {
    test('every period and payment appears with running balances', () {
      final loan =
          buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2018, 1, 1),
            amountPaise: rs(20000),
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2019, 1, 1),
      );

      expect(snapshot.steps, hasLength(3));

      final first = snapshot.steps[0];
      expect(first.kind, LedgerStepKind.accrual);
      expect(first.from, d(2017, 1, 1));
      expect(first.to, d(2018, 1, 1));
      expect(first.principalPaise, rs(500000));
      expect(first.interestPaise, rs(120000));
      expect(first.period?.years, 1);
      expect(first.pendingInterestAfterPaise, rs(120000));

      final second = snapshot.steps[1];
      expect(second.kind, LedgerStepKind.payment);
      expect(second.payment?.toInterestPaise, rs(20000));
      expect(second.payment?.toPrincipalPaise, 0);
      expect(second.principalAfterPaise, rs(500000));
      expect(second.pendingInterestAfterPaise, rs(100000));

      final third = snapshot.steps[2];
      expect(third.kind, LedgerStepKind.currentPeriod);
      expect(third.from, d(2018, 1, 1));
      expect(third.to, d(2019, 1, 1));
      expect(third.interestPaise, rs(120000));
    });

    test('pending interest never compounds', () {
      // ₹20,000 paid on 01-Jan-2018 leaves ₹1,00,000 pending. Year 2 must
      // accrue on the ₹5,00,000 principal only (₹1,20,000), never on the
      // ₹6,00,000 that carried interest would imply (which would be ₹1,44,000).
      final loan =
          buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));
      final snapshot = calculator.compute(
        loan: loan,
        payments: [
          buildPayment(
            id: 1,
            date: d(2018, 1, 1),
            amountPaise: rs(20000),
            createdAtMs: 1,
          ),
        ],
        asOfDate: d(2019, 1, 1),
      );
      expect(snapshot.pendingInterestPaise, rs(100000));
      expect(snapshot.currentPeriodInterestPaise, rs(120000));
      expect(snapshot.totalInterestOwedPaise, rs(220000));
    });

    test('a two year period with no payments accrues linearly', () {
      final loan =
          buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));
      final snapshot = calculator.compute(
        loan: loan,
        payments: const [],
        asOfDate: d(2019, 1, 1),
      );
      // 24 months at 2% on ₹5,00,000 == ₹2,40,000, all in the current period.
      expect(snapshot.pendingInterestPaise, 0);
      expect(snapshot.currentPeriodInterestPaise, rs(240000));
      expect(snapshot.elapsed.years, 2);
    });

    test('borrow loans carry their direction through the snapshot', () {
      final loan = buildLoan(
        principalPaise: rs(100000),
        direction: LoanDirection.borrow,
        startDate: d(2020, 1, 1),
      );
      final snapshot = calculator.compute(
        loan: loan,
        payments: const [],
        asOfDate: d(2020, 2, 1),
      );
      expect(snapshot.direction, LoanDirection.borrow);
      expect(snapshot.isLend, isFalse);
    });
  });

  group('validation rules', () {
    final loan = buildLoan(
      principalPaise: rs(100000),
      startDate: d(2020, 1, 1),
    );

    test('rejects non-positive amounts', () {
      expect(
        LoanValidation.amountError(0),
        DomainErrorCode.amountNotPositive,
      );
      expect(
        LoanValidation.amountError(-500),
        DomainErrorCode.amountNotPositive,
      );
      expect(LoanValidation.amountError(1), isNull);
    });

    test('rejects a payment dated before the loan start', () {
      expect(
        LoanValidation.paymentDateError(date: d(2019, 12, 31), loan: loan),
        DomainErrorCode.paymentBeforeLoanStart,
      );
      expect(
        LoanValidation.paymentDateError(date: d(2020, 1, 1), loan: loan),
        isNull,
      );
    });

    test('blocks payments on a settled loan until it is reopened', () {
      final settled = loan.copyWith(
        status: LoanStatus.settled,
        settledDate: d(2020, 6, 1),
      );
      expect(
        LoanValidation.paymentDateError(date: d(2020, 3, 1), loan: settled),
        DomainErrorCode.loanIsSettled,
      );
    });

    test('blocks moving the start date past an existing payment', () {
      final payments = [
        buildPayment(id: 1, date: d(2020, 3, 1), amountPaise: rs(1000)),
      ];
      expect(
        LoanValidation.startDateError(
          startDate: d(2020, 4, 1),
          payments: payments,
        ),
        DomainErrorCode.startDateAfterExistingPayment,
      );
      expect(
        LoanValidation.startDateError(
          startDate: d(2020, 3, 1),
          payments: payments,
        ),
        isNull,
      );
    });

    test('blocks a settled date before the loan start', () {
      expect(
        LoanValidation.settledDateError(
          settledDate: d(2019, 1, 1),
          loan: loan,
        ),
        DomainErrorCode.settledDateBeforeStartDate,
      );
    });

    test('blank person names are rejected', () {
      expect(
        LoanValidation.personNameError('   '),
        DomainErrorCode.personNameEmpty,
      );
      expect(LoanValidation.personNameError('नवीन कुमार'), isNull);
    });

    test('the calculator refuses an inconsistent ledger', () {
      expect(
        () => calculator.compute(
          loan: loan,
          payments: [
            buildPayment(id: 1, date: d(2019, 1, 1), amountPaise: rs(1000)),
          ],
          asOfDate: d(2020, 5, 1),
        ),
        throwsA(isA<DomainException>()),
      );
      expect(
        () => calculator.compute(
          loan: loan,
          payments: [
            buildPayment(id: 1, date: d(2020, 2, 1), amountPaise: 0),
          ],
          asOfDate: d(2020, 5, 1),
        ),
        throwsA(isA<DomainException>()),
      );
    });
  });

  group('preview for the payment form', () {
    test('reports the exact split and the balances after saving', () {
      final loan =
          buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));
      final preview = LoanCalculator.previewPayment(
        loan: loan,
        existingPayments: const [],
        candidate: buildPayment(
          id: 99,
          date: d(2018, 1, 1),
          amountPaise: rs(20000),
          createdAtMs: 5,
        ),
      );
      expect(preview.toInterestPaise, rs(20000));
      expect(preview.toPrincipalPaise, 0);
      expect(preview.pendingInterestAfterPaise, rs(100000));
      expect(preview.principalAfterPaise, rs(500000));
      expect(preview.hasOverpayment, isFalse);
    });

    test('replaces the payment being edited instead of double counting', () {
      final loan =
          buildLoan(principalPaise: rs(500000), startDate: d(2017, 1, 1));
      final existing = buildPayment(
        id: 1,
        date: d(2018, 1, 1),
        amountPaise: rs(20000),
        createdAtMs: 1,
      );
      final preview = LoanCalculator.previewPayment(
        loan: loan,
        existingPayments: [existing],
        candidate: existing.copyWith(amountPaise: rs(150000)),
      );
      expect(preview.toInterestPaise, rs(120000));
      expect(preview.toPrincipalPaise, rs(30000));
      expect(preview.pendingInterestAfterPaise, 0);
    });
  });
}
