class LabCandle {
  const LabCandle({
    required this.open,
    required this.high,
    required this.low,
    required this.close,
  });

  final double open;
  final double high;
  final double low;
  final double close;
}

class LabScenario {
  const LabScenario({
    required this.name,
    required this.description,
    required this.candles,
  });

  final String name;
  final String description;
  final List<LabCandle> candles;

  static const demo = LabScenario(
    name: 'Secuencia de práctica: estructura del precio',
    description: 'Escenario inventado para practicar la lectura de velas. No representa cotizaciones históricas ni actuales.',
    candles: [
      LabCandle(open: 100, high: 105, low: 99, close: 103),
      LabCandle(open: 103, high: 104, low: 99.5, close: 101),
      LabCandle(open: 101, high: 107, low: 100, close: 106),
      LabCandle(open: 106, high: 110, low: 104, close: 108),
      LabCandle(open: 108, high: 109, low: 103, close: 105),
      LabCandle(open: 105, high: 106, low: 100, close: 102),
      LabCandle(open: 102, high: 103, low: 97, close: 99),
      LabCandle(open: 99, high: 102, low: 98, close: 101),
      LabCandle(open: 101, high: 105, low: 100, close: 104),
      LabCandle(open: 104, high: 108, low: 103, close: 107),
    ],
  );
}
