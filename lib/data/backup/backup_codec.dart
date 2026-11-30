/// Versioned JSON backup format, plus strict validation of untrusted input.
///
/// Pure Dart on purpose: restore replaces the entire local ledger, so a corrupt
/// or hostile file must be rejected *before* any write happens. Keeping this
/// free of Drift makes it unit-testable and makes the validation the same code
/// path on every platform.
///
/// Records are plain `Map<String, Object?>` mirrors of the database rows, with
/// money as integer paise, dates as `YYYY-MM-DD` and enums as their wire codes -
/// identical to the on-disk representation, so no conversion can lose precision.
library;

import 'dart:convert';

import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';


const String backupFormatName = 'byaj-book';

/// Bumped whenever the record shape changes. A restore refuses a higher major
/// version rather than guessing.
const int backupSchemaVersion = 1;

class BackupFormatException implements Exception {
  const BackupFormatException(this.message);

  final String message;

  @override
  String toString() => 'BackupFormatException: $message';
}

/// A validated backup, ready to be written to the database.
class BackupData {
  const BackupData({
    required this.persons,
    required this.loans,
    required this.payments,
    required this.logs,
  });

  final List<Map<String, Object?>> persons;
  final List<Map<String, Object?>> loans;
  final List<Map<String, Object?>> payments;
  final List<Map<String, Object?>> logs;

  bool get isEmpty =>
      persons.isEmpty && loans.isEmpty && payments.isEmpty && logs.isEmpty;
}

class BackupCodec {
  const BackupCodec._();

  /// Serializes a snapshot of the whole ledger.
  static String encode({
    required List<Map<String, Object?>> persons,
    required List<Map<String, Object?>> loans,
    required List<Map<String, Object?>> payments,
    required List<Map<String, Object?>> logs,
    DateTime? exportedAt,
  }) {
    final document = <String, Object?>{
      'format': backupFormatName,
      'version': backupSchemaVersion,
      'exportedAtMs': (exportedAt ?? DateTime.now().toUtc()).millisecondsSinceEpoch,
      'persons': persons,
      'loans': loans,
      'payments': payments,
      'logs': logs,
    };
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(document);
  }

  /// Parses and validates a backup file. Throws [BackupFormatException] with a
  /// specific reason on any problem.
  static BackupData decode(String raw) {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException catch (error) {
      throw BackupFormatException('File is not valid JSON: ${error.message}');
    }
    if (decoded is! Map<String, Object?>) {
      throw const BackupFormatException('Top level must be a JSON object');
    }

    final format = decoded['format'];
    if (format != backupFormatName) {
      throw BackupFormatException('Not a Byaj Book backup (format: $format)');
    }

    final version = decoded['version'];
    if (version is! int) {
      throw const BackupFormatException('Missing or invalid "version"');
    }
    if (version > backupSchemaVersion) {
      throw BackupFormatException(
        'Backup version $version is newer than this app supports '
        '($backupSchemaVersion). Update the app before restoring.',
      );
    }

    final persons = _records(decoded, 'persons');
    final loans = _records(decoded, 'loans');
    final payments = _records(decoded, 'payments');
    final logs = _records(decoded, 'logs');

    for (final person in persons) {
      _validatePerson(person);
    }
    final personIds = <int>{for (final person in persons) _int(person, 'id')};

    for (final loan in loans) {
      _validateLoan(loan);
      final personId = _int(loan, 'personId');
      if (!personIds.contains(personId)) {
        throw BackupFormatException(
          'Loan ${_int(loan, 'id')} refers to unknown person $personId',
        );
      }
    }
    final loanStartDates = <int, DateTime>{
      for (final loan in loans) _int(loan, 'id'): parseDateKey(_string(loan, 'startDate')),
    };

    for (final payment in payments) {
      _validatePayment(payment);
      final loanId = _int(payment, 'loanId');
      final start = loanStartDates[loanId];
      if (start == null) {
        throw BackupFormatException(
          'Payment ${_int(payment, 'id')} refers to unknown loan $loanId',
        );
      }
      if (parseDateKey(_string(payment, 'date')).isBefore(start)) {
        throw BackupFormatException(
          'Payment ${_int(payment, 'id')} is dated before its loan starts',
        );
      }
    }

    for (final log in logs) {
      _validateLog(log);
    }

    return BackupData(
      persons: persons,
      loans: loans,
      payments: payments,
      logs: logs,
    );
  }

  // ------------------------------------------------------------ validators

  static List<Map<String, Object?>> _records(
    Map<String, Object?> document,
    String key,
  ) {
    final value = document[key];
    if (value == null) {
      return const [];
    }
    if (value is! List) {
      throw BackupFormatException('"$key" must be an array');
    }
    return [
      for (final entry in value)
        if (entry is Map<String, Object?>)
          entry
        else
          throw BackupFormatException('Every entry in "$key" must be an object'),
    ];
  }

  static void _validatePerson(Map<String, Object?> record) {
    _int(record, 'id');
    if (_string(record, 'name').trim().isEmpty) {
      throw const BackupFormatException('Person name must not be empty');
    }
    _optionalString(record, 'phone');
    _optionalString(record, 'notes');
    _bool(record, 'isDeleted');
    _int(record, 'createdAtMs');
  }

  static void _validateLoan(Map<String, Object?> record) {
    _int(record, 'id');
    _int(record, 'personId');
    _enumCode(record, 'direction', LoanDirection.values);
    final principal = _int(record, 'originalPrincipalPaise');
    if (principal <= 0) {
      throw BackupFormatException(
        'Loan ${_int(record, 'id')} has a non-positive principal',
      );
    }
    _date(record, 'startDate');
    final rate = _int(record, 'rateScaled');
    if (rate < 0) {
      throw BackupFormatException(
        'Loan ${_int(record, 'id')} has a negative rate',
      );
    }
    _enumCode(record, 'rateMode', RateMode.values);
    _enumCode(record, 'interestType', InterestType.values);
    _enumCode(record, 'compoundingFreq', CompoundingFrequency.values);
    _bool(record, 'compoundExemption');
    _enumCode(record, 'rounding', RoundingMode.values);
    _enumCode(record, 'status', LoanStatus.values);
    final settled = _optionalString(record, 'settledDate');
    if (settled != null) {
      _date(record, 'settledDate');
    }
    _optionalString(record, 'notes');
    _bool(record, 'isDeleted');
    _int(record, 'createdAtMs');
  }

  static void _validatePayment(Map<String, Object?> record) {
    _int(record, 'id');
    _int(record, 'loanId');
    _date(record, 'date');
    final amount = _int(record, 'amountPaise');
    if (amount <= 0) {
      throw BackupFormatException(
        'Payment ${_int(record, 'id')} has a non-positive amount',
      );
    }
    _enumCode(record, 'allocationRule', AllocationRule.values);
    _optionalString(record, 'note');
    _bool(record, 'isDeleted');
    _int(record, 'createdAtMs');
  }

  static void _validateLog(Map<String, Object?> record) {
    _optionalInt(record, 'id');
    _int(record, 'timestampMs');
    _int(record, 'personId');
    _string(record, 'personNameSnapshot');
    _int(record, 'loanId');
    _enumCode(record, 'direction', LoanDirection.values);
    _enumCode(record, 'type', LogType.values);
    _int(record, 'amountPaise');
    _int(record, 'beforePrincipalPaise');
    _int(record, 'beforePendingInterestPaise');
    _int(record, 'afterPrincipalPaise');
    _int(record, 'afterPendingInterestPaise');
    _optionalString(record, 'note');
  }

  // ------------------------------------------------------- field accessors

  static String _context(Map<String, Object?> record, String key) =>
      '${record['id'] ?? '?'}.$key';

  static int _int(Map<String, Object?> record, String key) {
    final value = record[key];
    if (value is int) {
      return value;
    }
    throw BackupFormatException(
      'Expected an integer for ${_context(record, key)} but got ${value.runtimeType}',
    );
  }

  static int? _optionalInt(Map<String, Object?> record, String key) {
    final value = record[key];
    if (value == null) {
      return null;
    }
    if (value is int) {
      return value;
    }
    throw BackupFormatException(
      'Expected an integer for ${_context(record, key)} but got ${value.runtimeType}',
    );
  }

  static String _string(Map<String, Object?> record, String key) {
    final value = record[key];
    if (value is String) {
      return value;
    }
    throw BackupFormatException(
      'Expected a string for ${_context(record, key)} but got ${value.runtimeType}',
    );
  }

  static String? _optionalString(Map<String, Object?> record, String key) {
    final value = record[key];
    if (value == null) {
      return null;
    }
    if (value is String) {
      return value;
    }
    throw BackupFormatException(
      'Expected a string for ${_context(record, key)} but got ${value.runtimeType}',
    );
  }

  static bool _bool(Map<String, Object?> record, String key) {
    final value = record[key];
    if (value is bool) {
      return value;
    }
    throw BackupFormatException(
      'Expected true/false for ${_context(record, key)} but got ${value.runtimeType}',
    );
  }

  static void _date(Map<String, Object?> record, String key) {
    final value = _string(record, key);
    try {
      parseDateKey(value);
    } on FormatException {
      throw BackupFormatException(
        '${_context(record, key)} is not a valid YYYY-MM-DD date: "$value"',
      );
    }
  }

  static void _enumCode(
    Map<String, Object?> record,
    String key,
    List<WireCoded> values,
  ) {
    final value = _string(record, key);
    final known = values.any((candidate) => candidate.wireName == value);
    if (!known) {
      throw BackupFormatException(
        '${_context(record, key)} has unknown value "$value"',
      );
    }
  }
}
