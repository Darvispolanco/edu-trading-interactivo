import 'package:flutter_test/flutter_test.dart';
import 'package:edu_trading_interactivo/services/demo_account.dart';

void main() {
  group('DemoAccount', () {
    test('starts with one million fictional dollars and no assets', () {
      expect(DemoAccount.initial.cash, 1000000);
      expect(DemoAccount.initial.btc, 0);
      expect(DemoAccount.initial.trades, isEmpty);
    });

    test('buy deducts value and fee and records average entry', () {
      final result = DemoAccount.initial.execute(
        side: TradeSide.buy,
        quantity: 1,
        price: 100,
        now: DateTime.utc(2026, 1, 1),
      );

      expect(result.cash, closeTo(999899.9, 1e-8));
      expect(result.btc, 1);
      expect(result.averageEntry, closeTo(100.1, 1e-8));
      expect(result.trades, hasLength(1));
      expect(result.trades.first.fee, closeTo(0.1, 1e-9));
    });

    test('sell deducts fee and calculates realized result', () {
      final bought = DemoAccount.initial.execute(
        side: TradeSide.buy,
        quantity: 1,
        price: 100,
      );
      final sold = bought.execute(
        side: TradeSide.sell,
        quantity: 1,
        price: 110,
      );

      expect(sold.btc, 0);
      expect(sold.averageEntry, 0);
      expect(sold.realizedPnl, closeTo(9.79, 1e-9));
      expect(sold.trades, hasLength(2));
    });

    test('rejects selling more BTC than owned', () {
      expect(
        () => DemoAccount.initial.execute(
          side: TradeSide.sell,
          quantity: 0.1,
          price: 100,
        ),
        throwsStateError,
      );
    });

    test('rejects zero or negative quantity and price', () {
      expect(
        () => DemoAccount.initial.execute(
          side: TradeSide.buy,
          quantity: 0,
          price: 100,
        ),
        throwsArgumentError,
      );
      expect(
        () => DemoAccount.initial.execute(
          side: TradeSide.buy,
          quantity: 1,
          price: -1,
        ),
        throwsArgumentError,
      );
    });

    test('rejects a purchase when cash cannot cover fees', () {
      final account = DemoAccount(
        cash: 100,
        btc: 0,
        averageEntry: 0,
        realizedPnl: 0,
        trades: const [],
      );
      expect(
        () => account.execute(side: TradeSide.buy, quantity: 1, price: 100),
        throwsStateError,
      );
    });
  });
}
