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
import 'package:byaj_book/state/security_gate.dart';
import 'package:byaj_book/state/settings_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/pin_field.dart';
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
            style: FilledButton.styleFrom(
              backgroundColor: ByajPalette.of(dialogContext).borrow,
            ),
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

  /// Sets a PIN, or replaces the existing one.
  ///
  /// When a PIN is already configured the old one must be proved first, and a
  /// cancelled or wrong prompt changes nothing.
  Future<void> _setOrChangePin(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(lockControllerProvider.notifier);
    final hadPin = controller.hasPin;

    if (hadPin) {
      final current = await showPinPrompt(
        context,
        title: l10n.enterCurrentPin,
        message: l10n.currentPinRequired,
        label: l10n.currentPin,
      );
      if (!await confirmPin(controller, current)) {
        if (current != null) {
          messenger.showSnackBar(SnackBar(content: Text(l10n.wrongPin)));
        }
        return;
      }
      if (!context.mounted) {
        return;
      }
    }

    final pin = await showNewPinDialog(
      context,
      title: hadPin ? l10n.changePin : l10n.setPin,
    );
    if (pin == null) {
      return;
    }
    await controller.setPin(pin);
    messenger.showSnackBar(SnackBar(content: Text(l10n.pinSet)));
  }

  /// Removes the PIN. Requires the current one, verified on the fourth digit.
  Future<void> _removePin(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(lockControllerProvider.notifier);
    final current = await showPinPrompt(
      context,
      title: l10n.removePin,
      message: l10n.currentPinRequired,
      label: l10n.currentPin,
    );
    if (!await confirmPin(controller, current)) {
      if (current != null) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.wrongPin)));
      }
      return;
    }
    await controller.clearPin(currentPin: current!);
    messenger.showSnackBar(SnackBar(content: Text(l10n.pinRemoved)));
  }

  /// Flips Biometric Unlock.
  ///
  /// Turning it **off** weakens the lock, so it is gated behind the current PIN;
  /// cancelling or mistyping leaves the switch on.
  Future<void> _toggleBiometric(
    BuildContext context,
    WidgetRef ref,
    bool value,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final settingsController = ref.read(settingsControllerProvider.notifier);
    final lockController = ref.read(lockControllerProvider.notifier);

    if (value) {
      if (!await lockController.biometricsAvailable()) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.biometricUnavailable)),
        );
        return;
      }
      await settingsController.setBiometricEnabled(true);
      return;
    }

    final pin = await showPinPrompt(
      context,
      title: l10n.biometricUnlock,
      message: l10n.pinRequiredToDisableBiometric,
      label: l10n.currentPin,
    );
    if (!await confirmPin(lockController, pin)) {
      if (pin != null) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.wrongPin)));
      }
      return;
    }
    await settingsController.setBiometricEnabled(false);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final palette = ByajPalette.of(context);
    final settings = ref.watch(settingsControllerProvider);
    final settingsController = ref.read(settingsControllerProvider.notifier);
    final lockController = ref.read(lockControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabSettings)),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SectionHeader(label: l10n.appearance),
          LedgerCard(
            // Same row widget as the other preferences: instant switch, no
            // restart, and nothing deprecated in the widget API.
            child: _EnumRow<AppThemeMode>(
              label: l10n.theme,
              value: settings.themeMode,
              items: [
                (AppThemeMode.system, l10n.themeSystem),
                (AppThemeMode.light, l10n.themeLight),
                (AppThemeMode.dark, l10n.themeDark),
              ],
              onChanged: (value) {
                if (value != null) {
                  settingsController.setThemeMode(value);
                }
              },
            ),
          ),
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
                  title: Text(
                    lockController.hasPin ? l10n.changePin : l10n.setPin,
                  ),
                  onTap: () => _setOrChangePin(context, ref),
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
                    onChanged: (value) => _toggleBiometric(context, ref, value),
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
              Icon(Icons.wifi_off, size: 16, color: palette.muted),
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
