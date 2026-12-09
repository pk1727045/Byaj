import 'dart:convert';

import 'package:byaj_book/data/backup/backup_codec.dart';
import 'package:flutter_test/flutter_test.dart';

/// Round-trip and validation tests for the backup format.
///
/// These run without a database, which is the point: the restore gate has to be
/// provable on its own, because it is what stands between a corrupt file and a
/// wiped ledger.
void main() {
  Map<String, Object?> person({
    int id = 1,
    String name = 'नवीन कुमार मेघीपुर',
    Object? phone = '+919876543210',
    Object? notes = 'padosi',
    bool isDeleted = false,
  }) =>
      {
        'id': id,
        'name': name,
        'phone': phone,
        'notes': notes,
        'isDeleted': isDeleted,
        'createdAtMs': 1700000000000,
      };

  Map<String, Object?> loan({
    int id = 10,
    int personId = 1,
    Object? direction = 'LEND',
    Object? principal = 50000000,
    Object? startDate = '2017-01-01',
    Object? rateScaled = 20000,
    Object? rateMode = 'MONTHLY_RUPEES',
    Object? interestType = 'SIMPLE',
    Object? compoundingFreq = 'YEARLY',
    bool compoundExemption = false,
    Object? rounding = 'NONE',
    Object? status = 'ACTIVE',
    Object? settledDate,
    bool isDeleted = false,
  }) =>
      {
        'id': id,
        'personId': personId,
        'direction': direction,
        'originalPrincipalPaise': principal,
        'startDate': startDate,
        'rateScaled': rateScaled,
        'rateMode': rateMode,
        'interestType': interestType,
        'compoundingFreq': compoundingFreq,
        'compoundExemption': compoundExemption,
        'rounding': rounding,
        'status': status,
        'settledDate': settledDate,
        'notes': null,
        'isDeleted': isDeleted,
        'createdAtMs': 1700000000001,
      };

  Map<String, Object?> payment({
    int id = 100,
    int loanId = 10,
    Object? date = '2018-01-01',
    Object? amount = 2000000,
    Object? rule = 'INTEREST_FIRST',
    bool isDeleted = false,
  }) =>
      {
        'id': id,
        'personId': 1,
        'loanId': loanId,
        'date': date,
        'amountPaise': amount,
        'allocationRule': rule,
        'note': null,
        'isDeleted': isDeleted,
        'createdAtMs': 1700000000002,
      };

  Map<String, Object?> log({int id = 1000}) => {
        'id': id,
        'timestampMs': 1700000000003,
        'personId': 1,
        'personNameSnapshot': 'नवीन कुमार मेघीपुर',
        'loanId': 10,
        'direction': 'LEND',
        'type': 'PAYMENT_ADDED',
        'amountPaise': 2000000,
        'beforePrincipalPaise': 50000000,
        'beforePendingInterestPaise': 12000000,
        'afterPrincipalPaise': 50000000,
        'afterPendingInterestPaise': 10000000,
        'note': null,
      };

  group('round-trip', () {
    test('encode then decode reproduces every record exactly', () {
      final persons = [person()];
      final loans = [loan()];
      final payments = [payment()];
      final logs = [log()];

      final json = BackupCodec.encode(
        persons: persons,
        loans: loans,
        payments: payments,
        logs: logs,
        exportedAt: DateTime.utc(2026, 1, 1),
      );

      final decoded = BackupCodec.decode(json);
      expect(decoded.persons, persons);
      expect(decoded.loans, loans);
      expect(decoded.payments, payments);
      expect(decoded.logs, logs);
    });

    test('money stays integer paise through the round-trip', () {
      final json = BackupCodec.encode(
        persons: [person()],
        loans: [loan(principal: 123456789)],
        payments: [payment(amount: 123456789)],
        logs: const [],
      );
      final decoded = BackupCodec.decode(json);
      expect(decoded.loans.single['originalPrincipalPaise'], 123456789);
      expect(decoded.payments.single['amountPaise'], 123456789);
    });

    test('Devanagari names survive the round-trip', () {
      final decoded = BackupCodec.decode(
        BackupCodec.encode(
          persons: [person(name: 'राम कुमार सिंह')],
          loans: const [],
          payments: const [],
          logs: const [],
        ),
      );
      expect(decoded.persons.single['name'], 'राम कुमार सिंह');
    });

    test('null optionals are preserved as null, not dropped', () {
      final decoded = BackupCodec.decode(
        BackupCodec.encode(
          persons: [person(phone: null, notes: null)],
          loans: [loan(settledDate: null)],
          payments: const [],
          logs: const [],
        ),
      );
      expect(decoded.persons.single.containsKey('phone'), isTrue);
      expect(decoded.persons.single['phone'], isNull);
      expect(decoded.loans.single['settledDate'], isNull);
    });

    test('a settled loan keeps its settled date', () {
      final decoded = BackupCodec.decode(
        BackupCodec.encode(
          persons: [person()],
          loans: [loan(status: 'SETTLED', settledDate: '2020-06-01')],
          payments: const [],
          logs: const [],
        ),
      );
      expect(decoded.loans.single['status'], 'SETTLED');
      expect(decoded.loans.single['settledDate'], '2020-06-01');
    });

    test('an empty ledger round-trips', () {
      final json = BackupCodec.encode(
        persons: const [],
        loans: const [],
        payments: const [],
        logs: const [],
      );
      final decoded = BackupCodec.decode(json);
      expect(decoded.isEmpty, isTrue);
    });

    test('the document declares its format and version', () {
      final decoded = jsonDecode(
        BackupCodec.encode(
          persons: const [],
          loans: const [],
          payments: const [],
          logs: const [],
        ),
      ) as Map<String, Object?>;
      expect(decoded['format'], backupFormatName);
      expect(decoded['version'], backupSchemaVersion);
      expect(decoded['exportedAtMs'], isA<int>());
    });

    test('soft-deleted rows are preserved so history is not lost', () {
      final decoded = BackupCodec.decode(
        BackupCodec.encode(
          persons: [person(isDeleted: true)],
          loans: [loan(isDeleted: true)],
          payments: [payment(isDeleted: true)],
          logs: [log()],
        ),
      );
      expect(decoded.persons.single['isDeleted'], isTrue);
      expect(decoded.loans.single['isDeleted'], isTrue);
      expect(decoded.payments.single['isDeleted'], isTrue);
      expect(decoded.logs, hasLength(1));
    });
  });

  group('validation rejects bad input', () {
    test('non-JSON text', () {
      expect(
        () => BackupCodec.decode('not json at all'),
        throwsA(isA<BackupFormatException>()),
      );
    });

    test('a JSON array instead of an object', () {
      expect(
        () => BackupCodec.decode('[1, 2, 3]'),
        throwsA(isA<BackupFormatException>()),
      );
    });

    test('a different app\'s backup', () {
      expect(
        () => BackupCodec.decode('{"format":"something-else","version":1}'),
        throwsA(isA<BackupFormatException>()),
      );
    });

    test('a backup from a newer app version', () {
      expect(
        () => BackupCodec.decode(
          '{"format":"byaj-book","version":${backupSchemaVersion + 1}}',
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('newer than this app supports'),
          ),
        ),
      );
    });

    test('a loan pointing at a person that is not in the file', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: const [],
            loans: [loan(personId: 999)],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('unknown person'),
          ),
        ),
      );
    });

    test('a payment pointing at a loan that is not in the file', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: const [],
            payments: [payment(loanId: 42)],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('unknown loan'),
          ),
        ),
      );
    });

    test('a payment dated before its loan starts', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: [loan()],
            payments: [payment(date: '2016-12-31')],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('dated before its loan starts'),
          ),
        ),
      );
    });

    test('an impossible calendar date', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: [loan(startDate: '2023-02-30')],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(isA<BackupFormatException>()),
      );
    });

    test('a malformed date string', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: [loan(startDate: '01/01/2017')],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('YYYY-MM-DD'),
          ),
        ),
      );
    });

    test('an unknown enum code', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: [loan(direction: 'GIVE')],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('unknown value'),
          ),
        ),
      );
    });

    test('a non-positive loan principal', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: [loan(principal: 0)],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('non-positive principal'),
          ),
        ),
      );
    });

    test('a non-positive payment amount', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: [loan()],
            payments: [payment(amount: -100)],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('non-positive amount'),
          ),
        ),
      );
    });

    test('a negative rate', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: [loan(rateScaled: -20000)],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('negative rate'),
          ),
        ),
      );
    });

    test('a blank person name', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person(name: '   ')],
            loans: const [],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('name must not be empty'),
          ),
        ),
      );
    });

    test('a wrong field type names the offending field', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person()],
            loans: [loan(principal: '50000000')],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(
          isA<BackupFormatException>().having(
            (e) => e.message,
            'message',
            contains('10.originalPrincipalPaise'),
          ),
        ),
      );
    });

    test('an empty person name is rejected', () {
      expect(
        () => BackupCodec.decode(
          BackupCodec.encode(
            persons: [person(name: '')],
            loans: const [],
            payments: const [],
            logs: const [],
          ),
        ),
        throwsA(isA<BackupFormatException>()),
      );
    });

    test('all accepted enum codes decode cleanly', () {
      final decoded = BackupCodec.decode(
        BackupCodec.encode(
          persons: [person()],
          loans: [
            loan(
              id: 10,
              direction: 'BORROW',
              rateMode: 'ANNUAL_PERCENT',
              interestType: 'COMPOUND',
              compoundingFreq: 'QUARTERLY',
              rounding: 'RUPEE_10',
              status: 'SETTLED',
              settledDate: '2020-06-01',
            ),
            loan(
              id: 11,
              compoundingFreq: 'HALF_YEARLY',
              rounding: 'RUPEE_1',
            ),
            loan(id: 12, compoundingFreq: 'MONTHLY'),
          ],
          payments: [
            payment(id: 100, rule: 'PRINCIPAL_ONLY'),
            payment(id: 101, rule: 'INTEREST_ONLY'),
          ],
          logs: [
            log(id: 1000),
            {...log(id: 1001), 'type': 'LOAN_SETTLED'},
            {...log(id: 1002), 'type': 'LOAN_REOPENED'},
            {...log(id: 1003), 'type': 'LOAN_DELETED'},
            {...log(id: 1004), 'type': 'PAYMENT_EDITED'},
            {...log(id: 1005), 'type': 'PAYMENT_DELETED'},
            {...log(id: 1006), 'type': 'LOAN_CREATED'},
            {...log(id: 1007), 'type': 'LOAN_EDITED'},
          ],
        ),
      );
      expect(decoded.loans, hasLength(3));
      expect(decoded.payments, hasLength(2));
      expect(decoded.logs, hasLength(8));
    });
  });
}
