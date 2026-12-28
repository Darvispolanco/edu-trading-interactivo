import 'package:flutter/material.dart';

import 'screens/demo_account_page.dart';

void main() => runApp(const EduTradingApp());

const navy = Color(0xFF0B1220);
const panel = Color(0xFF151F30);
const teal = Color(0xFF21C7B7);
const muted = Color(0xFF9AA8BA);

class EduTradingApp extends StatelessWidget {
  const EduTradingApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'EduTrading Interactivo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: navy,
          colorScheme: ColorScheme.fromSeed(
            seedColor: teal,
            brightness: Brightness.dark,
            surface: panel,
          ),
          useMaterial3: true,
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
  int selectedIndex = 0;

  static const pages = [
    HomePage(),
    SimplePage(title: 'Academia', subtitle: 'Tu ruta de aprendizaje en seis niveles.'),
    SimplePage(title: 'Laboratorio', subtitle: 'Practica leyendo escenarios simulados.'),
    DemoAccountPage(),
    SimplePage(title: 'Mi progreso', subtitle: 'Tus avances y evaluaciones aparecerán aquí.'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(child: pages[selectedIndex]),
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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          SizedBox(height: 12),
          Text('EDUTRADING', style: TextStyle(color: teal, letterSpacing: 3, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Aprende. Practica.\nComprende el mercado.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800)),
          SizedBox(height: 22),
          BalanceCard(),
          SizedBox(height: 22),
          Text('Tu academia', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          FeatureTile(icon: Icons.menu_book_outlined, title: 'Aprende desde cero', subtitle: 'Lecciones paso a paso y ejercicios explicados.'),
          FeatureTile(icon: Icons.candlestick_chart, title: 'Practica en el laboratorio', subtitle: 'Analiza velas sin conocer las siguientes.'),
          FeatureTile(icon: Icons.fact_check_outlined, title: 'Evalúa tus decisiones', subtitle: 'Comprende qué hiciste bien, qué falló y por qué.'),
          SizedBox(height: 16),
          Text('Todo el dinero de la cuenta demo es ficticio. No operas en mercados reales.', style: TextStyle(color: muted, fontSize: 12)),
        ],
      );
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF153D4A), Color(0xFF17283B)]),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: teal.withValues(alpha: .35)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SALDO DE PRÁCTICA', style: TextStyle(color: Colors.white70, letterSpacing: 1.4)),
            SizedBox(height: 8),
            Text('1,000,000.00 USD', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
            SizedBox(height: 6),
            Text('Capital virtual · Sin valor monetario real', style: TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      );
}

class FeatureTile extends StatelessWidget {
  const FeatureTile({super.key, required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Card(
        color: panel,
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          leading: Icon(icon, color: teal, size: 28),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle, style: const TextStyle(color: muted)),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
}

class SimplePage extends StatelessWidget {
  const SimplePage({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_graph, color: teal, size: 54),
              const SizedBox(height: 16),
              Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: muted)),
            ],
          ),
        ),
      );
}

class DemoPlaceholder extends StatelessWidget {
  const DemoPlaceholder({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          SizedBox(height: 12),
          Text('CUENTA DEMO', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Text('Tu capital de práctica', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          SizedBox(height: 18),
          BalanceCard(),
          SizedBox(height: 18),
          Card(
            color: panel,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('El simulador de órdenes, cartera, comisiones e historial se implementará en la siguiente etapa. No se enviará ninguna orden a un exchange.'),
            ),
          ),
        ],
      );
}
