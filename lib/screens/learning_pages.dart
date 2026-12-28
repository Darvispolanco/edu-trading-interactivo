import 'package:flutter/material.dart';

const _teal = Color(0xFF21C7B7);
const _panel = Color(0xFF151F30);
const _muted = Color(0xFF9AA8BA);

class AcademyPage extends StatelessWidget {
  const AcademyPage({super.key});

  static const modules = <({String title, String summary, List<String> lessons})>[
    (title: '1. Fundamentos de criptomonedas', summary: 'Comprende los conceptos antes de analizar operaciones.', lessons: ['Qué es una criptomoneda y qué problema intenta resolver.', 'Blockchain: bloques, consenso y registros distribuidos.', 'Bitcoin: oferta, minería y transacciones.', 'Ethereum, contratos inteligentes y tokens.', 'Wallets, claves privadas y seguridad.', 'Stablecoins: utilidad y riesgo de perder la paridad.']),
    (title: '2. Lectura de gráficos', summary: 'Describe el precio sin intentar adivinar el futuro.', lessons: ['Apertura, cierre, máximo y mínimo de una vela.', 'Marcos temporales y perspectiva.', 'Tendencias alcistas, bajistas y laterales.', 'Soportes y resistencias como zonas.', 'Volumen y límites de su interpretación.']),
    (title: '3. Análisis técnico', summary: 'Combina estructura, contexto y confirmaciones.', lessons: ['Máximos y mínimos relevantes.', 'Medias móviles: cálculo y retraso.', 'RSI y momentum.', 'MACD y cruces con contexto.', 'Rupturas, retrocesos y falsas rupturas.', 'Patrones gráficos y límites estadísticos.']),
    (title: '4. Análisis fundamental', summary: 'Investiga el proyecto, no solo el precio.', lessons: ['Equipo, propósito, tecnología y adopción.', 'Tokenomics, emisión y desbloqueos.', 'Liquidez, actividad y métricas on-chain.', 'Noticias y factores macroeconómicos.', 'Fraudes, promesas irreales y manipulación.']),
    (title: '5. Gestión del riesgo y psicología', summary: 'La protección del capital simulado también se aprende.', lessons: ['Volatilidad y riesgo de pérdida.', 'Tamaño de posición y pérdida hipotética.', 'Relación riesgo/beneficio.', 'Stop loss, deslizamiento y límites.', 'Apalancamiento y liquidación.', 'Sesgos, impulsividad y registro de decisiones.']),
    (title: '6. Práctica avanzada', summary: 'Evalúa procesos con escenarios y datos históricos.', lessons: ['Replay sin acceso a velas futuras.', 'Prueba de hipótesis y registro.', 'Rachas, muestra y probabilidad.', 'Comparación de estrategias con reglas consistentes.', 'Evaluación final.']),
  ];

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('ACADEMIA', style: TextStyle(color: _teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Aprende desde cero', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const Text('Seis niveles organizados de fundamentos a práctica avanzada.', style: TextStyle(color: _muted)),
          const SizedBox(height: 14),
          for (final module in modules)
            Card(
              color: _panel,
              child: ExpansionTile(
                leading: const Icon(Icons.menu_book_outlined, color: _teal),
                title: Text(module.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(module.summary),
                children: [
                  for (var i = 0; i < module.lessons.length; i++)
                    ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 13,
                        backgroundColor: _teal.withOpacity(.15),
                        child: Text((i + 1).toString(), style: const TextStyle(color: _teal, fontSize: 11)),
                      ),
                      title: Text(module.lessons[i]),
                    ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          const Text('Este es el plan curricular inicial. Las explicaciones extensas, ilustraciones, ejercicios y evaluaciones se desarrollarán módulo por módulo.', style: TextStyle(color: _muted, fontSize: 12)),
        ],
      );
}

class _Candle {
  const _Candle(this.open, this.close, this.high, this.low);
  final double open;
  final double close;
  final double high;
  final double low;
}

class LaboratoryPage extends StatefulWidget {
  const LaboratoryPage({super.key});

  @override
  State<LaboratoryPage> createState() => _LaboratoryPageState();
}

class _LaboratoryPageState extends State<LaboratoryPage> {
  static const candles = <_Candle>[
    _Candle(100, 103, 105, 99), _Candle(103, 101, 104, 99.5),
    _Candle(101, 106, 107, 100), _Candle(106, 108, 110, 104),
    _Candle(108, 105, 109, 103), _Candle(105, 102, 106, 100),
    _Candle(102, 99, 103, 97), _Candle(99, 101, 102, 98),
    _Candle(101, 104, 105, 100), _Candle(104, 107, 108, 103),
  ];

  int revealed = 3;
  String? answer;

  @override
  Widget build(BuildContext context) {
    final visible = candles.take(revealed).toList();
    final latest = visible.last;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('LABORATORIO', style: TextStyle(color: _teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Replay de mercado', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const Text('Escenario didáctico ficticio. Las velas futuras permanecen ocultas.', style: TextStyle(color: _muted)),
        const SizedBox(height: 16),
        Card(
          color: _panel,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ACTIVO SIMULADO · DATOS FICTICIOS', style: TextStyle(color: _teal, fontSize: 11, fontWeight: FontWeight.bold)),
                const SizedBox(height: 14),
                SizedBox(
                  height: 190,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final candle in visible)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: CustomPaint(painter: _CandlePainter(candle)),
                          ),
                        ),
                    ],
                  ),
                ),
                Text('Velas reveladas: ' + revealed.toString() + ' de ' + candles.length.toString(), style: const TextStyle(color: _muted)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: revealed > 1 ? () => setState(() { revealed--; answer = null; }) : null,
                      child: const Text('Anterior'),
                    ),
                    FilledButton(
                      onPressed: revealed < candles.length ? () => setState(() { revealed++; answer = null; }) : null,
                      child: const Text('Siguiente vela'),
                    ),
                    IconButton(
                      tooltip: 'Reiniciar',
                      onPressed: () => setState(() { revealed = 3; answer = null; }),
                      icon: const Icon(Icons.restart_alt),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          color: _panel,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Analiza antes de responder', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                const SizedBox(height: 6),
                Text('La última vela cerró en ' + latest.close.toStringAsFixed(2) + '. ¿Qué describe mejor la información disponible?', style: const TextStyle(color: _muted)),
                const SizedBox(height: 10),
                for (final option in ['Hay una tendencia alcista confirmada.', 'Hay una tendencia bajista confirmada.', 'La muestra todavía es insuficiente para confirmar una tendencia.'])
                  RadioListTile<String>(
                    value: option,
                    groupValue: answer,
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(option, style: const TextStyle(fontSize: 13)),
                    onChanged: (value) => setState(() => answer = value),
                  ),
                if (answer != null)
                  const Text('Revisa máximos, mínimos y cantidad de velas. Una secuencia corta puede sugerir movimiento, pero no basta por sí sola para afirmar una tendencia robusta.', style: TextStyle(color: _teal, fontSize: 12)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CandlePainter extends CustomPainter {
  const _CandlePainter(this.candle);
  final _Candle candle;

  @override
  void paint(Canvas canvas, Size size) {
    const minValue = 95.0;
    const maxValue = 112.0;
    double y(double value) => size.height - ((value - minValue) / (maxValue - minValue) * size.height);
    final bullish = candle.close >= candle.open;
    final paint = Paint()
      ..color = bullish ? _teal : const Color(0xFFE87979)
      ..strokeWidth = 2;
    final x = size.width / 2;
    canvas.drawLine(Offset(x, y(candle.high)), Offset(x, y(candle.low)), paint);
    final top = y(candle.open > candle.close ? candle.open : candle.close);
    final bottom = y(candle.open < candle.close ? candle.open : candle.close);
    canvas.drawRect(Rect.fromLTRB(x - 6, top, x + 6, bottom == top ? bottom + 2 : bottom), paint);
  }

  @override
  bool shouldRepaint(covariant _CandlePainter oldDelegate) => oldDelegate.candle != candle;
}
