import 'dart:convert' show utf8;

import 'package:byaj_book/data/backup/backup_codec.dart';
import 'package:byaj_book/data/backup/backup_service.dart';
import 'package:byaj_book/data/db/app_database.dart';
import 'package:byaj_book/data/export/csv_export.dart';
import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:byaj_book/services/file_share.dart';
import 'package:byaj_book/state/lock_controller.dart';
import 'package:byaj_book/state/providers.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// Settings: language, loan defaults, app lock, backup/restore, export.
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  Future<void> _createBackup(
      BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final service = BackupService(ref.read(databaseProvider));
    try {
      final json = await service.createBackupJson();
      await FileSharer.shareText(
        content: json,
        fileName: BackupService.backupFileName(),
        mimeType: 'application/json',
        subject: l10n.createBackup,
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.backupDone)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
    }
  }

  /// Picks a `.json` backup and returns its decoded contents, or `null` when
  /// the user cancelled or the file is not a valid Byaj Book backup.
  ///
  /// Uses only values captured before the first `await`, so no `BuildContext`
  /// crosses an async gap.
  Future<BackupData?> _pickBackup(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final PlatformFile? picked;
    try {
      picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.restoreFailed)));
      return null;
    }
    if (picked == null) {
      return null;
    }
    try {
      return BackupCodec.decode(utf8.decode(await picked.readAsBytes()));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.restoreFailed)));
      return null;
    }
  }

  Future<void> _restoreBackup(BuildContext context, WidgetRef ref) async {
    final data = await _pickBackup(context, ref);
    if (data == null || !context.mounted) {
      return;
    }
    await _confirmAndRestore(context, ref, data);
  }

  Future<void> _confirmAndRestore(
    BuildContext context,
    WidgetRef ref,
    BackupData data,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final service = BackupService(ref.read(databaseProvider));

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.restoreWarningTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.restoreWarningBody),
            const SizedBox(height: 10),
            Text(
              l10n.restoreSummary(
                data.persons.length,
                data.loans.length,
                data.logs.length,
              ),
              style: ByajTypography.caption,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: ByajColors.borrow),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.restoreBackup),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    try {
      await service.applyRestore(data);
      messenger.showSnackBar(SnackBar(content: Text(l10n.restoreDone)));
      if (navigator.canPop()) {
        navigator.pop();
      }
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.restoreFailed)));
    }
  }

  Future<void> _exportHistoryCsv(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final logs =
        ref.read(logsStreamProvider).valueOrNull ?? const <TransactionLogRow>[];
    try {
      await FileSharer.shareText(
        content: historyCsv(logs),
        fileName: 'byaj-history.csv',
        mimeType: 'text/csv',
        subject: l10n.exportCsv,
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorUnknown)));
    }
  }

  Future<void> _pinDialog(
    BuildContext context,
    WidgetRef ref, {
    required bool changing,
  }) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(lockControllerProvider.notifier);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _PinDialog(
        changing: changing,
        onSubmit: (current, pin) async {
          try {
            if (changing) {
              await controller.changePin(currentPin: current, newPin: pin);
            } else {
              await controller.setPin(pin);
            }
            if (dialogContext.mounted) {
              Navigator.pop(dialogContext);
            }
            messenger.showSnackBar(SnackBar(content: Text(l10n.pinSet)));
          } on LockException {
            messenger
                .showSnackBar(SnackBar(content: Text(l10n.pinMismatch)));
          }
        },
      ),
    );
  }

  Future<void> _removePin(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(lockControllerProvider.notifier);
    final current = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        final input = TextEditingController();
        return AlertDialog(
          title: Text(l10n.removePin),
          content: TextField(
            controller: input,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.currentPin),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, input.text),
              child: Text(l10n.delete),
            ),
          ],
        );
      },
    );
    if (current == null) {
      return;
    }
    try {
      await controller.clearPin(currentPin: current);
      messenger.showSnackBar(SnackBar(content: Text(l10n.pinRemoved)));
    } on LockException {
      messenger.showSnackBar(SnackBar(content: Text(l10n.wrongPin)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsControllerProvider);
    final settingsController = ref.read(settingsControllerProvider.notifier);
    final lockController = ref.read(lockControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabSettings)),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SectionHeader(label: l10n.language),
          LedgerCard(
            child: DropdownButton<String?>(
              value: settings.languageCode,
              isExpanded: true,
              underline: const SizedBox.shrink(),
              items: [
                DropdownMenuItem(value: null, child: Text(l10n.systemDefault)),
                DropdownMenuItem(value: 'en', child: Text(l10n.english)),
                DropdownMenuItem(value: 'hi', child: Text(l10n.hindi)),
              ],
              onChanged: (value) => settingsController.setLanguage(value),
            ),
          ),
          SectionHeader(label: l10n.loanDefaults),
          LedgerCard(
            child: Column(
              children: [
                _EnumRow<RateMode>(
                  label: l10n.rateMode,
                  value: settings.defaultRateMode,
                  items: [
                    (RateMode.monthlyRupees, l10n.monthlyRupees),
                    (RateMode.annualPercent, l10n.annualPercent),
                  ],
                  onChanged: (value) =>
                      settingsController.setDefaults(rateMode: value),
                ),
                _EnumRow<InterestType>(
                  label: l10n.interestType,
                  value: settings.defaultInterestType,
                  items: [
                    (InterestType.simple, l10n.simple),
                    (InterestType.compound, l10n.compound),
                  ],
                  onChanged: (value) =>
                      settingsController.setDefaults(interestType: value),
                ),
                _EnumRow<CompoundingFrequency>(
                  label: l10n.compoundingFreq,
                  value: settings.defaultCompoundingFreq,
                  items: [
                    (CompoundingFrequency.yearly, l10n.yearly),
                    (CompoundingFrequency.halfYearly, l10n.halfYearly),
                    (CompoundingFrequency.quarterly, l10n.quarterly),
                    (CompoundingFrequency.monthly, l10n.monthly),
                  ],
                  onChanged: (value) =>
                      settingsController.setDefaults(compoundingFreq: value),
                ),
                _EnumRow<RoundingMode>(
                  label: l10n.rounding,
                  value: settings.defaultRounding,
                  items: [
                    (RoundingMode.none, l10n.roundingNone),
                    (RoundingMode.rupee1, l10n.roundingRupee1),
                    (RoundingMode.rupee10, l10n.roundingRupee10),
                  ],
                  onChanged: (value) =>
                      settingsController.setDefaults(rounding: value),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: settings.defaultCompoundExemption,
                  title: Text(l10n.compoundExemption),
                  onChanged: (value) => settingsController
                      .setDefaults(compoundExemption: value),
                ),
              ],
            ),
          ),
          SectionHeader(label: l10n.security),
          LedgerCard(
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.pin_outlined),
                  title: Text(l10n.setPin),
                  onTap: () => _pinDialog(context, ref,
                      changing: false),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.lock_open_outlined),
                  title: Text(l10n.removePin),
                  onTap: () => _removePin(context, ref),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.fingerprint),
                  title: Text(l10n.biometricUnlock),
                  trailing: Switch(
                    value: settings.biometricEnabled,
                    onChanged: (value) async {
                      if (value && !await lockController.biometricsAvailable()) {
                        return;
                      }
                      await settingsController.setBiometricEnabled(value);
                    },
                  ),
                ),
              ],
            ),
          ),
          SectionHeader(label: l10n.backupRestore),
          LedgerCard(
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.backup_outlined),
                  title: Text(l10n.createBackup),
                  onTap: () => _createBackup(context, ref),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.restore),
                  title: Text(l10n.restoreBackup),
                  onTap: () => _restoreBackup(context, ref),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.table_view_outlined),
                  title: Text(l10n.exportCsv),
                  onTap: () => _exportHistoryCsv(context, ref),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.wifi_off, size: 16, color: ByajColors.neutral),
              const SizedBox(width: 6),
              Expanded(
                child: Text(l10n.offlineNotice, style: ByajTypography.caption),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(l10n.version('1.0.0'), style: ByajTypography.caption),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _EnumRow<T> extends StatelessWidget {
  const _EnumRow({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<(T, String)> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label, style: ByajTypography.label)),
          DropdownButton<T>(
            value: value,
            underline: const SizedBox.shrink(),
            items: [
              for (final item in items)
                DropdownMenuItem(value: item.$1, child: Text(item.$2)),
            ],
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _PinDialog extends StatefulWidget {
  const _PinDialog({required this.changing, required this.onSubmit});

  final bool changing;
  final Future<void> Function(String current, String pin) onSubmit;

  @override
  State<_PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<_PinDialog> {
  final _current = TextEditingController();
  final _pin = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _current.dispose();
    _pin.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.changing ? l10n.changePin : l10n.setPin),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.changing)
            TextField(
              controller: _current,
              obscureText: true,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l10n.currentPin),
            ),
          TextField(
            controller: _pin,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.newPin),
          ),
          TextField(
            controller: _confirm,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.confirmPin),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (_pin.text != _confirm.text) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(l10n.pinMismatch)));
              return;
            }
            if (!LockController.isValidPin(_pin.text)) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(l10n.pinInvalid)));
              return;
            }
            widget.onSubmit(_current.text, _pin.text);
          },
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
