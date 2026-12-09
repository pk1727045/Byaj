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
/// Nothing in a backup is ever grouped with display commas: a backup is data,
/// not a screen.
library;

import 'dart:convert';

import 'package:byaj_book/app_info.dart' as app_info;
import 'package:byaj_book/domain/date_utils.dart';
import 'package:byaj_book/domain/enums.dart';


const String backupFormatName = 'byaj-book';

/// Bumped whenever the record shape changes. A restore refuses a higher major
/// version rather than guessing.
///
/// * v1 - persons, loans, payments, logs.
/// * v2 - adds `calculatorHistory` and the non-sensitive `settings` block, plus
///   `appVersion` and a human-readable `exportedAt`. A v1 file still restores:
///   the two new sections are simply absent.
const int backupSchemaVersion = 2;

/// Preference keys a backup may carry.
///
/// An allow-list rather than a deny-list, so a key added to the settings
/// document later is excluded until someone deliberately lists it here. The PIN
/// and the biometric flag are security state, not preferences: they live in the
/// hardware keystore and are never written into a file that leaves the device.
const List<String> backupSettingsKeys = <String>[
  'languageCode',
  'themeMode',
  'defaultRateMode',
  'defaultRounding',
];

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
    this.calculatorHistory = const [],
    this.settings,
    this.version = backupSchemaVersion,
    this.exportedAtMs,
    this.appVersion,
  });

  final List<Map<String, Object?>> persons;
  final List<Map<String, Object?>> loans;
  final List<Map<String, Object?>> payments;
  final List<Map<String, Object?>> logs;
  final List<Map<String, Object?>> calculatorHistory;

  /// Non-sensitive preferences, or `null` for a v1 backup that had none.
  final Map<String, Object?>? settings;

  /// The version the file declared, kept so the UI can explain an old restore.
  final int version;

  final int? exportedAtMs;
  final String? appVersion;

  /// Counts for the confirmation dialog, so the user sees what is about to be
  /// replaced before anything is written.
  int get personCount => persons.length;
  int get loanCount => loans.length;
  int get paymentCount => payments.length;
  int get logCount => logs.length;
  int get calculationCount => calculatorHistory.length;

  bool get isEmpty =>
      persons.isEmpty &&
      loans.isEmpty &&
      payments.isEmpty &&
      logs.isEmpty &&
      calculatorHistory.isEmpty;
}

class BackupCodec {
  const BackupCodec._();

  /// Serializes a snapshot of the whole ledger plus the shareable preferences.
  static String encode({
    required List<Map<String, Object?>> persons,
    required List<Map<String, Object?>> loans,
    required List<Map<String, Object?>> payments,
    required List<Map<String, Object?>> logs,
    List<Map<String, Object?>> calculatorHistory = const [],
    Map<String, Object?>? settings,
    DateTime? exportedAt,
    String? appVersion,
  }) {
    final moment = exportedAt ?? DateTime.now().toUtc();
    final document = <String, Object?>{
      'format': backupFormatName,
      // `version` is what v1 readers look for; `backupVersion` is the name the
      // v2 spec asks for. Both are written so either one finds the truth.
      'version': backupSchemaVersion,
      'backupVersion': backupSchemaVersion,
      'appVersion': appVersion ?? app_info.appVersion,
      'exportedAt': moment.toUtc().toIso8601String(),
      'exportedAtMs': moment.toUtc().millisecondsSinceEpoch,
      'persons': persons,
      'loans': loans,
      'payments': payments,
      'logs': logs,
      'calculatorHistory': calculatorHistory,
      if (settings != null) 'settings': exportableSettings(settings),
    };
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(document);
  }

  /// Strips everything outside [backupSettingsKeys], so a caller can pass a full
  /// settings document and the file still cannot leak the biometric flag.
  static Map<String, Object?> exportableSettings(Map<String, Object?> source) =>
      <String, Object?>{
        for (final key in backupSettingsKeys)
          if (source.containsKey(key)) key: source[key],
      };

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

    final version = _declaredVersion(decoded);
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
    // Optional since v2: a v1 file has no calculator history at all.
    final calculations = _records(decoded, 'calculatorHistory');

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
    final loansById = <int, Map<String, Object?>>{
      for (final loan in loans) _int(loan, 'id'): loan,
    };
    for (final payment in payments) {
      // Earlier backups can be normalized without dropping any records.
      final loanId = _optionalInt(payment, 'loanId');
      final loan = loanId == null ? null : loansById[loanId];
      if (loanId != null && loan == null) {
        throw BackupFormatException('Payment refers to unknown loan $loanId');
      }
      payment['personId'] ??= loan?['personId'];
      _validatePayment(payment);
      final personId = _int(payment, 'personId');
      if (!personIds.contains(personId) ||
          (loan != null && loan['personId'] != personId)) {
        throw BackupFormatException('Payment refers to an invalid person');
      }
      final starts = loans.where((l) => l['personId'] == personId)
          .map((l) => parseDateKey(_string(l, 'startDate'))).toList()..sort();
      if (starts.isNotEmpty && parseDateKey(_string(payment, 'date')).isBefore(starts.first)) {
        throw BackupFormatException('Payment is dated before its loan starts');
      }
    }

    for (final log in logs) {
      _validateLog(log);
    }

    // Calculations stand alone, so they are validated on their own terms.
    final seenCalculationIds = <int>{};
    for (final calculation in calculations) {
      _validateCalculation(calculation);
      if (!seenCalculationIds.add(_int(calculation, 'id'))) {
        throw BackupFormatException(
          'Duplicate calculator history id ${_int(calculation, 'id')}',
        );
      }
    }

    final settings = _validateSettings(decoded);

    return BackupData(
      persons: persons,
      loans: loans,
      payments: payments,
      logs: logs,
      calculatorHistory: calculations,
      settings: settings,
      version: version,
      exportedAtMs: decoded['exportedAtMs'] is int
          ? decoded['exportedAtMs'] as int
          : null,
      appVersion: decoded['appVersion'] is String
          ? decoded['appVersion'] as String
          : null,
    );
  }

  /// `backupVersion` in a v2 file, `version` in a v1 one. Either is accepted and
  /// a missing value is treated as the oldest format.
  static int _declaredVersion(Map<String, Object?> document) {
    for (final key in <String>['backupVersion', 'version']) {
      final value = document[key];
      if (value == null) {
        continue;
      }
      if (value is int) {
        return value;
      }
      throw BackupFormatException('"$key" must be an integer');
    }
    throw const BackupFormatException(
      'Missing "backupVersion" (or "version" in an older file)',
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

  /// Validates the optional `settings` block and returns only the keys this app
  /// will actually apply. Returns `null` when the file has none (a v1 backup),
  /// which the caller must read as "leave my preferences alone".
  static Map<String, Object?>? _validateSettings(Map<String, Object?> document) {
    final value = document['settings'];
    if (value == null) {
      return null;
    }
    if (value is! Map<String, Object?>) {
      throw const BackupFormatException('"settings" must be an object');
    }

    final language = value['languageCode'];
    if (language != null) {
      if (language is! String || language.trim().isEmpty) {
        throw const BackupFormatException(
          'settings.languageCode must be a non-empty string or null',
        );
      }
    }

    final themeMode = value['themeMode'];
    if (themeMode != null) {
      if (themeMode is! String ||
          !AppThemeModeCodes.all.contains(themeMode)) {
        throw BackupFormatException(
          'settings.themeMode has unknown value "$themeMode"',
        );
      }
    }

    final rateMode = value['defaultRateMode'];
    if (rateMode != null) {
      _enumCode(value, 'defaultRateMode', RateMode.values);
    }
    final rounding = value['defaultRounding'];
    if (rounding != null) {
      _enumCode(value, 'defaultRounding', RoundingMode.values);
    }

    return exportableSettings(value);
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
    _int(record, 'personId');
    _optionalInt(record, 'loanId');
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
    if (_optionalString(record, 'eventDate') != null) {
      _date(record, 'eventDate');
    }
    _int(record, 'personId');
    _string(record, 'personNameSnapshot');
    _int(record, 'loanId');
    _optionalInt(record, 'paymentId');
    _enumCode(record, 'direction', LoanDirection.values);
    _enumCode(record, 'type', LogType.values);
    _int(record, 'amountPaise');
    _int(record, 'beforePrincipalPaise');
    _int(record, 'beforePendingInterestPaise');
    _int(record, 'afterPrincipalPaise');
    _int(record, 'afterPendingInterestPaise');
    _optionalString(record, 'note');
  }

  static void _validateCalculation(Map<String, Object?> record) {
    _int(record, 'id');
    _int(record, 'createdAtMs');
    final principal = _int(record, 'principalPaise');
    if (principal <= 0) {
      throw BackupFormatException(
        'Calculation ${_int(record, 'id')} has a non-positive principal',
      );
    }
    final rate = _int(record, 'rateScaled');
    if (rate < 0) {
      throw BackupFormatException(
        'Calculation ${_int(record, 'id')} has a negative rate',
      );
    }
    _enumCode(record, 'rateMode', RateMode.values);
    final given = _date(record, 'givenDate');
    final returned = _date(record, 'returnDate');
    if (returned.isBefore(given)) {
      throw BackupFormatException(
        'Calculation ${_int(record, 'id')} returns before it was given',
      );
    }
    if (_int(record, 'durationYears') < 0 ||
        _int(record, 'durationMonths') < 0 ||
        _int(record, 'durationDays') < 0) {
      throw BackupFormatException(
        'Calculation ${_int(record, 'id')} has a negative duration',
      );
    }
    if (_int(record, 'interestPaise') < 0) {
      throw BackupFormatException(
        'Calculation ${_int(record, 'id')} has negative interest',
      );
    }
    _int(record, 'totalPaise');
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

  /// Reads a `YYYY-MM-DD` date, both validating it and returning it so callers
  /// that compare dates do not parse twice.
  static DateTime _date(Map<String, Object?> record, String key) {
    final value = _string(record, key);
    try {
      return parseDateKey(value);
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

/// The theme mode wire codes a backup may carry.
///
/// Declared here rather than imported from the settings controller so this file
/// stays free of Flutter: it is the only backup code a plain `dart test` run
/// can exercise.
class AppThemeModeCodes {
  const AppThemeModeCodes._();

  static const Set<String> all = <String>{'SYSTEM', 'LIGHT', 'DARK'};
}
