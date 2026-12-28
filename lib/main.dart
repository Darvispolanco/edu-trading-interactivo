import 'package:flutter/material.dart';

import 'data/course_catalog.dart';
import 'data/lab_scenario.dart';
import 'services/demo_account.dart';

void main() => runApp(const EduTradingApp());

const navy = Color(0xFF0B1220);
const panel = Color(0xFF151F30);
const teal = Color(0xFF21C7B7);
const muted = Color(0xFF9AA8BA);

String money(double value) => '$' + value.toStringAsFixed(2).replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+\.)'),
      (match) => '${match[1]},',
    );

class EduTradingApp extends StatelessWidget {
  const EduTradingApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'EduTrading Interactivo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: navy,
          colorScheme: ColorScheme.fromSeed(seedColor: teal, brightness: Brightness.dark, surface: panel),
          useMaterial3: true,
          inputDecorationTheme: const InputDecorationTheme(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: panel,
          ),
        ),
        home: const MainShell(),
      );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final repository = DemoAccountRepository();
  DemoAccount account = DemoAccount.initial;
  bool loading = true;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadAccount();
  }

  Future<void> _loadAccount() async {
    final loaded = await repository.load();
    if (!mounted) return;
    setState(() { account = loaded; loading = false; });
  }

  Future<void> _saveAccount(DemoAccount next) async {
    await repository.save(next);
    if (mounted) setState(() => account = next);
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const MaterialApp(
        home: Scaffold(backgroundColor: navy, body: Center(child: CircularProgressIndicator(color: teal))),
      );
    }
    final pages = [
      HomePage(account: account, onNavigate: (index) => setState(() => selectedIndex = index)),
      const AcademyPage(),
      const LaboratoryPage(),
      DemoAccountPage(account: account, onChanged: _saveAccount, onReset: () async {
        await repository.reset();
        if (mounted) setState(() => account = DemoAccount.initial);
      }),
      const ProgressPage(),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: selectedIndex, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.school_outlined), label: 'Academia'),
          NavigationDestination(icon: Icon(Icons.show_chart), label: 'Laboratorio'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Demo'),
          NavigationDestination(icon: Icon(Icons.insights_outlined), label: 'Progreso'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.account, required this.onNavigate});
  final DemoAccount account;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const SizedBox(height: 10),
      const Text('EDUTRADING', style: TextStyle(color: teal, letterSpacing: 3, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Aprende. Practica.\nComprende el mercado.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800)),
      const SizedBox(height: 20),
      _BalanceCard(equity: account.equity(account.currentPrice), cash: account.cash, btc: account.btc),
      const SizedBox(height: 22),
      const Text('Tu ruta de aprendizaje', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      _ActionTile(icon: Icons.menu_book_outlined, title: 'Academia', subtitle: 'Seis niveles desde los fundamentos hasta la práctica.', onTap: () => onNavigate(1)),
      _ActionTile(icon: Icons.candlestick_chart, title: 'Laboratorio', subtitle: 'Avanza los gráficos vela por vela sin ver el futuro.', onTap: () => onNavigate(2)),
      _ActionTile(icon: Icons.account_balance_wallet_outlined, title: 'Cuenta demo', subtitle: 'Practica con capital ficticio y revisa tu historial.', onTap: () => onNavigate(3)),
      _ActionTile(icon: Icons.insights_outlined, title: 'Mi progreso', subtitle: 'Consulta tu actividad y conceptos por estudiar.', onTap: () => onNavigate(4)),
      const SizedBox(height: 12),
      const _Notice(text: 'Esta aplicación es educativa. No conecta con exchanges, no usa dinero real y no ofrece señales de compra o venta reales.'),
    ],
  );
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.equity, required this.cash, required this.btc});
  final double equity, cash, btc;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFF153D4A), Color(0xFF17283B)]),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: teal.withValues(alpha: .35)),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('PATRIMONIO DE PRÁCTICA', style: TextStyle(color: Colors.white70, letterSpacing: 1.2)),
      const SizedBox(height: 8),
      Text(money(equity), style: const TextStyle(fontSize: 29, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      Text('Efectivo: ${money(cash)}  ·  BTC: ${btc.toStringAsFixed(6)}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
      const SizedBox(height: 6),
      const Text('Capital virtual · Sin valor monetario real', style: TextStyle(color: Colors.white60, fontSize: 11)),
    ]),
  );
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
    color: panel,
    margin: const EdgeInsets.only(bottom: 9),
    child: ListTile(
      onTap: onTap,
      leading: Icon(icon, color: teal, size: 27),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(color: muted)),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}

class _Notice extends StatelessWidget {
  const _Notice({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: const Color(0xFF302A1C), borderRadius: BorderRadius.circular(12)),
    child: Text(text, style: const TextStyle(color: Color(0xFFE8D7A8), fontSize: 12)),
  );
}

class AcademyPage extends StatelessWidget {
  const AcademyPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text('ACADEMIA', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Aprende paso a paso', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('Cada módulo contiene temas para estudiar. El contenido se ampliará con explicaciones, ejemplos y ejercicios guiados.', style: TextStyle(color: muted)),
      const SizedBox(height: 14),
      ...courseCatalog.asMap().entries.map((entry) {
        final module = entry.value;
        return Card(
          color: panel,
          margin: const EdgeInsets.only(bottom: 10),
          child: ExpansionTile(
            leading: CircleAvatar(backgroundColor: teal.withValues(alpha: .15), child: Text('${entry.key + 1}', style: const TextStyle(color: teal))),
            title: Text(module.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(module.description, style: const TextStyle(color: muted, fontSize: 12)),
            children: module.lessons.map((lesson) => ListTile(
              dense: true,
              leading: const Icon(Icons.play_circle_outline, color: teal),
              title: Text(lesson),
              subtitle: const Text('Lección en desarrollo', style: TextStyle(color: muted, fontSize: 11)),
            )).toList(),
          ),
        );
      }),
      const SizedBox(height: 10),
      const Text('DICCIONARIO', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
      ...glossary.entries.map((entry) => Card(
        color: panel,
        child: ListTile(title: Text(entry.key), subtitle: Text(entry.value)),
      )),
    ],
  );
}

class LaboratoryPage extends StatefulWidget {
  const LaboratoryPage({super.key});
  @override
  State<LaboratoryPage> createState() => _LaboratoryPageState();
}

class _LaboratoryPageState extends State<LaboratoryPage> {
  int visibleCount = 3;
  @override
  Widget build(BuildContext context) {
    final candles = LabScenario.demo.candles.take(visibleCount).toList();
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('LABORATORIO', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(LabScenario.demo.name, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text(LabScenario.demo.description, style: const TextStyle(color: muted)),
        const SizedBox(height: 14),
        Card(
          color: panel,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('BTC / USD · PRECIO FICTICIO', style: TextStyle(color: teal, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...candles.asMap().entries.map((entry) {
                final candle = entry.value;
                final bullish = candle.close >= candle.open;
                return Container(
                  margin: const EdgeInsets.only(bottom: 7),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(8)),
                  child: Row(children: [
                    Text('Vela ${entry.key + 1}', style: const TextStyle(color: muted)),
                    const Spacer(),
                    Text('O ${candle.open.toStringAsFixed(0)}  H ${candle.high.toStringAsFixed(0)}  L ${candle.low.toStringAsFixed(0)}  C ${candle.close.toStringAsFixed(0)}',
                      style: TextStyle(fontSize: 11, color: bullish ? teal : const Color(0xFFFF8A80))),
                  ]),
                );
              }),
              Text('$visibleCount de ${LabScenario.demo.candles.length} velas reveladas', style: const TextStyle(color: muted, fontSize: 12)),
              const SizedBox(height: 10),
              LinearProgressIndicator(value: visibleCount / LabScenario.demo.candles.length, color: teal, backgroundColor: navy),
              const SizedBox(height: 12),
              Row(children: [
                OutlinedButton(onPressed: visibleCount > 1 ? () => setState(() => visibleCount--) : null, child: const Text('Retroceder')),
                const SizedBox(width: 8),
                FilledButton(onPressed: visibleCount < LabScenario.demo.candles.length ? () => setState(() => visibleCount++) : null, child: const Text('Siguiente vela')),
              ]),
            ]),
          ),
        ),
        const _Notice(text: 'Las velas futuras permanecen ocultas hasta que avances. Los datos son inventados para aprender; no representan precios actuales.'),
        const SizedBox(height: 12),
        const Text('Observa la secuencia: ¿el precio está formando máximos y mínimos crecientes, decrecientes o un rango?', style: TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class DemoAccountPage extends StatefulWidget {
  const DemoAccountPage({super.key, required this.account, required this.onChanged, required this.onReset});
  final DemoAccount account;
  final ValueChanged<DemoAccount> onChanged;
  final VoidCallback onReset;
  @override
  State<DemoAccountPage> createState() => _DemoAccountPageState();
}

class _DemoAccountPageState extends State<DemoAccountPage> {
  final quantityController = TextEditingController(text: '0.01');
  final priceController = TextEditingController(text: '50000');
  String feedback = '';
  bool isBuy = true;

  @override
  void dispose() {
    quantityController.dispose();
    priceController.dispose();
    super.dispose();
  }

  Future<void> _execute() async {
    final quantity = double.tryParse(quantityController.text.replaceAll(',', '.'));
    final price = double.tryParse(priceController.text.replaceAll(',', '.'));
    if (quantity == null || price == null || !quantity.isFinite || !price.isFinite) {
      setState(() => feedback = 'Revisa la cantidad y el precio. Deben ser números válidos.');
      return;
    }
    try {
      final next = widget.account.execute(
        side: isBuy ? TradeSide.buy : TradeSide.sell,
        quantity: quantity,
        price: price,
      );
      widget.onChanged(next);
      setState(() => feedback = isBuy
          ? 'Compra simulada registrada. Comisión: ${money(quantity * price * DemoAccount.feeRate)}.'
          : 'Venta simulada registrada. Resultado realizado: ${money(next.realizedPnl - widget.account.realizedPnl)}.');
    } on StateError catch (error) {
      setState(() => feedback = error.message);
    } on ArgumentError catch (error) {
      setState(() => feedback = error.message?.toString() ?? 'Datos inválidos.');
    }
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reiniciar cuenta demo'),
        content: const Text('Se borrarán el saldo actual, la cartera y el historial de prácticas.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Reiniciar')),
        ],
      ),
    );
    if (confirmed == true) {
      widget.onReset();
      setState(() => feedback = 'Cuenta demo reiniciada con un millón de USD ficticios.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final account = widget.account;
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('CUENTA DEMO', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Capital de práctica', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _BalanceCard(equity: account.equity(account.currentPrice), cash: account.cash, btc: account.btc),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _MetricCard(label: 'BTC en cartera', value: account.btc.toStringAsFixed(6))),
          const SizedBox(width: 8),
          Expanded(child: _MetricCard(label: 'P/L realizado', value: money(account.realizedPnl))),
        ]),
        const SizedBox(height: 16),
        const Text('Registrar operación ficticia', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: true, label: Text('Comprar'), icon: Icon(Icons.add_circle_outline)),
            ButtonSegment(value: false, label: Text('Vender'), icon: Icon(Icons.remove_circle_outline)),
          ],
          selected: {isBuy},
          onSelectionChanged: (value) => setState(() => isBuy = value.first),
        ),
        const SizedBox(height: 10),
        TextField(controller: quantityController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Cantidad BTC', hintText: 'Ej. 0.01')),
        const SizedBox(height: 10),
        TextField(controller: priceController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Precio ficticio por BTC (USD)')),
        const SizedBox(height: 8),
        const Text('Comisión simulada: 0.10% por operación. Precio de ejemplo editable, no es una cotización real.', style: TextStyle(color: muted, fontSize: 12)),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: _execute, icon: const Icon(Icons.play_arrow), label: Text(isBuy ? 'Simular compra' : 'Simular venta')),
        if (feedback.isNotEmpty) ...[
          const SizedBox(height: 10),
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(10)), child: Text(feedback)),
        ],
        const SizedBox(height: 20),
        Row(children: [
          const Expanded(child: Text('Historial de operaciones', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          TextButton(onPressed: _confirmReset, child: const Text('Reiniciar')),
        ]),
        if (account.trades.isEmpty)
          const Card(color: panel, child: Padding(padding: EdgeInsets.all(16), child: Text('Todavía no hay operaciones. Tus prácticas aparecerán aquí.')))
        else
          ...account.trades.map((trade) => Card(
            color: panel,
            child: ListTile(
              leading: Icon(trade.side == TradeSide.buy ? Icons.south_west : Icons.north_east, color: trade.side == TradeSide.buy ? teal : const Color(0xFFFFB86B)),
              title: Text('${trade.side == TradeSide.buy ? 'Compra' : 'Venta'} · ${trade.quantity.toStringAsFixed(6)} BTC'),
              subtitle: Text('${money(trade.price)} · Comisión ${money(trade.fee)}\n${trade.timestamp.toLocal()}'),
              isThreeLine: true,
              trailing: trade.side == TradeSide.sell ? Text(money(trade.realizedPnl), style: TextStyle(color: trade.realizedPnl >= 0 ? teal : const Color(0xFFFF8A80))) : null,
            ),
          )),
        const SizedBox(height: 10),
        const _Notice(text: 'La cuenta es una simulación educativa. No existe ejecución real, no hay conexión a mercados y los resultados no predicen resultados futuros.'),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.value});
  final String label, value;
  @override
  Widget build(BuildContext context) => Card(color: panel, child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: muted, fontSize: 11)),
      const SizedBox(height: 5),
      Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
    ]),
  ));
}

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text('MI PROGRESO', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Construye tus conocimientos', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      Card(color: panel, child: ListTile(leading: const Icon(Icons.menu_book, color: teal), title: const Text('6 niveles'), subtitle: Text('${courseCatalog.length} módulos organizados para estudiar.'))),
      Card(color: panel, child: ListTile(leading: const Icon(Icons.quiz_outlined, color: teal), title: const Text('Evaluaciones'), subtitle: const Text('Se añadirán ejercicios y pruebas con explicación de cada respuesta.'))),
      Card(color: panel, child: ListTile(leading: const Icon(Icons.history, color: teal), title: const Text('Registro de decisiones'), subtitle: const Text('El historial de operaciones demo ya se conserva localmente.'))),
      const _Notice(text: 'El progreso académico todavía no se marca como completado: se activará cuando las lecciones y sus evaluaciones estén desarrolladas.'),
    ],
  );
}
