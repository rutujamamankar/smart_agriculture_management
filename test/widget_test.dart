import 'package:flutter_test/flutter_test.dart';
import 'package:smart_agriculture_management/app.dart';
void main() {
  testWidgets(
    'AgriNova app loads',
        (tester) async {
      await tester.pumpWidget(
        const AgriNovaApp(),
      );
      expect(
        find.text('AgriNova'),
        findsWidgets,
      );
    },
  );
}