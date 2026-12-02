import 'dart:convert';

import 'package:byaj_book/app_info.dart';
import 'package:byaj_book/data/backup/backup_codec.dart';
import 'package:byaj_book/data/backup/backup_service.dart';
import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/repositories/ledger_repository.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/domain/interest.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Export/Import must round-trip the whole book, and must never half-apply.
///
/// These tests run against two real SQLite databases: one is exported, the other
/// is wiped and rebuilt from that export, and then every table - including
/// calculator history and the non-sensitive settings - is compared row for row.
/// The rollback tests are the reason this file uses a real database at all: the
/// guarantee is that a file which cannot be restored leaves the existing book
/// exactly as it was.
/// The as-of date every loan in these tests is computed at.
final DateTime _today = DateTime.utc(2024, 1, 1);

void main() {
  AppDatabase? sourceDb;
  AppDatabase? targetDb;

  setUp(() async {
    final opened = _tryOpen();
    final second = _tryOpen();
    if (opened == null || second == null) {
      markTestSkipped('libsqlite3 is not available on this host');
      return;
    }
    sourceDb = opened;
    targetDb = second;
    await _seed(LedgerRepository(opened));
    // The target holds a different, smaller book, so a restore that silently
    // merged instead of replacing would be caught.
    await _seed(LedgerRepository(second), name: 'Someone Else', scale: 3);
  });

  tearDown(() async {
    await sourceDb?.close();
    await targetDb?.close();
  });

  test('a full export round-trips every table', () async {
    final service = BackupService(sourceDb!);
    final json = await service.createBackupJson(
      exportedAt: DateTime.utc(2024, 3, 4, 5, 6, 7),
      settings: const {
        'languageCode': 'hi',
        'themeMode': 'DARK',
        'defaultRateMode': 'MONTHLY_RUPEES',
        'defaultRounding': 'RUPEE_10',
      },
      appVersion: appVersion,
    );

    final data = BackupCodec.decode(json);
    expect(data.version, 2);
    expect(data.personCount, 1);
    expect(data.loanCount, 1);
    expect(data.paymentCount, 1);
    expect(data.logCount, 2, reason: 'LOAN_CREATED + PAYMENT_ADDED');
    expect(data.logs.singleWhere((row) => row['type'] == 'PAYMENT_ADDED')['paymentId'], 1);
    expect(data.calculationCount, 2);

    await BackupService(targetDb!).applyRestore(data);

    expect(await _table(targetDb!, 'persons'), await _table(sourceDb!, 'persons'));
    expect(await _table(targetDb!, 'loans'), await _table(sourceDb!, 'loans'));
    expect(
      await _table(targetDb!, 'payments'),
      await _table(sourceDb!, 'payments'),
    );
    expect(await _table(targetDb!, 'logs'), await _table(sourceDb!, 'logs'));
    expect(
      await _table(targetDb!, 'calculatorHistory'),
      await _table(sourceDb!, 'calculatorHistory'),
    );

    // IDs survived, so foreign keys still point where they did.
    final loan = (await targetDb!.select(targetDb!.loans).get()).single;
    expect(loan.id, 1);
    expect(loan.personId, 1);
    final payment = (await targetDb!.select(targetDb!.payments).get()).single;
    expect(payment.loanId, loan.id);

    // And the restored book still computes the same balances.
    final snapshot = await LedgerRepository(targetDb!)
        .snapshotForLoan(loan, today: _today);
    expect(snapshot.principalPaise, 50000000);
    expect(snapshot.totalPaidPaise, 2000000);
  });

  test('the backup document carries version, timestamp and app version',
      () async {
    final json = await BackupService(sourceDb!).createBackupJson(
      exportedAt: DateTime.utc(2024, 3, 4, 5, 6, 7),
      appVersion: appVersion,
    );
    final document = jsonDecode(json) as Map<String, Object?>;

    expect(document['format'], 'byaj-book');
    expect(document['backupVersion'], 2);
    expect(document['version'], 2, reason: 'v1 readers look for this key');
    expect(document['appVersion'], appVersion);
    expect(document['exportedAt'], '2024-03-04T05:06:07.000Z');
    expect(
      document['exportedAtMs'],
      DateTime.utc(2024, 3, 4, 5, 6, 7).millisecondsSinceEpoch,
    );
    expect(document['calculatorHistory'], isA<List>());
  });

  test('no amount in the file is grouped with display commas', () async {
    final json = await BackupService(sourceDb!).createBackupJson();

    // ₹5,00,000 principal and ₹20,000 payment, stored as plain integer paise.
    expect(json, contains('"originalPrincipalPaise": 50000000,'));
    expect(json, contains('"amountPaise": 2000000,'));
    expect(json, isNot(contains('50,00,000')));
    expect(json, isNot(contains('20,000')));
  });

  group('security', () {
    test('the biometric flag never reaches the file', () async {
      final json = await BackupService(sourceDb!).createBackupJson(
        settings: const {
          'languageCode': null,
          'themeMode': 'LIGHT',
          'defaultRateMode': 'ANNUAL_PERCENT',
          'defaultRounding': 'NONE',
          // A full settings document, passed whole on purpose.
          'biometricEnabled': true,
        },
      );
      final document = jsonDecode(json) as Map<String, Object?>;
      final settings = document['settings']! as Map<String, Object?>;

      expect(settings.containsKey('biometricEnabled'), isFalse);
      expect(json, isNot(contains('biometric')));
      expect(settings['languageCode'], isNull, reason: 'null means "system"');
      expect(settings['themeMode'], 'LIGHT');
    });

    test('a restored file cannot switch biometric unlock on', () async {
      // Even a hand-edited file that forces the key in is filtered on the way
      // back out, so the settings controller is never asked to apply it.
      final data = BackupCodec.decode(
        jsonEncode({
          'format': 'byaj-book',
          'backupVersion': 2,
          'persons': [],
          'loans': [],
          'payments': [],
          'logs': [],
          'settings': {'biometricEnabled': true, 'themeMode': 'DARK'},
        }),
      );

      expect(data.settings!.containsKey('biometricEnabled'), isFalse);
      expect(data.settings!['themeMode'], 'DARK');
    });
  });

  group('older files', () {
    test('a v1 backup without the new sections still restores', () async {
      final source = await BackupService(sourceDb!).createBackupJson();
      final document = jsonDecode(source) as Map<String, Object?>;
      document
        ..remove('calculatorHistory')
        ..remove('settings')
        ..remove('appVersion')
        ..remove('exportedAt')
        ..['backupVersion'] = 1
        ..['version'] = 1;

      final data = BackupCodec.decode(jsonEncode(document));
      expect(data.version, 1);
      expect(data.calculatorHistory, isEmpty);
      expect(data.settings, isNull, reason: 'the device keeps its own prefs');

      await BackupService(targetDb!).applyRestore(data);
      expect(
        (await targetDb!.select(targetDb!.persons).get()).single.name,
        'Ramesh Yadav',
      );
      expect(await targetDb!.select(targetDb!.calculatorHistory).get(), isEmpty);
    });

    test('a backup from a newer app is refused', () {
      expect(
        () => BackupCodec.decode(
          jsonEncode({'format': 'byaj-book', 'backupVersion': 99}),
        ),
        throwsA(isA<BackupFormatException>()),
      );
    });
  });

  group('a bad file changes nothing', () {
    test('corrupt JSON is rejected before the database is touched', () async {
      final before = await _table(targetDb!, 'persons');

      await expectLater(
        BackupService(targetDb!).restoreFromJson('{ not json'),
        throwsA(isA<BackupFormatException>()),
      );

      expect(await _table(targetDb!, 'persons'), before);
    });

    test('a payment pointing at an unknown loan is rejected', () async {
      final json = await BackupService(sourceDb!).createBackupJson();
      final document = jsonDecode(json) as Map<String, Object?>;
      final payment = (document['payments'] as List).first as Map;
      payment['loanId'] = 999;

      final before = await _table(targetDb!, 'loans');
      // `restoreFromJson` is async, so the rejection has to be awaited rather
      // than handed to a synchronous `expect`.
      await expectLater(
        BackupService(targetDb!).restoreFromJson(jsonEncode(document)),
        throwsA(isA<BackupFormatException>()),
      );
      expect(await _table(targetDb!, 'loans'), before);
    });

    test('a failure halfway through the insert rolls the whole restore back',
        () async {
      // Two people sharing an id passes validation and fails on the primary key
      // mid-insert. The transaction is what keeps the original book.
      final json = await BackupService(sourceDb!).createBackupJson();
      final document = jsonDecode(json) as Map<String, Object?>;
      final persons = document['persons'] as List;
      persons.add(Map<String, Object?>.from(persons.first as Map));

      final beforePersons = await _table(targetDb!, 'persons');
      final beforeLoans = await _table(targetDb!, 'loans');

      await expectLater(
        BackupService(targetDb!)
            .applyRestore(BackupCodec.decode(jsonEncode(document))),
        throwsA(anything),
      );

      expect(await _table(targetDb!, 'persons'), beforePersons);
      expect(await _table(targetDb!, 'loans'), beforeLoans);
      expect(
        (await targetDb!.select(targetDb!.persons).get()).single.name,
        'Someone Else',
        reason: 'the restore rolled back, so the old book is still there',
      );
    });
  });

  test('the export filename carries a timestamp to the second', () {
    final name = BackupService.backupFileName(
      at: DateTime(2026, 11, 30, 14, 25, 30),
    );
    expect(name, 'byaj_book_backup_20261130_142530.json');
    expect(name, matches(RegExp(r'^byaj_book_backup_\d{8}_\d{6}\.json$')));
  });
}

Future<void> _seed(
  LedgerRepository repository, {
  String name = 'Ramesh Yadav',
  int scale = 1,
}) async {
  final person = await repository.createPerson(name: name);
  final loan = await repository.createLoan(
    personId: person.id,
    direction: LoanDirection.lend,
    originalPrincipalPaise: 50000000 * scale, // ₹5,00,000 x scale
    startDate: DateTime.utc(2023, 1, 1),
    interest: const InterestSpec(rateScaled: 20000),
    rounding: RoundingMode.none,
    today: _today,
  );
  await repository.addPayment(
    loanId: loan.id,
    date: DateTime.utc(2023, 6, 1),
    amountPaise: 2000000 * scale, // ₹20,000 x scale
    today: _today,
  );
  await repository.saveCalculation(
    principalPaise: 12000000,
    rateScaled: 20000,
    rateMode: RateMode.monthlyRupees,
    givenDate: DateTime.utc(2023, 1, 1),
    returnDate: DateTime.utc(2024, 1, 1),
    durationYears: 1,
    durationMonths: 0,
    durationDays: 0,
    interestPaise: 2880000,
    totalPaise: 14880000,
    now: DateTime.utc(2024, 1, 2),
  );
  await repository.saveCalculation(
    principalPaise: 9000000,
    rateScaled: 15000,
    rateMode: RateMode.annualPercent,
    givenDate: DateTime.utc(2023, 2, 1),
    returnDate: DateTime.utc(2023, 8, 1),
    durationYears: 0,
    durationMonths: 6,
    durationDays: 0,
    interestPaise: 675000,
    totalPaise: 9675000,
    now: DateTime.utc(2024, 1, 3),
  );
}

/// Every row of a table as plain data, so two databases can be compared directly.
Future<List<Map<String, Object?>>> _table(AppDatabase db, String which) async {
  switch (which) {
    case 'persons':
      return [
        for (final row in await db.select(db.persons).get()) row.toJson(),
      ];
    case 'loans':
      return [
        for (final row in await db.select(db.loans).get()) row.toJson(),
      ];
    case 'payments':
      return [
        for (final row in await db.select(db.payments).get()) row.toJson(),
      ];
    case 'logs':
      final logs = (db.select(db.transactionLogs)
            ..orderBy([(t) => OrderingTerm.asc(t.id)]))
          .get();
      return [for (final row in await logs) row.toJson()];
    case 'calculatorHistory':
      final calcs = (db.select(db.calculatorHistory)
            ..orderBy([(t) => OrderingTerm.asc(t.id)]))
          .get();
      return [for (final row in await calcs) row.toJson()];
    default:
      throw ArgumentError('unknown table $which');
  }
}

AppDatabase? _tryOpen() {
  try {
    return AppDatabase.forTesting(NativeDatabase.memory());
  } catch (_) {
    return null;
  }
}
