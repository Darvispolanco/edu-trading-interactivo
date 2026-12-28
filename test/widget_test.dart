import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:edu_trading_interactivo/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows EduTrading home and fictional starting balance', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    expect(find.text('EDUTRADING'), findsOneWidget);
    expect(find.text('$1,000,000.00'), findsOneWidget);
  });

  testWidgets('navigation opens academy and laboratory', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    expect(find.text('Aprende paso a paso'), findsOneWidget);

    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    expect(find.text('Secuencia de práctica: estructura del precio'), findsOneWidget);
  });
}
