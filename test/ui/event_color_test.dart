import 'package:byaj_book/domain/enums.dart';
import 'package:byaj_book/ui/theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final palette in [ByajPalette.light, ByajPalette.dark]) {
    test('all history event colors are semantic and legible', () {
      expect(palette.eventColor(LogType.loanCreated), palette.borrow);
      expect(palette.eventColor(LogType.paymentAdded), palette.lend);
      expect(palette.eventColor(LogType.loanSettled), palette.neutral);
      expect(palette.eventColor(LogType.loanEdited), palette.warning);
      expect(palette.eventColor(LogType.paymentEdited), palette.warning);
      expect(palette.eventColor(LogType.loanDeleted), palette.eventColor(LogType.paymentDeleted));
      for (final type in LogType.values) {
        final a = palette.eventColor(type).computeLuminance();
        final b = palette.card.computeLuminance();
        final contrast = (a > b ? a + .05 : b + .05) / (a > b ? b + .05 : a + .05);
        expect(contrast, greaterThanOrEqualTo(4.5), reason: type.name);
      }
    });
  }
}
