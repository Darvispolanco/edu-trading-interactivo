import 'package:flutter/material.dart';

import '../services/demo_account.dart';

class DemoAccountPage extends StatefulWidget {
  const DemoAccountPage({super.key});

  @override
  State<DemoAccountPage> createState() => _DemoAccountPageState();
}

class _DemoAccountPageState extends State<DemoAccountPage> {
  final repository = DemoAccountRepository();
  final priceController = TextEditingController(text: '65000');
  final quantityController = TextEditingController(text: '0.01');
  DemoAccount account = DemoAccount.initial;
  bool loading = true;
  String? error;

  double get price => double.tryParse(priceController.text.trim()) ?? 0;
  double get quantity => double.tryParse(quantityController.text.trim()) ?? 0;

  String usd(double value) => 'USD ' + value.toStringAsFixed(2);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final saved = await repository.load();
    if (!mounted) return;
    setState(() {
      account = saved;
      loading = false;
    });
  }

  Future<void> _execute(TradeSide side) async {
    FocusScope.of(context).unfocus();
    try {
      final next = account.execute(side: side, quantity: quantity, price: price);
      await repository.save(next);
      if (!mounted) return;
      setState(() {
        account = next;
        error = null;
      });
      final fee = quantity * price * DemoAccount.feeRate;
      final action = side == TradeSide.buy ? 'Compra' : 'Venta';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(action + ' simulada registrada. Comisión: ' + usd(fee) + '.')),
      );
    } on Object catch (exception) {
      if (!mounted) return;
      setState(() => error = exception.toString()
          .replaceFirst('Bad state: ', '')
          .replaceFirst('Invalid argument(s): ', ''));
    }
  }

  Future<void> _reset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reiniciar cuenta demo'),
        content: const Text('Se eliminarán el saldo modificado, las tenencias y el historial.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Reiniciar')),
        ],
      ),
    );
    if (confirmed != true) return;
    await repository.reset();
    if (!mounted) return;
    setState(() {
      account = DemoAccount.initial;
      error = null;
    });
  }

  @override
  void dispose() {
    priceController.dispose();
    quantityController.dispose();
    super.dispose();
  }

  Widget metric(String label, String value) => Expanded(
        child: Card(
          color: const Color(0xFF151F30),
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Color(0xFF9AA8BA), fontSize: 11)),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    final equity = account.equity(price);
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Row(
          children: [
            const Expanded(
              child: Text('CUENTA DEMO', style: TextStyle(color: Color(0xFF21C7B7), letterSpacing: 2, fontWeight: FontWeight.bold)),
            ),
            TextButton.icon(onPressed: _reset, icon: const Icon(Icons.restart_alt), label: const Text('Reiniciar')),
          ],
        ),
        const Text('Tu capital de práctica', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const Text('Mercado ficticio · Sin conexión a exchanges', style: TextStyle(color: Color(0xFF9AA8BA))),
        const SizedBox(height: 12),
        Card(
          color: const Color(0xFF153D4A),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('PATRIMONIO ESTIMADO', style: TextStyle(color: Colors.white70, letterSpacing: 1)),
                const SizedBox(height: 7),
                Text(usd(equity), style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
                const Text('Efectivo + BTC al precio ficticio indicado', style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ),
        ),
        Row(children: [
          metric('Efectivo disponible', usd(account.cash)),
          metric('BTC en cartera', account.btc.toStringAsFixed(6)),
        ]),
        Row(children: [
          metric('P/L realizado', usd(account.realizedPnl)),
          metric('P/L no realizado', usd(account.unrealizedPnl(price))),
        ]),
        const SizedBox(height: 12),
        const Text('Registrar operación', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: priceController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            labelText: 'Precio ficticio de BTC (USD)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: quantityController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Cantidad de BTC',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 6),
        const Text('Comisión simulada: 0.10% por compra y por venta.', style: TextStyle(color: Color(0xFF9AA8BA), fontSize: 12)),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(error!, style: const TextStyle(color: Colors.redAccent)),
          ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: FilledButton.icon(onPressed: () => _execute(TradeSide.buy), icon: const Icon(Icons.add), label: const Text('Comprar'))),
            const SizedBox(width: 8),
            Expanded(child: OutlinedButton.icon(onPressed: () => _execute(TradeSide.sell), icon: const Icon(Icons.remove), label: const Text('Vender'))),
          ],
        ),
        const SizedBox(height: 18),
        const Text('Historial', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        if (account.trades.isEmpty)
          const Card(
            color: Color(0xFF151F30),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Text('Aún no hay operaciones. Puedes practicar sin arriesgar dinero real.'),
            ),
          )
        else
          for (final trade in account.trades.take(40))
            Card(
              color: const Color(0xFF151F30),
              child: ListTile(
                dense: true,
                leading: Icon(
                  trade.side == TradeSide.buy ? Icons.south_west : Icons.north_east,
                  color: trade.side == TradeSide.buy ? const Color(0xFF21C7B7) : Colors.orangeAccent,
                ),
                title: Text((trade.side == TradeSide.buy ? 'Compra ' : 'Venta ') + trade.quantity.toStringAsFixed(6) + ' BTC'),
                subtitle: Text(usd(trade.price) + ' · Comisión ' + usd(trade.fee)),
                trailing: Text(usd(trade.total), style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
        const SizedBox(height: 10),
        const Text(
          'Esta cuenta usa precios introducidos manualmente y capital ficticio. No es una cotización en tiempo real ni una recomendación de inversión.',
          style: TextStyle(color: Color(0xFF9AA8BA), fontSize: 11),
        ),
      ],
    );
  }
}
