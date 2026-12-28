import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:edu_trading_interactivo/main.dart';
import 'package:edu_trading_interactivo/services/demo_account.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows EduTrading home and demo balance', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    expect(find.text('EDUTRADING'), findsOneWidget);
    expect(find.textContaining('1,000,000'), findsOneWidget);
  });

  test('buy and sell calculate cash, fees and realized result', () {
    final bought = DemoAccount.initial.execute(
      side: TradeSide.buy,
      quantity: 0.1,
      price: 50000,
      now: DateTime.utc(2026, 1, 1),
    );
    expect(bought.btc, closeTo(0.1, 1e-10));
    expect(bought.cash, closeTo(994995, 1e-6));
    expect(bought.averageEntry, closeTo(50050, 1e-6));

    final sold = bought.execute(
      side: TradeSide.sell,
      quantity: 0.05,
      price: 51000,
      now: DateTime.utc(2026, 1, 2),
    );
    expect(sold.btc, closeTo(0.05, 1e-10));
    expect(sold.cash, closeTo(997542.45, 1e-6));
    expect(sold.realizedPnl, closeTo(44.95, 1e-6));
    expect(sold.trades, hasLength(2));
  });

  test('rejects overselling and purchases beyond virtual cash', () {
    expect(
      () => DemoAccount.initial.execute(side: TradeSide.sell, quantity: 0.01, price: 50000),
      throwsStateError,
    );
    expect(
      () => DemoAccount.initial.execute(side: TradeSide.buy, quantity: 100, price: 50000),
      throwsStateError,
    );
  });
}
