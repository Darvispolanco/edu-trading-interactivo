enum TradeSide { buy, sell }

class DemoTrade {
  const DemoTrade({required this.id, required this.side, required this.quantity, required this.price, required this.fee, required this.total, required this.timestamp, required this.realizedPnl});
  final String id;
  final TradeSide side;
  final double quantity;
  final double price;
  final double fee;
  final double total;
  final DateTime timestamp;
  final double realizedPnl;

  Map<String, Object?> toJson() => {
    'id': id, 'side': side.name, 'quantity': quantity, 'price': price,
    'fee': fee, 'total': total, 'timestamp': timestamp.toIso8601String(),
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
