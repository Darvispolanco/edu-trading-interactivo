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
    expect(find.textContaining('Aprende a comprender'), findsOneWidget);
    expect(find.textContaining('la economía digital.'), findsOneWidget);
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
    final safetyScroll = find.byType(Scrollable).last;
    await tester.scrollUntilVisible(
      find.text('CÓMO EVALUAR UNA PLATAFORMA'),
      400,
      scrollable: safetyScroll,
    );
    expect(find.text('CÓMO EVALUAR UNA PLATAFORMA'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('Encontré el nombre legal de la entidad'),
      400,
      scrollable: safetyScroll,
    );
    await tester.tap(find.textContaining('Encontré el nombre legal de la entidad'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('1 de 6 criterios revisados'),
      400,
      scrollable: safetyScroll,
    );
    expect(find.text('1 de 6 criterios revisados'), findsOneWidget);
  });

  testWidgets('lesson progress persists and can be reset', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fundamentos financieros'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(CheckboxListTile).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Progreso').last);
    await tester.pumpAndSettle();
    expect(find.text('1 / 54 lecciones'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Progreso').last);
    await tester.pumpAndSettle();
    expect(find.text('1 / 54 lecciones'), findsOneWidget);

    await tester.tap(find.text('Reiniciar progreso'));
    await tester.pumpAndSettle();
    expect(find.text('0 / 54 lecciones'), findsOneWidget);
  });

  testWidgets('expanded curriculum opens the new financial literacy lesson', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fundamentos financieros'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Presupuesto y ahorro'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    final budgetRow = find.ancestor(
      of: find.text('Presupuesto y ahorro'),
      matching: find.byType(CheckboxListTile),
    );
    await tester.tap(find.descendant(
      of: budgetRow,
      matching: find.byTooltip('Leer explicación completa'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Presupuesto y ahorro'), findsOneWidget);
    expect(find.textContaining('Un presupuesto registra ingresos y gastos'), findsOneWidget);
  });

  testWidgets('knowledge quiz explains answers', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Realizar evaluación de conocimientos'));
    await tester.pumpAndSettle();

    expect(find.text('Evaluación de conocimientos'), findsOneWidget);
    expect(find.text('Pregunta 1 de 24'), findsOneWidget);
    expect(find.textContaining('¿Qué describe mejor una blockchain?'), findsOneWidget);
    await tester.tap(find.text('Una base de datos distribuida con registros enlazados'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Respuesta correcta.'), findsOneWidget);
  });

  testWidgets('new critical thinking lesson opens with full explanation', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pensamiento crítico'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Conflictos de interés'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    final lessonRow = find.ancestor(
      of: find.text('Conflictos de interés'),
      matching: find.byType(CheckboxListTile),
    );
    await tester.tap(find.descendant(
      of: lessonRow,
      matching: find.byTooltip('Leer explicación completa'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Conflictos de interés'), findsOneWidget);
    expect(find.textContaining('Existe un conflicto de interés'), findsOneWidget);
  });

  testWidgets('new blockchain lesson opens with full explanation', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blockchain'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Prueba de trabajo y participación'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    final lessonRow = find.ancestor(
      of: find.text('Prueba de trabajo y participación'),
      matching: find.byType(CheckboxListTile),
    );
    await tester.tap(find.descendant(
      of: lessonRow,
      matching: find.byTooltip('Leer explicación completa'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Prueba de trabajo y participación'), findsOneWidget);
    expect(find.textContaining('La prueba de trabajo y la prueba de participación'), findsOneWidget);
  });

  testWidgets('new financial literacy lesson opens with full explanation', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fundamentos financieros'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Costo de oportunidad'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    final lessonRow = find.ancestor(
      of: find.text('Costo de oportunidad'),
      matching: find.byType(CheckboxListTile),
    );
    await tester.tap(find.descendant(
      of: lessonRow,
      matching: find.byTooltip('Leer explicación completa'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Costo de oportunidad'), findsOneWidget);
    expect(find.textContaining('El costo de oportunidad es el valor'), findsOneWidget);
  });

  testWidgets('new blockchain oracle lesson opens with full explanation', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blockchain'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Oráculos y datos externos'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    final lessonRow = find.ancestor(
      of: find.text('Oráculos y datos externos'),
      matching: find.byType(CheckboxListTile),
    );
    await tester.tap(find.descendant(
      of: lessonRow,
      matching: find.byTooltip('Leer explicación completa'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Oráculos y datos externos'), findsOneWidget);
    expect(find.textContaining('Un oráculo es un mecanismo'), findsOneWidget);
  });
}
