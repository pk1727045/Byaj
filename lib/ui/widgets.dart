import 'package:byaj_book/domain/enums.dart';
import 'package:flutter/material.dart';

import 'motion.dart';
import 'theme.dart';

/// Small building blocks shared by every screen.
///
/// The direction badge is defined once so green-up always means "lent" and
/// red-down always means "borrowed" across the whole app.

class MoneyText extends StatelessWidget {
  const MoneyText(
    this.paise, {
    super.key,
    required this.locale,
    this.style,
    this.color,
    this.decimals = true,
  });

  final int paise;
  final String locale;
  final TextStyle? style;
  final Color? color;
  final bool decimals;

  @override
  Widget build(BuildContext context) {
    return AnimatedRupeeText(paise, locale: locale, decimals: decimals,
      style: (style ?? ByajTypography.amount).copyWith(color: color));
  }
}

class DirectionBadge extends StatelessWidget {
  const DirectionBadge({super.key, required this.direction, this.compact = false});

  final LoanDirection direction;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final palette = ByajPalette.of(context);
    final lend = direction == LoanDirection.lend;
    final accent = lend ? palette.lend : palette.borrow;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 8,
        vertical: compact ? 2 : 3,
      ),
      decoration: BoxDecoration(
        color: lend ? palette.lendSurface : palette.borrowSurface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            lend ? Icons.arrow_upward : Icons.arrow_downward,
            size: compact ? 12 : 14,
            color: accent,
          ),
          if (!compact) ...[
            const SizedBox(width: 4),
            Text(
              lend ? 'LEND' : 'BORROW',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: accent,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A label/value row used inside cards and detail screens.
class LabeledValue extends StatelessWidget {
  const LabeledValue({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.emphasize = false,
    this.amountPaise,
    this.locale = 'en',
  });

  final String label;
  final String value;
  final int? amountPaise;
  final String locale;
  final Color? valueColor;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: ByajTypography.label)),
          const SizedBox(width: 12),
          if (amountPaise != null) AnimatedRupeeText(amountPaise!, locale: locale, textAlign: TextAlign.right,
            style: (emphasize ? ByajTypography.amount : ByajTypography.amountSmall).copyWith(color: valueColor))
          else Text(value, textAlign: TextAlign.right,
            style: (emphasize ? ByajTypography.amount : ByajTypography.amountSmall).copyWith(color: valueColor)),
        ],
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.title,
    required this.amountPaise,
    required this.locale,
    required this.accent,
    this.subtitle,
    this.icon,
  });

  final String title;
  final int amountPaise;
  final String locale;
  final Color accent;
  final String? subtitle;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ByajPalette.of(context).card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 14, color: accent),
                const SizedBox(width: 5),
              ],
              Expanded(
                child: Text(
                  title,
                  style: ByajTypography.caption.copyWith(color: accent),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          MoneyText(
            amountPaise,
            locale: locale,
            color: accent,
            style: ByajTypography.amount.copyWith(fontSize: 16),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(subtitle!, style: ByajTypography.caption),
          ],
        ],
      ),
    );
  }
}

/// The card wrapper used for loans and people.
class LedgerCard extends StatelessWidget {
  const LedgerCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(12),
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      // Colour, shape and outline all come from the theme's cardTheme, which is
      // built per brightness - no hardcoded black border here.
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 44,
              color: ByajPalette.of(context).muted,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: ByajTypography.label,
            ),
          ],
        ),
      ),
    );
  }
}

class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 40,
              color: ByajPalette.of(context).borrow,
            ),
            const SizedBox(height: 10),
            Text(message, textAlign: TextAlign.center, style: ByajTypography.label),
          ],
        ),
      ),
    );
  }
}

/// Full-width primary action button.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return MotionPressable(child: SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
        label: Text(label),
      ),
    ));
  }
}


/// Section title used above card groups.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Text(label, style: ByajTypography.title),
    );
  }
}
