import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:edu_trading_interactivo/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('opens the educational home screen', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    expect(find.text('EDUTRADING'), findsOneWidget);
    expect(find.text('Aprende a comprender\\nla economía digital.'), findsOneWidget);
  });

  testWidgets('navigation opens academy, concepts and safety', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    expect(find.text('Aprende paso a paso'), findsOneWidget);
    await tester.tap(find.text('Fundamentos financieros'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Leer explicación completa').first);
    await tester.pumpAndSettle();
    expect(find.text('Qué es el dinero'), findsOneWidget);
    expect(find.textContaining('El dinero es una herramienta social'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Conceptos').last);
    await tester.pumpAndSettle();
    expect(find.text('Observa datos ficticios'), findsOneWidget);

    await tester.tap(find.text('Seguridad').last);
    await tester.pumpAndSettle();
    expect(find.text('Protege tu información'), findsOneWidget);
    await tester.ensureVisible(find.text('CÓMO EVALUAR UNA PLATAFORMA'));
    await tester.pumpAndSettle();
    expect(find.text('CÓMO EVALUAR UNA PLATAFORMA'), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -900));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.textContaining('Encontré el nombre legal de la entidad'));
    await tester.tap(find.textContaining('Encontré el nombre legal de la entidad'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('1 de 6 criterios revisados'));
    expect(find.text('1 de 6 criterios revisados'), findsOneWidget);
  });

  testWidgets('knowledge quiz explains answers', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Realizar evaluación de conocimientos'));
    await tester.pumpAndSettle();

    expect(find.text('Evaluación de conocimientos'), findsOneWidget);
    expect(find.textContaining('¿Qué describe mejor una blockchain?'), findsOneWidget);
    await tester.tap(find.text('Una base de datos distribuida con registros enlazados'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Respuesta correcta.'), findsOneWidget);
  });
}
