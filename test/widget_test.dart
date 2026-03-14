import 'package:flutter_test/flutter_test.dart';
import 'package:imc_calculator/main.dart';

void main() {
  testWidgets('App starts and shows calculator', (WidgetTester tester) async {
    await tester.pumpWidget(const ImcCalculatorApp());
    expect(find.text('BMI Calculator'), findsOneWidget);
    expect(find.text('Calculate your BMI'), findsOneWidget);
  });
}
