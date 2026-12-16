import 'package:byaj_book/ui/motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('rupee counter finishes with exact Indian grouping', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: AnimatedRupeeText(19886667))));
    await tester.pumpAndSettle();
    expect(find.text('₹1,98,866.67'), findsOneWidget);
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: AnimatedRupeeText(50000025))));
    await tester.pumpAndSettle();
    expect(find.text('₹5,00,000.25'), findsOneWidget);
  });

  testWidgets('reduced motion is respected and loader disposes', (tester) async {
    var enabled = true;
    await tester.pumpWidget(MaterialApp(home: MediaQuery(
      data: const MediaQueryData(disableAnimations: true), child: Builder(builder: (context) {
        enabled = ByajMotion.enabled(context);
        return const Scaffold(body: ByajCanvasLoader());
      }))));
    expect(enabled, isFalse);
    await tester.pumpAndSettle();
    expect(find.byType(ByajCanvasLoader), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('active loader disposes its ticker', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ByajCanvasLoader()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
  testWidgets('dialog and lock handoff finish and hide unlocked content immediately', (tester) async {
    var locked = false;
    late StateSetter update;
    await tester.pumpWidget(MaterialApp(home: StatefulBuilder(builder: (context, setState) {
      update = setState;
      return ByajLockHandoff(locked: locked,
        lockScreen: const Scaffold(body: Text('LOCKED')),
        app: Scaffold(body: Builder(builder: (context) => TextButton(
          onPressed: () => showByajDialog<void>(context: context,
            builder: (_) => const AlertDialog(title: Text('Confirm'))), child: const Text('Open')))));
    })));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    update(() => locked = true);
    await tester.pump();
    expect(find.text('Open'), findsNothing);
    expect(find.text('LOCKED'), findsOneWidget);
    update(() => locked = false);
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('disclosure and feedback complete at narrow width', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var trigger = 0;
    late StateSetter update;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: StatefulBuilder(builder: (context, setState) {
      update = setState;
      return Column(children: [
        ByajActionFeedback(trigger: trigger, child: const Icon(Icons.refresh)),
        const ByajExpansion(title: Text('Year 2026'), children: [Text('Monthly details')]),
      ]);
    }))));
    await tester.tap(find.text('Year 2026'));
    await tester.pumpAndSettle();
    expect(find.text('Monthly details'), findsOneWidget);
    await tester.tap(find.text('Year 2026'));
    await tester.pumpAndSettle();
    expect(find.text('Monthly details'), findsNothing);
    update(() => trigger++);
    await tester.pump();
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.refresh), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

}
