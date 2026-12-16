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
}
