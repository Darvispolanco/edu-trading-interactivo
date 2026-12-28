import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

enum TradeSide { buy, sell }

class DemoTrade {
  const DemoTrade({
    required this.id,
    required this.side,
    required this.quantity,
    required this.price,
    required this.fee,
    required this.total,
    required this.timestamp,
    required this.realizedPnl,
  });

  final String id;
  final TradeSide side;
  final double quantity;
  final double price;
  final double fee;
  final double total;
  final DateTime timestamp;
  final double realizedPnl;

  Map<String, Object?> toJson() => {
        'id': id,
        'side': side.name,
        'quantity': quantity,
        'price': price,
        'fee': fee,
        'total': total,
        'timestamp': timestamp.toIso8601String(),
        'realizedPnl': realizedPnl,
      };

  factory DemoTrade.fromJson(Map<String, dynamic> json) => DemoTrade(
        id: json['id'] as String,
        side: TradeSide.values.byName(json['side'] as String),
        quantity: (json['quantity'] as num).toDouble(),
        price: (json['price'] as num).toDouble(),
        fee: (json['fee'] as num).toDouble(),
        total: (json['total'] as num).toDouble(),
        timestamp: DateTime.parse(json['timestamp'] as String),
        realizedPnl: (json['realizedPnl'] as num).toDouble(),
      );
}

class DemoAccount {
  const DemoAccount({
    required this.cash,
    required this.btc,
    required this.averageEntry,
    required this.realizedPnl,
    required this.trades,
  });

  static const startingCash = 1000000.0;
  static const feeRate = 0.001;
  static const initial = DemoAccount(
    cash: startingCash,
    btc: 0,
    averageEntry: 0,
    realizedPnl: 0,
    trades: [],
  );

  final double cash;
  final double btc;
  final double averageEntry;
  final double realizedPnl;
  final List<DemoTrade> trades;

  double get currentPrice => trades.isEmpty ? 50000 : trades.first.price;
  double equity(double marketPrice) => cash + btc * marketPrice;
  double unrealizedPnl(double marketPrice) => btc * (marketPrice - averageEntry);

  DemoAccount execute({
    required TradeSide side,
    required double quantity,
    required double price,
    DateTime? now,
  }) {
    if (!quantity.isFinite || quantity <= 0) {
      throw ArgumentError('La cantidad debe ser mayor que cero.');
    }
    if (!price.isFinite || price <= 0) {
      throw ArgumentError('El precio debe ser mayor que cero.');
    }

    final gross = quantity * price;
    final fee = gross * feeRate;
    late final double nextCash;
    late final double nextBtc;
    late final double nextAverage;
    late final double tradePnl;

    if (side == TradeSide.buy) {
      final required = gross + fee;
      if (required > cash + 1e-8) {
        throw StateError('Saldo demo insuficiente para cubrir compra y comisión.');
      }
      nextCash = cash - required;
      nextBtc = btc + quantity;
      nextAverage = ((btc * averageEntry) + required) / nextBtc;
      tradePnl = 0;
    } else {
      if (quantity > btc + 1e-10) {
        throw StateError('No puedes vender más BTC del que tienes en la cuenta demo.');
      }
      final proceeds = gross - fee;
      nextCash = cash + proceeds;
      nextBtc = (btc - quantity).clamp(0.0, double.infinity).toDouble();
      tradePnl = proceeds - (averageEntry * quantity);
      nextAverage = nextBtc <= 1e-10 ? 0 : averageEntry;
    }

    final trade = DemoTrade(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      side: side,
      quantity: quantity,
      price: price,
      fee: fee,
      total: gross,
      timestamp: now ?? DateTime.now(),
      realizedPnl: tradePnl,
    );

    return DemoAccount(
      cash: nextCash,
      btc: nextBtc,
      averageEntry: nextAverage,
      realizedPnl: realizedPnl + tradePnl,
      trades: [trade, ...trades],
    );
  }

  Map<String, Object?> toJson() => {
        'cash': cash,
        'btc': btc,
        'averageEntry': averageEntry,
        'realizedPnl': realizedPnl,
        'trades': trades.map((trade) => trade.toJson()).toList(),
      };

  factory DemoAccount.fromJson(Map<String, dynamic> json) => DemoAccount(
        cash: (json['cash'] as num).toDouble(),
        btc: (json['btc'] as num).toDouble(),
        averageEntry: (json['averageEntry'] as num).toDouble(),
        realizedPnl: (json['realizedPnl'] as num).toDouble(),
        trades: (json['trades'] as List<dynamic>)
            .map((item) => DemoTrade.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
}

class DemoAccountRepository {
  static const _key = 'edu_trading_demo_account_v1';

  Future<DemoAccount> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return DemoAccount.initial;
    try {
      return DemoAccount.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on FormatException {
      await prefs.remove(_key);
      return DemoAccount.initial;
    } on TypeError {
      await prefs.remove(_key);
      return DemoAccount.initial;
    } on ArgumentError {
      await prefs.remove(_key);
      return DemoAccount.initial;
    }
  }

  Future<void> save(DemoAccount account) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(account.toJson()));
  }

  Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
