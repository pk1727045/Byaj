import 'package:byaj_book/ui/motion.dart';
import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

enum ExportChoice { whatsapp, save, share }

/// Shared, vertically stacked chooser for statements and backups.
Future<ExportChoice?> showExportChoice(BuildContext context, {
  required String title,
  String? detail,
  bool whatsapp = false,
}) {
  final l10n = AppLocalizations.of(context);
  return showByajDialog<ExportChoice>(context: context, builder: (dialogContext) => AlertDialog(
    title: Text(title),
    content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (detail != null) ...[Text(detail), const SizedBox(height: 12)],
      if (whatsapp) ListTile(
        leading: const Icon(Icons.chat_outlined), title: Text(l10n.shareWhatsapp),
        onTap: () => Navigator.pop(dialogContext, ExportChoice.whatsapp)),
      ListTile(leading: const Icon(Icons.save_alt), title: Text(l10n.savePhoneStorage),
        onTap: () => Navigator.pop(dialogContext, ExportChoice.save)),
      ListTile(leading: const Icon(Icons.share_outlined), title: Text(l10n.shareAnywhere),
        onTap: () => Navigator.pop(dialogContext, ExportChoice.share)),
    ])),
    actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(l10n.cancel))],
  ));
}
