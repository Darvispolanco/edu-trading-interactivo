import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:edu_trading_interactivo/main.dart';


Future<void> _tapLessonDetail(WidgetTester tester, Finder row) async {
  final button = find.descendant(
    of: row,
    matching: find.byTooltip('Leer explicación completa'),
  );
  await tester.ensureVisible(button);
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
}

Future<void> _openLessonInModule(WidgetTester tester, String module, String lesson) async {
  final academyScroll = find.descendant(of: find.byType(AcademyPage), matching: find.byType(Scrollable)).first;
  final moduleTitle = find.descendant(of: find.byType(AcademyPage), matching: find.text(module));
  await tester.scrollUntilVisible(moduleTitle, 300, scrollable: academyScroll);
  await tester.ensureVisible(moduleTitle);
  await tester.pumpAndSettle();
  await tester.tap(moduleTitle);
  await tester.pumpAndSettle();
  final lessonScroll = find.descendant(of: find.byType(AcademyPage), matching: find.byType(Scrollable)).first;
  final title = find.text(lesson);
  await tester.scrollUntilVisible(title, 300, scrollable: lessonScroll);
  await tester.ensureVisible(title);
  await tester.pumpAndSettle();
  final row = find.ancestor(of: title, matching: find.byType(CheckboxListTile));
  await _tapLessonDetail(tester, row);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('legacy laboratory chart advances and pauses', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();

    expect(find.text('Vela 1'), findsOneWidget);
    final labScroll = find.descendant(of: find.byType(ConceptsPage), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(find.text('Avanzar vela'), 250, scrollable: labScroll);
    final advance = find.text('Avanzar vela');
    await tester.ensureVisible(advance);
    await tester.pumpAndSettle();
    await tester.ensureVisible(advance);
    await tester.pumpAndSettle();
    await tester.tap(advance);
    await tester.pumpAndSettle();
    expect(find.text('Vela 2'), findsOneWidget);
    await tester.tap(find.text('Reproducir'));
    await tester.pump(const Duration(milliseconds: 900));
    expect(find.text('Pausar'), findsOneWidget);
    await tester.tap(find.text('Pausar'));
    await tester.pumpAndSettle();
    expect(find.text('Reproducir'), findsOneWidget);
  });

  testWidgets('landscape demo simulator supports continuous candles and paper trades', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();

    final launch = find.text('ABRIR SIMULADOR HORIZONTAL');
    final labScroll = find.descendant(of: find.byType(ConceptsPage), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(launch, 250, scrollable: labScroll);
    await tester.tap(launch);
    await tester.pumpAndSettle();

    expect(find.text('CUENTA DEMO'), findsOneWidget);
    expect(find.text('1,000,000.00 USD'), findsNWidgets(2));
    await tester.tap(find.text('TUTORIAL COMPLETO'));
    await tester.pumpAndSettle();
    expect(find.text('CENTRO DE APRENDIZAJE DEL SIMULADOR'), findsOneWidget);
    await tester.tap(find.textContaining('Temas del laboratorio'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Velas japonesas'), findsOneWidget);
    final scenariosTab = find.textContaining('Escenarios prácticos');
    await tester.ensureVisible(scenariosTab);
    await tester.pumpAndSettle();
    await tester.tap(scenariosTab);
    await tester.pumpAndSettle();
    expect(find.textContaining('Lee el rango de una vela'), findsOneWidget);
    final zonesTab = find.text('Zonas y razonamiento');
    await tester.ensureVisible(zonesTab);
    await tester.pumpAndSettle();
    await tester.tap(zonesTab);
    await tester.pumpAndSettle();
    expect(find.text('No existen puntos universales de compra o venta'), findsOneWidget);
    await tester.tap(find.byTooltip('Cerrar tutorial'));
    await tester.pumpAndSettle();
    expect(find.text('Vela #72'), findsOneWidget);
    await tester.tap(find.text('Siguiente vela'));
    await tester.pumpAndSettle();
    expect(find.text('Vela #73'), findsOneWidget);
    await tester.tap(find.text('Iniciar movimiento'));
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('Vela #74'), findsOneWidget);
    await tester.tap(find.text('Pausar'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, 'Observo soporte y mínimos previos; las últimas velas son alcistas; existe riesgo si rompe el mínimo y mi hipótesis podría invalidarse.');
    await tester.tap(find.text('COMPRAR'));
    await tester.pumpAndSettle();
    expect(find.text('Posición abierta: 1000 unidades'), findsOneWidget);
    expect(find.text('Evaluación de la compra'), findsOneWidget);
    final simulatorLists = find.byType(ListView);
    expect(simulatorLists, findsWidgets);
    Future<void> revealFeedback(Finder target) async {
      await tester.dragUntilVisible(
        target,
        simulatorLists.last,
        const Offset(0, -180),
        maxIteration: 20,
      );
      await tester.pumpAndSettle();
      expect(target, findsOneWidget);
    }

    await revealFeedback(find.text('LECTURA DEL CONTEXTO'));
    await revealFeedback(find.text('COHERENCIA CON EL GRÁFICO'));
    expect(
      find.textContaining('TRAMO OBSERVADO').evaluate().isNotEmpty ||
          find.text('NO SE PUEDE COMPROBAR').evaluate().isNotEmpty,
      isTrue,
    );
    await revealFeedback(find.textContaining('Incluiste una posible contradicción'));
    await revealFeedback(find.text('RÚBRICA DE RAZONAMIENTO'));
    await revealFeedback(find.text('Evidencia observable · 2/2'));
    await revealFeedback(find.text('Contradicción e invalidación · 2/2'));
    await revealFeedback(find.textContaining('La puntuación mide la calidad de tu explicación'));

    await tester.tap(find.text('VENDER'));
    await tester.pumpAndSettle();
    expect(find.text('Posición abierta: 0 unidades'), findsOneWidget);
    expect(find.text('Evaluación de la venta'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, '');
    await tester.tap(find.text('COMPRAR'));
    await tester.pumpAndSettle();
    expect(find.text('0/10 puntos'), findsOneWidget);
    expect(find.textContaining('sin una razón verificable'), findsOneWidget);

    await tester.enterText(find.byType(TextField).last, 'Hay volatilidad.');
    await tester.tap(find.text('COMPRAR'));
    await tester.pumpAndSettle();
    expect(find.text('Evidencia observable · 0/2'), findsOneWidget);
    expect(find.text('Riesgo e incertidumbre · 2/2'), findsOneWidget);
    expect(find.textContaining('La detección usa palabras clave como pistas'), findsOneWidget);

    await tester.enterText(find.byType(TextField).last, 'No hay riesgo ni soporte y no contradice la hipótesis.');
    await tester.tap(find.text('COMPRAR'));
    await tester.pumpAndSettle();
    expect(find.text('Evidencia observable · 0/2'), findsOneWidget);
    expect(find.text('Contradicción e invalidación · 0/2'), findsOneWidget);
    expect(find.text('Riesgo e incertidumbre · 0/2'), findsOneWidget);
    expect(find.textContaining('Incluiste una posible contradicción'), findsNothing);
    expect(find.textContaining('Tu motivo no identifica una observación concreta'), findsOneWidget);
    await tester.tap(find.byTooltip('Salir del simulador'));
    await tester.pumpAndSettle();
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

    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    expect(find.text('Terminal de práctica'), findsOneWidget);

    await tester.tap(find.text('Seguridad').last);
    await tester.pumpAndSettle();
    expect(find.text('Protege tu información'), findsOneWidget);
    final safetyScroll = find.descendant(of: find.byType(SafetyPage), matching: find.byType(Scrollable)).first;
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

  testWidgets('simulated trading lab opens an interactive educational chart', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    expect(find.text('Terminal de práctica'), findsOneWidget);
    expect(find.text('PAR DE DIVISAS DE EJEMPLO'), findsOneWidget);
    final labScroll = find.descendant(of: find.byType(ConceptsPage), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(find.text('ELIGE QUÉ QUIERES APRENDER'), 300, scrollable: labScroll);
    await tester.scrollUntilVisible(find.text('Soporte: zona de observación'), 300, scrollable: labScroll);
    await tester.ensureVisible(find.text('Soporte: zona de observación').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Soporte: zona de observación').first);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('PROFESOR EN EL GRÁFICO'), 300, scrollable: labScroll);
    await tester.pumpAndSettle();
    expect(find.text('PROFESOR EN EL GRÁFICO'), findsOneWidget);
    expect(find.text('Soporte: zona de observación'), findsWidgets);
    expect(find.textContaining('Un soporte es una zona histórica'), findsOneWidget);
    await tester.ensureVisible(find.text('Soporte: zona de observación').last);
    await tester.tap(find.text('Soporte: zona de observación').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('Un soporte es una zona histórica'), findsOneWidget);
    expect(find.textContaining('no una instrucción de compra'), findsOneWidget);
    expect(find.textContaining('Un soporte es una zona histórica'), findsOneWidget);
  });

  testWidgets('guided lab practice checks chart interpretation and explains feedback', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('PRÁCTICA GUIADA'), 300, scrollable: find.descendant(of: find.byType(ConceptsPage), matching: find.byType(Scrollable)).first);
    await tester.pumpAndSettle();
    expect(find.text('PRÁCTICA GUIADA'), findsOneWidget);
    expect(find.textContaining('¿qué datos permiten conocer el recorrido completo'), findsOneWidget);
    await tester.ensureVisible(find.text('Máximo y mínimo'));
    await tester.tap(find.text('Máximo y mínimo'));
    await tester.pumpAndSettle();

    expect(find.text('INTERPRETACIÓN CORRECTA'), findsOneWidget);
    expect(find.textContaining('El máximo y el mínimo delimitan'), findsOneWidget);
    await tester.ensureVisible(find.text('Siguiente caso'));
    await tester.tap(find.text('Siguiente caso'));
    await tester.pumpAndSettle();
    expect(find.textContaining('los máximos y mínimos se desplazan gradualmente hacia arriba'), findsOneWidget);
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
    expect(find.text('1 / 126 lecciones'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Progreso').last);
    await tester.pumpAndSettle();
    expect(find.text('1 / 126 lecciones'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Reiniciar progreso'), 300, scrollable: find.descendant(of: find.byType(ProgressPage), matching: find.byType(Scrollable)).first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Reiniciar progreso'));
    await tester.pumpAndSettle();
    final resetControl = find.byIcon(Icons.restart_alt);
    await tester.ensureVisible(resetControl);
    await tester.pumpAndSettle();
    await tester.tap(resetControl);
    await tester.pumpAndSettle();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('lesson_progress_v1'), isNull);
    final progressList = find.descendant(
      of: find.byType(ProgressPage),
      matching: find.byType(ListView),
    );
    await tester.drag(progressList, const Offset(0, 1600));
    await tester.pumpAndSettle();
    expect(find.text('0 / 126 lecciones'), findsOneWidget);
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
      scrollable: find.descendant(of: find.byType(AcademyPage), matching: find.byType(Scrollable)).first,
    );
    final budgetRow = find.ancestor(
      of: find.text('Presupuesto y ahorro'),
      matching: find.byType(CheckboxListTile),
    );
    await _tapLessonDetail(tester, budgetRow);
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
    expect(find.text('Pregunta 1 de 70'), findsOneWidget);
    expect(find.textContaining('¿Qué diferencia mejor liquidez y solvencia?'), findsOneWidget);
    await tester.tap(find.text('Liquidez atiende pagos próximos; solvencia considera obligaciones y recursos en conjunto'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Respuesta correcta.'), findsOneWidget);
  });

  testWidgets('new critical thinking lesson opens with full explanation', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Pensamiento crítico'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pensamiento crítico'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Conflictos de interés'),
      250,
      scrollable: find.descendant(of: find.byType(AcademyPage), matching: find.byType(Scrollable)).first,
    );
    final lessonRow = find.ancestor(
      of: find.text('Conflictos de interés'),
      matching: find.byType(CheckboxListTile),
    );
    await _tapLessonDetail(tester, lessonRow);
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
      scrollable: find.descendant(of: find.byType(AcademyPage), matching: find.byType(Scrollable)).first,
    );
    final lessonRow = find.ancestor(
      of: find.text('Prueba de trabajo y participación'),
      matching: find.byType(CheckboxListTile),
    );
    await _tapLessonDetail(tester, lessonRow);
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
      scrollable: find.descendant(of: find.byType(AcademyPage), matching: find.byType(Scrollable)).first,
    );
    final lessonRow = find.ancestor(
      of: find.text('Costo de oportunidad'),
      matching: find.byType(CheckboxListTile),
    );
    await _tapLessonDetail(tester, lessonRow);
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
      scrollable: find.descendant(of: find.byType(AcademyPage), matching: find.byType(Scrollable)).first,
    );
    final lessonRow = find.ancestor(
      of: find.text('Oráculos y datos externos'),
      matching: find.byType(CheckboxListTile),
    );
    await _tapLessonDetail(tester, lessonRow);
    await tester.pumpAndSettle();
    expect(find.text('Oráculos y datos externos'), findsOneWidget);
    expect(find.textContaining('Un oráculo es un mecanismo'), findsOneWidget);
  });

  testWidgets('new curriculum lessons open with complete explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();

    final cases = [
      ('Fundamentos financieros', 'Deuda, intereses y costo total', 'Una deuda es una obligación'),
      ('Blockchain', 'Puentes entre cadenas y riesgos', 'Un puente entre cadenas es un sistema'),
      ('Información de mercado', 'Fuentes primarias y datos secundarios', 'Una fuente primaria presenta evidencia'),
      ('Riesgos y protección', 'Copias de seguridad y recuperación de cuentas', 'Una copia de seguridad conserva'),
      ('Pensamiento crítico', 'Tamaño de muestra y representatividad', 'Una muestra es una parte de una población'),
      ('Evaluación integradora', 'Caso: investigar una afirmación viral', 'Analiza esta afirmación ficticia'),
    ];

    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.text(item.$2), findsOneWidget);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });


  testWidgets('six additional lessons show complete educational explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();

    final cases = [
      ('Fundamentos financieros', 'Protección del consumidor y contratos', 'Los contratos describen las condiciones'),
      ('Blockchain', 'Gobernanza y concentración de poder', 'La gobernanza reúne los procesos'),
      ('Información de mercado', 'Indicadores, métricas y evidencia', 'Una métrica resume una característica'),
      ('Riesgos y protección', 'Permisos de aplicaciones y sesiones', 'Los permisos determinan a qué funciones'),
      ('Pensamiento crítico', 'Falacias de autoridad y popularidad', 'La falacia de autoridad aparece'),
      ('Evaluación integradora', 'Caso: detectar un conflicto de interés', 'Imagina que una publicación recomienda'),
    ];

    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.text(item.$2), findsOneWidget);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('six new lessons open with complete explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();

    final cases = [
      ('Fundamentos financieros', 'Presupuesto, gastos fijos y variables', 'Los gastos fijos suelen repetirse'),
      ('Blockchain', 'Finalidad y reorganizaciones de bloques', 'La finalidad describe el grado de confianza'),
      ('Información de mercado', 'Datos faltantes y calidad de conjuntos de datos', 'Los datos faltantes aparecen'),
      ('Riesgos y protección', 'Fraudes de soporte técnico y suplantación', 'Un estafador puede hacerse pasar'),
      ('Pensamiento crítico', 'Incertidumbre, intervalos y límites de las estimaciones', 'Una estimación resume lo que sugieren'),
      ('Evaluación integradora', 'Caso: verificar la identidad de una entidad', 'Imagina que recibes un mensaje'),
    ];

    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.text(item.$2), findsOneWidget);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('six additional unique lessons open with full explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();

    final cases = [
      ('Fundamentos financieros', 'Impuestos y registros financieros personales', 'Los ingresos, gastos y operaciones pueden tener implicaciones tributarias'),
      ('Blockchain', 'Privacidad y transparencia en cadenas públicas', 'Muchas cadenas públicas permiten que cualquier persona consulte'),
      ('Información de mercado', 'Promedios, medianas y valores atípicos', 'La media se calcula sumando los valores'),
      ('Riesgos y protección', 'Dispositivos compartidos y redes públicas', 'En un equipo compartido'),
      ('Pensamiento crítico', 'Muestras autoseleccionadas y encuestas en línea', 'Una encuesta abierta en internet'),
      ('Evaluación integradora', 'Caso: evaluar una noticia de ciberincidente', 'Lee una noticia ficticia'),
    ];

    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.text(item.$2), findsOneWidget);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('new lessons have explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    final cases = [
      ('Fundamentos financieros', 'Fondo para imprevistos', 'Un fondo para imprevistos es una reserva'),
      ('Blockchain', 'Estándares de tokens', 'Un estándar de tokens define'),
      ('Información de mercado', 'Frecuencia de muestreo', 'La frecuencia de muestreo indica'),
      ('Riesgos y protección', 'Garantías y reclamaciones del consumidor', 'Una garantía comercial establece'),
      ('Pensamiento crítico', 'Tasas base y contexto', 'La tasa base es la frecuencia'),
      ('Evaluación integradora', 'Caso: distinguir gastos previstos e imprevistos', 'En un hogar ficticio'),
    ];
    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('new topics open with explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    final cases = [
      ('Fundamentos financieros', 'Interés simple y compuesto', 'En el interés simple'),
      ('Blockchain', 'Oferta circulante y oferta total', 'La oferta circulante estima'),
      ('Información de mercado', 'Porcentajes y puntos porcentuales', 'Si una proporción pasa'),
      ('Riesgos y protección', 'Lectura de comisiones y costos', 'Una tarifa anunciada'),
      ('Pensamiento crítico', 'Gráficos con ejes truncados', 'Un eje vertical'),
      ('Evaluación integradora', 'Caso: comparar porcentajes en un informe', 'Un informe ficticio'),
    ];
    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('new curriculum topics have explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    final cases = [
      ('Fundamentos financieros', 'Inflación: nominal y real', 'Si el ingreso sube 5 %'),
      ('Blockchain', 'Inmutabilidad y correcciones', 'En un registro distribuido'),
      ('Información de mercado', 'Datos ajustados por estacionalidad', 'Las ventas pueden variar'),
      ('Riesgos y protección', 'Plazos de cancelación y renovación', 'Un servicio ficticio'),
      ('Pensamiento crítico', 'Diferencia entre error y precisión', 'Una medición puede repetirse'),
      ('Evaluación integradora', 'Caso: comparar ingresos y precios', 'En un caso ficticio'),
    ];
    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('planificación y lectura de datos: nuevas lecciones', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    final cases = [
      ('Fundamentos financieros', 'Presupuesto anual y gastos irregulares', 'Un gasto anual conocido'),
      ('Blockchain', 'Identificadores de transacciones', 'Un identificador permite'),
      ('Información de mercado', 'Revisiones de datos publicados', 'Una institución puede'),
      ('Riesgos y protección', 'Reembolsos y condiciones de devolución', 'Cancelar puede impedir'),
      ('Pensamiento crítico', 'Tamaño del intervalo de confianza', 'Un intervalo más ancho'),
      ('Evaluación integradora', 'Caso: revisar un informe provisional', 'Un informe ficticio estima'),
    ];
    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('new distinct lessons show explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    final cases = [
      ('Fundamentos financieros', 'Depreciación de bienes duraderos', 'Un equipo ficticio'),
      ('Blockchain', 'Marcas de tiempo en registros', 'Una marca de tiempo'),
      ('Información de mercado', 'Índices con base 100', 'Si un índice ficticio'),
      ('Riesgos y protección', 'Conservación de comprobantes', 'Un recibo con fecha'),
      ('Pensamiento crítico', 'Definiciones operativas', 'Si dos informes definen'),
      ('Evaluación integradora', 'Caso: comparar definiciones de un indicador', 'Un informe cuenta visitas'),
    ];
    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });
  testWidgets('six further unique lessons open with complete explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    final cases = [
      ('Fundamentos financieros', 'Balance personal: activos y pasivos', 'Un balance personal resume'),
      ('Blockchain', 'Bifurcaciones de protocolo', 'Una bifurcación ocurre'),
      ('Información de mercado', 'Datos de cierre y zonas horarias', 'Dos proveedores pueden'),
      ('Riesgos y protección', 'Interrupciones y continuidad del servicio', 'Una plataforma puede experimentar'),
      ('Pensamiento crítico', 'Jerarquía y trazabilidad de la evidencia', 'Una afirmación es más verificable'),
      ('Evaluación integradora', 'Caso: elaborar un balance personal ficticio', 'Caso ficticio: una persona'),
    ];
    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });
  testWidgets('final six curriculum lessons open with complete explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    final cases = [
      ('Fundamentos financieros', 'Liquidez y solvencia personal', 'La liquidez describe'),
      ('Blockchain', 'Redes públicas y permisionadas', 'En una red pública'),
      ('Información de mercado', 'Unidades, escalas y normalización', 'No compares directamente'),
      ('Riesgos y protección', 'Dependencia de proveedores externos', 'Una aplicación puede depender'),
      ('Pensamiento crítico', 'Hipótesis comprobables y falsabilidad', 'Una hipótesis comprobable'),
      ('Evaluación integradora', 'Caso: revisar un informe de reservas ficticio', 'Un informe ficticio declara'),
    ];
    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('dictionary includes additional distinct foundational concepts', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Seguridad').last);
    await tester.pumpAndSettle();
    final scroll = find.descendant(of: find.byType(SafetyPage), matching: find.byType(Scrollable)).first;
    for (final term in ['Hash criptográfico', 'Árbol de Merkle', 'Prueba de reservas', 'Patrimonio neto', 'Riesgo sistémico', 'Diversificación']) {
      await tester.scrollUntilVisible(find.text(term), 350, scrollable: scroll);
      expect(find.text(term), findsOneWidget);
    }
  });



  testWidgets('six additional curriculum lessons open with complete explanations', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    final cases = [
      ('Fundamentos financieros', 'Riesgo de concentración en las finanzas personales', 'La concentración aparece'),
      ('Blockchain', 'Stablecoins: respaldo y riesgo de paridad', 'Una stablecoin intenta'),
      ('Información de mercado', 'Brechas y discontinuidades en series de datos', 'Una brecha es'),
      ('Riesgos y protección', 'Riesgo de concentración y dependencia', 'La concentración puede'),
      ('Pensamiento crítico', 'Sesgo retrospectivo', 'El sesgo retrospectivo aparece'),
      ('Evaluación integradora', 'Caso: límites de una simulación histórica', 'Un simulador histórico puede'),
    ];
    for (final item in cases) {
      await _openLessonInModule(tester, item.$1, item.$2);
      expect(find.textContaining(item.$3), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('lab exposes all 102 topics and completes all 100 guided scenarios', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();

    final labScroll = find.descendant(of: find.byType(ConceptsPage), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(
      find.text('ELIGE QUÉ QUIERES APRENDER'),
      300,
      scrollable: labScroll,
    );
    await tester.pumpAndSettle();
    expect(find.byType(ChoiceChip), findsNWidgets(102));

    await tester.scrollUntilVisible(
      find.text('Evaluación desglosada por subgrupos sintéticos'),
      300,
      scrollable: labScroll,
    );
    await tester.ensureVisible(find.text('Evaluación desglosada por subgrupos sintéticos').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Evaluación desglosada por subgrupos sintéticos').first);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('PROFESOR EN EL GRÁFICO'),
      300,
      scrollable: labScroll,
    );
    await tester.pumpAndSettle();
    expect(find.text('Evaluación desglosada por subgrupos sintéticos'), findsWidgets);

    final help = find.byTooltip('Ayuda sobre Evaluación desglosada por subgrupos sintéticos');
    await tester.ensureVisible(help);
    await tester.tap(help);
    await tester.pumpAndSettle();
    expect(find.text('QUÉ ESTÁS OBSERVANDO'), findsOneWidget);
    await tester.tap(find.text('Entendido'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('PRÁCTICA GUIADA'),
      300,
      scrollable: labScroll,
    );
    await tester.pumpAndSettle();
    final practiceCard = find.ancestor(
      of: find.text('PRÁCTICA GUIADA'),
      matching: find.byType(Card),
    ).first;

    for (var index = 0; index < 100; index++) {
      expect(find.textContaining('EJERCICIO ${index + 1} ·'), findsOneWidget);
      final option = find.descendant(
        of: practiceCard,
        matching: find.byType(OutlinedButton),
      ).first;
      await tester.ensureVisible(option);
      await tester.tap(option);
      await tester.pumpAndSettle();
      expect(
        find.text('INTERPRETACIÓN CORRECTA').evaluate().isNotEmpty ||
            find.text('REVISEMOS EL RAZONAMIENTO').evaluate().isNotEmpty,
        isTrue,
      );

      final next = find.text(index == 99 ? 'Repetir práctica' : 'Siguiente caso');
      await tester.ensureVisible(next);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }

    expect(find.text('100/100'), findsOneWidget);
    expect(find.text('Reiniciar práctica'), findsOneWidget);
  });

}