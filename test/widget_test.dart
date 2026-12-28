import 'package:flutter_test/flutter_test.dart';
import 'package:edu_trading_interactivo/main.dart';

void main() {
  testWidgets('shows EduTrading home and demo balance', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    expect(find.text('EDUTRADING'), findsOneWidget);
    expect(find.text('1,000,000.00 USD'), findsOneWidget);
  });
}
