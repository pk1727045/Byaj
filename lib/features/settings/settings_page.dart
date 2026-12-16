import 'package:byaj_book/ui/motion.dart';
import 'dart:convert' show utf8;
import 'dart:typed_data';

import 'package:byaj_book/app_info.dart';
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

import '../../ui/format.dart';
import '../../ui/export_choice.dart';
import '../../ui/pin_field.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

final _exportBusyProvider = StateProvider<bool>((ref) => false);
final _importBusyProvider = StateProvider<bool>((ref) => false);

/// Settings: language, loan defaults, app lock, backup/restore, export.
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  /// Exports the whole book - every table plus the shareable preferences - as
  /// one timestamped JSON file.
  ///
  /// The document is decoded straight back through [BackupCodec] before it is
  /// handed to the share sheet, so an export that would not restore is reported
  /// as a failure here rather than discovered months later on another phone.
  ///
  /// Security: the settings map is passed whole and filtered by the codec's
  /// allow-list, so the PIN and the biometric flag cannot reach the file even by
  /// accident.
  Future<void> _exportData(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final lock = ref.read(lockControllerProvider.notifier);
    final service = BackupService(ref.read(databaseProvider));
    final settings = ref.read(settingsControllerProvider);
    final busy = ref.read(_exportBusyProvider.notifier);
    if (busy.state) return;
    busy.state = true;
    try {
      final choice = await showExportChoice(context, title: l10n.exportBackupPrompt);
      if (choice == null) return;

    // The share sheet backgrounds the app; without this a slow save could
    // outlast the lock grace period and re-lock mid-export.
    lock.beginHandoff();
    try {
      final json = await service.createBackupJson(
        settings: settings.toJson(),
        appVersion: appVersion,
      );
      final verified = BackupCodec.decode(json);
      final fileName = BackupService.backupFileName();
      if (choice == ExportChoice.save) {
        final saved = await FileSharer.saveBytesToDeviceStorage(
          bytes: Uint8List.fromList(utf8.encode(json)), fileName: fileName, mimeType: 'application/json');
        if (!saved) return;
        messenger.showSnackBar(SnackBar(content: Text(l10n.savedPhoneStorage)));
        return;
      }
      await FileSharer.shareText(
        content: json,
        fileName: fileName,
        mimeType: 'application/json',
        subject: l10n.exportData,
      );
      messenger.showSnackBar(
        SnackBar(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.exportDone(fileName)),
              Text(
                l10n.exportSummary(
                  verified.personCount,
                  verified.loanCount,
                  verified.paymentCount,
                  verified.logCount,
                  verified.calculationCount,
                ),
                style: ByajTypography.caption,
              ),
            ],
          ),
        ),
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.exportFailed)));
    } finally {
      lock.endHandoff();
    }
    } finally {
      busy.state = false;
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
    final lock = ref.read(lockControllerProvider.notifier);

    // The document picker backgrounds the app, so the grace period is held open
    // for the whole pick-and-validate trip.
    lock.beginHandoff();
    try {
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
        // The user cancelled. Not an error, so nothing is shown.
        return null;
      }
      try {
        return BackupCodec.decode(utf8.decode(await picked.readAsBytes()));
      } on BackupFormatException catch (error) {
        // A specific reason, so "not JSON", "not ours" and "newer than this
        // app" are not all the same dead end for the user.
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.importFailedReason(error.message))),
        );
        return null;
      } catch (_) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.restoreFailed)));
        return null;
      }
    } finally {
      lock.endHandoff();
    }
  }

  Future<void> _importData(BuildContext context, WidgetRef ref) async {
    final busy = ref.read(_importBusyProvider.notifier);
    if (busy.state) return;
    busy.state = true;
    try {
      final data = await _pickBackup(context, ref);
      if (data == null || !context.mounted) return;
      await _confirmAndRestore(context, ref, data);
    } finally {
      busy.state = false;
    }
  }

  /// Destructive confirmation, then an atomic restore.
  ///
  /// The database swap happens inside one Drift transaction; the preferences are
  /// applied only *after* it commits, so a restore that rolls back cannot leave
  /// the theme or language from a file that was never written.
  Future<void> _confirmAndRestore(
    BuildContext context,
    WidgetRef ref,
    BackupData data,
  ) async {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final service = BackupService(ref.read(databaseProvider));
    final settingsController = ref.read(settingsControllerProvider.notifier);
    final exportedAtMs = data.exportedAtMs;

    final confirmed = await showByajDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.restoreWarningTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (exportedAtMs != null) ...[
              Text(
                l10n.backupCreatedOn(
                  formatTimestamp(
                    DateTime.fromMillisecondsSinceEpoch(
                      exportedAtMs,
                      isUtc: true,
                    ),
                    locale: locale,
                  ),
                ),
                style: ByajTypography.caption,
              ),
              const SizedBox(height: 10),
            ],
            Text(l10n.restoreWarningBody),
            const SizedBox(height: 10),
            Text(
              l10n.restoreSummary(
                data.personCount,
                data.loanCount,
                data.paymentCount,
                data.logCount,
                data.calculationCount,
              ),
              style: ByajTypography.caption,
            ),
            const SizedBox(height: 10),
            Text(l10n.restoreSettingsNote, style: ByajTypography.caption),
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
            child: Text(l10n.importData),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    try {
      // One transaction for every table: an error partway rolls the whole swap
      // back and the existing book is untouched.
      await service.applyRestore(data);
      // Committed. Only now do the preferences from the file become real. A v1
      // backup carries none, and the device's own are left alone.
      final restoredSettings = data.settings;
      if (restoredSettings != null) {
        await settingsController.applyRestoredSettings(restoredSettings);
      }
      // Every screen re-reads from the restored tables without a restart.
      refreshAfterRestore(ref);

      final restored = data.personCount +
          data.loanCount +
          data.paymentCount +
          data.logCount +
          data.calculationCount;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.importDone(restored))),
      );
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
  ///
  /// With no PIN configured there is nothing to prove, so the "enter your
  /// current PIN" dialog is never opened - it would be a prompt the user cannot
  /// answer. The row explains the state instead and leaves them in Settings.
  Future<void> _removePin(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(lockControllerProvider.notifier);

    if (!controller.hasPin) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.noPinSet)));
      return;
    }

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
    final settingsController = ref.read(settingsControllerProvider.notifier);
    await controller.clearPin(currentPin: current!);
    await settingsController.setBiometricEnabled(false);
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
      // Biometrics skip the PIN prompt, so with no PIN there is nothing left to
      // fall back on: turning this on would silently mean "no lock at all".
      if (!lockController.hasPin) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.setPinFirst)));
        return;
      }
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
              leading: AnimatedSwitcher(duration: ByajMotion.duration(context, ByajMotion.standard),
                transitionBuilder: (child, animation) => RotationTransition(
                  turns: Tween<double>(begin: -.15, end: 0).animate(animation),
                  child: ScaleTransition(scale: animation, child: child)),
                child: Icon(switch (settings.themeMode) {
                  AppThemeMode.system => Icons.brightness_auto_outlined,
                  AppThemeMode.light => Icons.light_mode_outlined,
                  AppThemeMode.dark => Icons.dark_mode_outlined,
                }, key: ValueKey(settings.themeMode), size: 20)),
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
                    value: settings.biometricEnabled && lockController.hasPin,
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
                  leading: ref.watch(_exportBusyProvider) ? const ByajCanvasLoader(size: 24) : const Icon(Icons.upload_file_outlined),
                  title: Text(l10n.exportData),
                  subtitle: Text(
                    l10n.exportDataSubtitle,
                    style: ByajTypography.caption,
                  ),
                  onTap: ref.watch(_exportBusyProvider) ? null : () => _exportData(context, ref),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: ref.watch(_importBusyProvider) ? const ByajCanvasLoader(size: 24) : const Icon(Icons.download_outlined),
                  title: Text(l10n.importData),
                  subtitle: Text(
                    l10n.importDataSubtitle,
                    style: ByajTypography.caption,
                  ),
                  onTap: ref.watch(_importBusyProvider) ? null : () => _importData(context, ref),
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
          Text(l10n.version(appVersion), style: ByajTypography.caption),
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
    this.leading,
  });

  final String label;
  final Widget? leading;
  final T value;
  final List<(T, String)> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 8)],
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
