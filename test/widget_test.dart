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
  await tester.ensureVisible(find.text(module));
  await tester.pumpAndSettle();
  await tester.tap(find.text(module));
  await tester.pumpAndSettle();
  final title = find.text(lesson);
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
    expect(find.text('Practica con escenarios ficticios'), findsOneWidget);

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

  testWidgets('simulated trading lab opens an interactive educational chart', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    expect(find.text('Terminal de práctica'), findsOneWidget);
    expect(find.text('PAR DE DIVISAS DE EJEMPLO'), findsOneWidget);
    expect(find.text('PROFESOR EN EL GRÁFICO'), findsOneWidget);
    expect(find.text('Velas japonesas'), findsWidgets);
    expect(find.textContaining('Una vela resume cuatro datos'), findsOneWidget);
    await tester.ensureVisible(find.text('Soporte: zona de observación').last);
    await tester.tap(find.text('Soporte: zona de observación').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('Un soporte es una zona histórica'), findsOneWidget);
    expect(find.textContaining('no una instrucción de compra'), findsOneWidget);
    expect(find.text('DEMO'), findsOneWidget);
    expect(find.text('Reproducir'), findsOneWidget);
    expect(find.text('Avanzar vela'), findsOneWidget);
  });

  testWidgets('guided lab practice checks chart interpretation and explains feedback', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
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
    expect(find.text('1 / 120 lecciones'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Progreso').last);
    await tester.pumpAndSettle();
    expect(find.text('1 / 120 lecciones'), findsOneWidget);

    await tester.ensureVisible(find.text('Reiniciar progreso'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reiniciar progreso'));
    await tester.pumpAndSettle();
    expect(find.text('0 / 120 lecciones'), findsOneWidget);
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
    await tester.ensureVisible(find.text('Pensamiento crítico'));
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
      scrollable: find.byType(Scrollable).last,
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
      scrollable: find.byType(Scrollable).last,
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
      scrollable: find.byType(Scrollable).last,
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
    final scroll = find.byType(Scrollable).last;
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

  testWidgets('lab contains five new non-duplicated advanced interpretation scenarios', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Cuerpo y mechas de las velas',
      'Marcos temporales',
      'Volumen y procedencia',
      'Diferencial y costes',
      'Noticias y atribución causal',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    expect(find.text('PRÁCTICA GUIADA'), findsOneWidget);
    expect(find.text('Compara cuerpo y mechas'), findsOneWidget);
    expect(find.textContaining('EJERCICIO 1'), findsOneWidget);
  });

  testWidgets('contextual lightbulbs explain the selected topic and guide without revealing answers', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Ayuda sobre Velas japonesas'));
    await tester.pumpAndSettle();
    expect(find.text('QUÉ ESTÁS OBSERVANDO'), findsOneWidget);
    expect(find.text('CÓMO COMPRENDERLO'), findsOneWidget);
    await tester.tap(find.text('Entendido'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Pista para Lee el rango de una vela'));
    await tester.pumpAndSettle();
    expect(find.text('Pista para este ejercicio'), findsOneWidget);
    expect(find.textContaining('Esta pista no revela la respuesta.'), findsOneWidget);
    await tester.tap(find.text('Volver al ejercicio'));
    await tester.pumpAndSettle();
  });

  testWidgets('lab includes five new multi-variable interpretation cases', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Comparación normalizada',
      'Correlación y variables externas',
      'Muestreo y sesgo de selección',
      'Cobertura y profundidad de datos',
      'Discrepancias entre proveedores',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    for (final title in [
      'Compara series con bases distintas',
      'Distingue correlación de causalidad',
      'Detecta una muestra sesgada',
      'Evalúa profundidad y cobertura',
      'Resuelve evidencia contradictoria',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });


  testWidgets('automatic contextual hint appears for a new practice situation and can be dismissed', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();

    expect(find.text('Nueva situación de práctica'), findsOneWidget);
    expect(find.text('Entender'), findsOneWidget);
    await tester.tap(find.text('Entender'));
    await tester.pumpAndSettle();
    expect(find.text('Pista para este ejercicio'), findsOneWidget);
    await tester.tap(find.text('Volver al ejercicio'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Cerrar ayuda automática'));
    await tester.pumpAndSettle();
    expect(find.text('Nueva situación de práctica'), findsNothing);
  });

  testWidgets('lab includes five advanced data integrity and chart interpretation topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();

    for (final title in [
      'Marcas de tiempo y zonas horarias',
      'Series ajustadas y eventos corporativos',
      'Escalas lineales y logarítmicas',
      'Sesiones, cierres y discontinuidades',
      'Indicadores derivados y sensibilidad',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab adds five distinct statistical interpretation topics and scenarios', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Distribuciones y forma de los datos',
      'Valores atípicos y robustez',
      'Suavizado y medias móviles descriptivas',
      'Variabilidad muestral e incertidumbre',
      'Pruebas de hipótesis y valor p',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    for (final title in [
      'Compara formas de distribución',
      'Investiga un valor atípico',
      'Evalúa un suavizado',
      'Interpreta incertidumbre muestral',
      'Lee un valor p con cautela',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab includes five distinct statistical measurement and inference topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Percentiles y rango intercuartílico',
      'Varianza y desviación estándar',
      'Distribuciones de probabilidad',
      'Intervalos de confianza',
      'Comparaciones múltiples y falsos positivos',
      'Interpreta un percentil',
      'Compara medidas de dispersión',
      'Revisa un modelo probabilístico',
      'Lee un intervalo de confianza',
      'Detecta comparaciones múltiples',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab includes five distinct time-series and regression diagnostics topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Autocorrelación y dependencia temporal',
      'Estacionalidad y patrones recurrentes',
      'Tendencia lineal y límites de extrapolación',
      'Regresión descriptiva y variables omitidas',
      'Residuos y diagnóstico de ajuste',
      'Detecta dependencia temporal',
      'Reconoce un patrón estacional',
      'Limita una extrapolación',
      'Examina variables omitidas',
      'Lee los residuos de un modelo',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });


  testWidgets('lab adds five unique time-series stability and data-quality scenarios', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Estacionariedad y estabilidad estadística',
      'Cambios estructurales y puntos de cambio',
      'Mecanismos de datos ausentes',
      'Interpolación e imputación documentada',
      'Bootstrap y remuestreo',
      'Evalúa la estabilidad de una serie',
      'Identifica un cambio estructural',
      'Investiga el patrón de datos ausentes',
      'Distingue interpolación e imputación',
      'Comprende el remuestreo bootstrap',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab includes measurement and model evaluation topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Estandarización de variables',
      'Error de medición y calibración',
      'Validación cruzada',
      'Sobreajuste y generalización',
      'Métricas de error descriptivo',
      'Compara variables estandarizadas',
      'Detecta un sesgo de medición',
      'Evita la fuga temporal',
      'Reconoce el sobreajuste',
      'Interpreta el error cuadrático',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });


  testWidgets('lab includes five distinct sampling and inference topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Sesgo de selección',
      'Paradoja de Simpson',
      'Correlación parcial',
      'Potencia estadística',
      'Tamaño del efecto',
      'Detecta sesgo de selección',
      'Reconoce la paradoja de Simpson',
      'Interpreta correlación parcial',
      'Evalúa la potencia',
      'Distingue magnitud y significación',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab includes prediction and model diagnostics topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Intervalos de predicción',
      'Heterocedasticidad',
      'Colinealidad entre variables',
      'Intervalos de confianza simultáneos',
      'Sensibilidad a supuestos',
      'Distingue predicción y media',
      'Detecta varianza cambiante',
      'Examina predictores relacionados',
      'Evalúa cobertura conjunta',
      'Comprueba la sensibilidad',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab includes dependence and sampling topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Funciones de autocorrelación parcial',
      'Pruebas de permutación',
      'Estimación de densidad',
      'Sesgo de supervivencia',
      'Datos censurados',
      'Interpreta autocorrelación parcial',
      'Revisa una permutación',
      'Compara densidades',
      'Detecta supervivencia',
      'Reconoce censura',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab adds five unique aggregation and data provenance topics with guided scenarios', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Agregación y composición de grupos',
      'Denominadores y tasas comparables',
      'Estimadores robustos y sensibilidad a valores extremos',
      'Versiones históricas y datos revisados',
      'Ventanas de eventos y atribución',
      'Analiza una agregación engañosa',
      'Comprueba el denominador',
      'Evalúa un estimador robusto',
      'Compara versiones de un conjunto de datos',
      'Delimita una ventana de evento',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });


  testWidgets('lab includes five unique data integrity topics and guided scenarios', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Fuga de información entre conjuntos',
      'Sesgo de anticipación y disponibilidad temporal',
      'Frecuencia de muestreo y reglas de agregación',
      'Valores nominales, reales e inflación',
      'Unidades, porcentajes y puntos porcentuales',
      'Detecta información futura filtrada',
      'Reconoce el sesgo de anticipación',
      'Compara frecuencias de agregación',
      'Distingue valores nominales y reales',
      'Verifica unidades y conversiones',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });


  testWidgets('lab adds five unique measurement, uncertainty and privacy topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Sesgo de medición diferencial y no diferencial',
      'Redondeo y precisión numérica',
      'Propagación de incertidumbre',
      'Falacia ecológica y datos agregados',
      'Privacidad estadística y divulgación de datos',
      'Detecta medición diferencial',
      'Revisa el redondeo acumulado',
      'Propaga la incertidumbre',
      'Evita la falacia ecológica',
      'Evalúa el riesgo de reidentificación',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });


  testWidgets('lab adds five unique historical return and chart interpretation topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Rendimiento simple y periodo de referencia',
      'Rendimientos compuestos y secuencia temporal',
      'Drawdown histórico y recuperación',
      'Ejes truncados y escalas engañosas',
      'Histogramas y elección de intervalos',
      'Calcula un rendimiento simple',
      'Distingue composición de suma',
      'Identifica un drawdown',
      'Detecta un eje truncado',
      'Compara intervalos de histograma',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });


  testWidgets('lab adds five unique benchmark, stress testing and reproducibility topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Selección de referencias comparables',
      'Cambios en la población de referencia',
      'Pruebas de estrés y pronósticos',
      'Reproducibilidad y semillas aleatorias',
      'Linaje de datos y registro de transformaciones',
      'Elige una referencia pertinente',
      'Detecta un cambio de composición',
      'Distingue estrés de pronóstico',
      'Revisa una ejecución reproducible',
      'Reconstruye el recorrido de los datos',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab adds five unique classification evaluation topics and guided scenarios', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Matriz de confusión',
      'Precisión positiva y exhaustividad',
      'Falsos positivos y falsos negativos',
      'Calibración de probabilidades',
      'Deriva de etiquetas y criterios de clasificación',
      'Interpreta una matriz de confusión',
      'Distingue precisión y exhaustividad',
      'Clasifica los dos tipos de error',
      'Evalúa la calibración',
      'Detecta un cambio en las etiquetas'
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('lab adds five unique classification distribution and baseline topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Cambio de prevalencia entre conjuntos',
      'Cambio de distribución de variables',
      'Promedios macro y micro en clasificación',
      'Métricas dependientes del umbral',
      'Línea base y clasificador de referencia',
      'Compara la prevalencia de dos conjuntos',
      'Identifica un cambio en las variables',
      'Distingue promedios macro y micro',
      'Reconoce el efecto del umbral',
      'Evalúa una línea base'
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });


  testWidgets('lab adds five unique validation and label quality topics', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laboratorio').last);
    await tester.pumpAndSettle();
    for (final title in [
      'Validación cruzada agrupada',
      'Validación cruzada anidada',
      'Acuerdo entre evaluadores y kappa',
      'Ruido y errores en las etiquetas',
      'Evaluación desglosada por subgrupos sintéticos',
      'Separa grupos en la validación',
      'Distingue los ciclos de validación',
      'Interpreta el acuerdo entre evaluadores',
      'Detecta ruido en las etiquetas',
      'Compara resultados por subgrupos',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
  });

}