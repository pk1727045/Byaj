import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'format.dart';

/// Shared, finite motion tokens. System reduced-motion always wins.
abstract final class ByajMotion {
  static const micro = Duration(milliseconds: 140);
  static const standard = Duration(milliseconds: 240);
  static const emphasis = Duration(milliseconds: 360);
  static const ease = Curves.easeOutCubic;
  static const pop = Curves.easeOutBack;
  static const expressive = Curves.easeInOutCubicEmphasized;
  static bool enabled(BuildContext context) => !MediaQuery.disableAnimationsOf(context);
  static Duration duration(BuildContext context, Duration value) => enabled(context) ? value : Duration.zero;
}

/// Does not own the gesture: child buttons and cards retain their semantics.
class MotionPressable extends StatefulWidget {
  const MotionPressable({super.key, required this.child, this.haptic = false});
  final Widget child;
  final bool haptic;
  @override
  State<MotionPressable> createState() => _MotionPressableState();
}
class _MotionPressableState extends State<MotionPressable> {
  bool down = false;
  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: (_) { setState(() => down = true); if (widget.haptic) HapticFeedback.selectionClick(); },
    onPointerUp: (_) => setState(() => down = false),
    onPointerCancel: (_) => setState(() => down = false),
    child: AnimatedScale(scale: down ? .97 : 1, duration: ByajMotion.duration(context, const Duration(milliseconds: 110)),
      curve: down ? Curves.easeOut : ByajMotion.pop, child: widget.child));
}

/// Intermediate frames are cosmetic; the final amount is always exact paise.
class AnimatedRupeeText extends StatelessWidget {
  const AnimatedRupeeText(this.paise, {super.key, this.style, this.locale = 'en', this.textAlign, this.decimals = true, this.prefix = ''});
  final int paise;
  final TextStyle? style;
  final String locale;
  final TextAlign? textAlign;
  final bool decimals;
  final String prefix;
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: paise.toDouble()), duration: ByajMotion.duration(context, const Duration(milliseconds: 280)),
    curve: ByajMotion.ease,
    builder: (context, value, _) {
      final displayed = value == paise.toDouble() ? paise : value.round();
      return Text('$prefix${formatMoney(displayed, locale: locale, decimals: decimals)}', textAlign: textAlign,
        style: (style ?? DefaultTextStyle.of(context).style).copyWith(fontFeatures: const [FontFeature.tabularFigures()]));
    });
}

class BorderSweepCard extends StatefulWidget {
  const BorderSweepCard({super.key, required this.triggerKey, required this.child});
  final Object? triggerKey;
  final Widget child;
  @override
  State<BorderSweepCard> createState() => _BorderSweepCardState();
}
class _BorderSweepCardState extends State<BorderSweepCard> with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 650));
  @override
  void didChangeDependencies() { super.didChangeDependencies(); if (ByajMotion.enabled(context) && !controller.isAnimating && controller.value == 0) controller.forward(); }
  @override
  void didUpdateWidget(covariant BorderSweepCard oldWidget) { super.didUpdateWidget(oldWidget); if (oldWidget.triggerKey != widget.triggerKey && ByajMotion.enabled(context)) controller.forward(from: 0); }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: controller, child: widget.child,
    builder: (context, child) => CustomPaint(foregroundPainter: _SweepPainter(controller.value, Theme.of(context).colorScheme.primary), child: child));
}
class _SweepPainter extends CustomPainter {
  _SweepPainter(this.value, this.color);
  final double value;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    if (value <= 0 || value >= 1 || size.isEmpty) return;
    final rect = Offset.zero & size;
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 2
      ..shader = SweepGradient(transform: GradientRotation(value * math.pi * 2), colors: [Colors.transparent, color.withValues(alpha: .75), const Color(0xffffd580), Colors.transparent], stops: const [0, .08, .12, .22]).createShader(rect);
    canvas.drawRRect(RRect.fromRectAndRadius(rect.deflate(2), const Radius.circular(14)), paint);
  }
  @override
  bool shouldRepaint(covariant _SweepPainter old) => value != old.value || color != old.color;
}

class StaggeredFadeSlide extends StatelessWidget {
  const StaggeredFadeSlide({super.key, required this.index, required this.child});
  final int index;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    if (index >= 8 || !ByajMotion.enabled(context)) return child;
    return TweenAnimationBuilder<double>(tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 240 + index * 28), curve: ByajMotion.ease, child: child,
      builder: (_, value, child) => Opacity(opacity: value, child: Transform.translate(offset: Offset(0, 12 * (1 - value)), child: child)));
  }
}

/// Replay rotation on a new trigger, or smoothly rotate for a toggle.
class MicroAnimatedIcon extends StatelessWidget {
  const MicroAnimatedIcon({super.key, required this.icon, this.turns = 0, this.duration = ByajMotion.standard});
  final Widget icon;
  final double turns;
  final Duration duration;
  @override
  Widget build(BuildContext context) => AnimatedRotation(turns: turns,
    duration: ByajMotion.duration(context, duration), curve: ByajMotion.ease, child: icon);
}

/// Only mount while work is active. Its ticker is disposed with the widget.
class ByajCanvasLoader extends StatefulWidget {
  const ByajCanvasLoader({super.key, this.size = 32});
  final double size;
  @override
  State<ByajCanvasLoader> createState() => _ByajCanvasLoaderState();
}
class _ByajCanvasLoaderState extends State<ByajCanvasLoader> with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  @override
  void didChangeDependencies() { super.didChangeDependencies(); if (ByajMotion.enabled(context)) { if (!controller.isAnimating && controller.value == 0) controller.forward(); } else { controller.stop(); } }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => SizedBox.square(dimension: widget.size, child: AnimatedBuilder(animation: controller,
    builder: (context, _) => CustomPaint(painter: _RosePainter(controller.value, Theme.of(context).colorScheme.primary))));
}
class _RosePainter extends CustomPainter {
  _RosePainter(this.phase, this.color);
  final double phase;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final radius = size.shortestSide * .43;
    for (var i = 0; i <= 180; i++) {
      final theta = i * math.pi * 2 / 180, r = radius * (.55 + .32 * math.cos(5 * theta));
      final angle = theta + phase * math.pi * 2;
      final p = Offset(size.width / 2 + r * math.cos(angle), size.height / 2 + r * math.sin(angle));
      if (i == 0) { path.moveTo(p.dx, p.dy); } else { path.lineTo(p.dx, p.dy); }
    }
    canvas.drawPath(path, Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 2..strokeCap = StrokeCap.round);
  }
  @override
  bool shouldRepaint(covariant _RosePainter old) => old.phase != phase || old.color != color;
}

class ByajPageRoute<T> extends PageRouteBuilder<T> {
  ByajPageRoute({required WidgetBuilder builder, bool vertical = false}) : super(
    transitionDuration: ByajMotion.standard, reverseTransitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      if (!ByajMotion.enabled(context)) return child;
      final curved = CurvedAnimation(parent: animation, curve: ByajMotion.ease);
      return FadeTransition(opacity: curved, child: AnimatedBuilder(animation: curved, child: child,
        builder: (_, child) => Transform.translate(offset: vertical ? Offset(0, 24 * (1 - curved.value)) : Offset(24 * (1 - curved.value), 0), child: child)));
    });
}

/// Dialogs use a finite transition and preserve normal barrier/back semantics.
Future<T?> showByajDialog<T>({required BuildContext context, required WidgetBuilder builder,
    bool barrierDismissible = true}) {
  final animate = ByajMotion.enabled(context);
  return showGeneralDialog<T>(context: context, barrierDismissible: barrierDismissible,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black54,
    transitionDuration: animate ? ByajMotion.standard : Duration.zero,
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      if (!animate) return child;
      final curved = CurvedAnimation(parent: animation, curve: ByajMotion.ease);
      return FadeTransition(opacity: curved, child: ScaleTransition(
        scale: Tween<double>(begin: .94, end: 1).animate(curved), child: child));
    });
}

Future<T?> showByajSheet<T>({required BuildContext context, required WidgetBuilder builder}) =>
  showModalBottomSheet<T>(context: context, builder: builder,
    sheetAnimationStyle: AnimationStyle(
      duration: ByajMotion.duration(context, ByajMotion.standard),
      reverseDuration: ByajMotion.duration(context, const Duration(milliseconds: 200)),
      curve: ByajMotion.ease, reverseCurve: Curves.easeInCubic));

/// On lock, remove the old unlocked content immediately; only unlock crossfades.
class ByajLockHandoff extends StatelessWidget {
  const ByajLockHandoff({super.key, required this.locked, required this.lockScreen, required this.app});
  final bool locked;
  final Widget lockScreen, app;
  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: ByajMotion.duration(context, const Duration(milliseconds: 220)),
    transitionBuilder: (child, animation) => FadeTransition(opacity: animation,
      child: ScaleTransition(scale: Tween<double>(begin: .97, end: 1).animate(animation), child: child)),
    layoutBuilder: (currentChild, previousChildren) => Stack(alignment: Alignment.center, children: [
      if (!locked) for (final child in previousChildren) IgnorePointer(child: child),
      if (currentChild != null) currentChild,
    ]),
    child: KeyedSubtree(key: ValueKey(locked), child: locked ? lockScreen : app));
}

/// A finite, replayable confirmation that does not delay the action.
class ByajActionFeedback extends StatefulWidget {
  const ByajActionFeedback({super.key, required this.trigger, required this.child});
  final Object trigger;
  final Widget child;
  @override
  State<ByajActionFeedback> createState() => _ByajActionFeedbackState();
}
class _ByajActionFeedbackState extends State<ByajActionFeedback> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))
    ..addStatusListener((status) { if (status == AnimationStatus.completed && mounted) setState(() {}); });
  @override
  void didUpdateWidget(covariant ByajActionFeedback oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trigger != widget.trigger && ByajMotion.enabled(context)) _controller.forward(from: 0);
  }
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: _controller, builder: (context, child) {
    if (!_controller.isAnimating) return widget.child;
    final progress = (_controller.value * 2).clamp(0.0, 1.0);
    return SizedBox.square(dimension: 24, child: CustomPaint(painter: _TickPainter(progress, IconTheme.of(context).color ?? Theme.of(context).colorScheme.primary)));
  });
}
class _TickPainter extends CustomPainter {
  _TickPainter(this.progress, this.color);
  final double progress;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..moveTo(size.width * .18, size.height * .51)..lineTo(size.width * .40, size.height * .72)..lineTo(size.width * .82, size.height * .28);
    final metric = path.computeMetrics().first;
    canvas.drawPath(metric.extractPath(0, metric.length * progress), Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 2.5..strokeCap = StrokeCap.round..strokeJoin = StrokeJoin.round);
  }
  @override
  bool shouldRepaint(covariant _TickPainter old) => old.progress != progress || old.color != color;
}

/// Small expanding section with a consistent disclosure rotation and size curve.
class ByajExpansion extends StatefulWidget {
  const ByajExpansion({super.key, required this.title, this.subtitle, required this.children, this.padding = EdgeInsets.zero});
  final Widget title;
  final Widget? subtitle;
  final List<Widget> children;
  final EdgeInsets padding;
  @override
  State<ByajExpansion> createState() => _ByajExpansionState();
}
class _ByajExpansionState extends State<ByajExpansion> {
  bool _expanded = false;
  @override
  Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [
    ListTile(title: widget.title, subtitle: widget.subtitle,
      trailing: MicroAnimatedIcon(turns: _expanded ? .25 : 0, icon: const Icon(Icons.chevron_right)),
      onTap: () => setState(() => _expanded = !_expanded)),
    ClipRect(child: AnimatedSize(alignment: Alignment.topCenter, duration: ByajMotion.duration(context, ByajMotion.standard),
      curve: ByajMotion.ease, child: _expanded
        ? Padding(padding: widget.padding, child: Column(children: widget.children))
        : const SizedBox(width: double.infinity))),
  ]);
}
