import 'package:flutter_test/flutter_test.dart';
import 'package:batoi_logic/main.dart';

void main() {
  testWidgets('Carga inicial de BatoiLogicApp', (WidgetTester tester) async {
    await tester.pumpWidget(const BatoiLogicApp());
    expect(find.textContaining('BatoiLOGIC'), findsOneWidget);
  });
}