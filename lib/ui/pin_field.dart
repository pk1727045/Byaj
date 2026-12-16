/// Strict 4-digit PIN entry, shared by the lock screen and every Settings gate.
///
/// One widget so the rule "a PIN is exactly four numeric digits" cannot drift
/// between screens: digits-only filtering, a hard length limit, a numeric
/// keyboard and obscured input are all fixed here, and [PinField.onComplete]
/// fires on the fourth digit so no screen needs a submit button.
library;

import 'package:byaj_book/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'theme.dart';
import 'motion.dart';
import 'dart:math' as math;

class PinField extends StatefulWidget {
  const PinField({
    super.key,
    this.controller,
    this.focusNode,
    required this.label,
    this.errorText,
    this.autofocus = false,
    this.enabled = true,
    this.onComplete,
    this.onChanged,
  });

  /// A PIN is exactly this many digits.
  static const int length = 4;

  /// The input formatters every PIN field must use.
  // Not `const`: `digitsOnly` is a static final and the length formatter's
  // constructor is not const.
  static List<TextInputFormatter> formatters() => [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(length),
      ];

  /// True only for exactly [length] numeric digits.
  static bool isValid(String pin) =>
      pin.length == length && int.tryParse(pin) != null;

  /// Optional external controller, for callers that need to clear the field
  /// after a wrong PIN. Created and disposed internally when omitted.
  final TextEditingController? controller;

  final FocusNode? focusNode;
  final String label;
  final String? errorText;
  final bool autofocus;
  final bool enabled;

  /// Called with the whole PIN as soon as the fourth digit lands.
  final ValueChanged<String>? onComplete;

  final ValueChanged<String>? onChanged;

  @override
  State<PinField> createState() => _PinFieldState();
}

class _PinFieldState extends State<PinField> {
  TextEditingController? _ownedController;
  int _errorSequence = 0;
  @override
  void didUpdateWidget(covariant PinField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.errorText != null && widget.errorText != oldWidget.errorText) _errorSequence++;
  }

  TextEditingController get _controller =>
      widget.controller ?? (_ownedController ??= TextEditingController());

  @override
  void dispose() {
    _ownedController?.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    widget.onChanged?.call(value);
    if (value.length == PinField.length) {
      widget.onComplete?.call(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(key: ValueKey(_errorSequence), tween: Tween(begin: 0, end: 1),
      duration: ByajMotion.duration(context, _errorSequence == 0 ? Duration.zero : ByajMotion.emphasis),
      builder: (context, t, child) => Transform.translate(
        offset: Offset(12 * math.sin(t * math.pi * 6) * (1 - t), 0), child: child),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        AnimatedBuilder(animation: _controller, builder: (context, _) => Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [for (var i = 0; i < PinField.length; i++) Padding(padding: const EdgeInsets.all(5),
            child: AnimatedScale(scale: _controller.text.length > i ? 1 : .6,
              duration: ByajMotion.duration(context, ByajMotion.standard), curve: ByajMotion.pop,
              child: AnimatedContainer(duration: ByajMotion.duration(context, ByajMotion.micro),
                width: 10, height: 10, decoration: BoxDecoration(shape: BoxShape.circle,
                  color: _controller.text.length > i ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline))))])),
        TextField(
      controller: _controller,
      focusNode: widget.focusNode,
      enabled: widget.enabled,
      autofocus: widget.autofocus,
      obscureText: true,
      obscuringCharacter: '\u2022',
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: PinField.length,
      inputFormatters: PinField.formatters(),
      decoration: InputDecoration(
        labelText: widget.label,
        errorText: widget.errorText,
        counterText: '',
      ),
      style: ByajTypography.amount,
      onChanged: _onChanged,
    )]));
  }
}

/// Asks for an existing PIN and closes as soon as four digits are in.
///
/// Returns `null` when the user cancels, which callers must treat as "do
/// nothing" - never as success.
Future<String?> showPinPrompt(
  BuildContext context, {
  required String title,
  String? message,
  String? label,
}) {
  return showDialog<String>(
    context: context,
    builder: (dialogContext) => _PinPromptDialog(
      title: title,
      message: message,
      label: label,
    ),
  );
}

class _PinPromptDialog extends StatelessWidget {
  const _PinPromptDialog({required this.title, this.message, this.label});

  final String title;
  final String? message;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (message != null) ...[
            Text(message!, style: ByajTypography.label),
            const SizedBox(height: 14),
          ],
          SizedBox(
            width: 180,
            child: PinField(
              autofocus: true,
              label: label ?? l10n.enterPin,
              onComplete: (pin) => Navigator.pop(context, pin),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}

/// New PIN + confirmation. Pops with the agreed PIN, or `null` on cancel.
///
/// Unlike [showPinPrompt] this cannot close on the fourth digit - there are two
/// fields - so it moves the focus forward instead and validates on Save.
Future<String?> showNewPinDialog(
  BuildContext context, {
  required String title,
}) {
  return showDialog<String>(
    context: context,
    builder: (dialogContext) => _NewPinDialog(title: title),
  );
}

class _NewPinDialog extends StatefulWidget {
  const _NewPinDialog({required this.title});

  final String title;

  @override
  State<_NewPinDialog> createState() => _NewPinDialogState();
}

class _NewPinDialogState extends State<_NewPinDialog> {
  final _pin = TextEditingController();
  final _confirm = TextEditingController();
  final _confirmFocus = FocusNode();
  String? _error;

  @override
  void dispose() {
    _pin.dispose();
    _confirm.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = AppLocalizations.of(context);
    if (!PinField.isValid(_pin.text) || !PinField.isValid(_confirm.text)) {
      setState(() => _error = l10n.pinInvalid);
      return;
    }
    if (_pin.text != _confirm.text) {
      setState(() => _error = l10n.pinMismatch);
      return;
    }
    Navigator.pop(context, _pin.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 180,
            child: PinField(
              autofocus: true,
              controller: _pin,
              label: l10n.newPin,
              errorText: _error,
              onComplete: (_) => _confirmFocus.requestFocus(),
              onChanged: (_) {
                if (_error != null) {
                  setState(() => _error = null);
                }
              },
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 180,
            child: PinField(
              focusNode: _confirmFocus,
              controller: _confirm,
              label: l10n.confirmPin,
              onComplete: (_) => _save(),
              onChanged: (_) {
                if (_error != null) {
                  setState(() => _error = null);
                }
              },
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _save,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
