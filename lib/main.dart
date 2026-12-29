import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'dart:ui' show FontFeature;
import 'dart:math' as math;
import 'package:flutter/services.dart';

void main() => runApp(const EduTradingApp());

const navy = Color(0xFF0B1220);
const panel = Color(0xFF151F30);
const teal = Color(0xFF21C7B7);
const muted = Color(0xFF9AA8BA);

class Lesson {
  const Lesson(this.title, this.description);
  final String title, description;
}

class Module {
  const Module(this.title, this.description, this.lessons);
  final String title, description;
  final List<Lesson> lessons;
}

const modules = <Module>[
  Module('Fundamentos financieros', 'Conceptos básicos del dinero y los activos digitales.', [
    Lesson('Qué es el dinero', 'Funciones del dinero, medios de intercambio y reserva de valor.'),
    Lesson('Activos digitales', 'Qué son y en qué se diferencian de otros activos.'),
    Lesson('Bitcoin', 'Origen, propósito general y límites de su diseño.'),
    Lesson('Ethereum', 'Red programable y contratos inteligentes.'),
    Lesson('Riesgo y volatilidad', 'Por qué el valor puede cambiar rápidamente y no está garantizado.'),
    Lesson('Presupuesto y ahorro', 'Cómo organizar ingresos, gastos, ahorro y prioridades financieras.'),
    Lesson('Inflación y poder adquisitivo', 'Cómo cambia la capacidad de compra del dinero con el tiempo.'),
    Lesson('Flujo de caja personal', 'Diferencia entre ingresos, gastos y disponibilidad de dinero.'),
    Lesson('Costo de oportunidad', 'Comprende qué se deja de lado al elegir entre alternativas.'),
    Lesson('Objetivos financieros y planificación', 'Cómo definir metas realistas, plazos y prioridades.'),
    Lesson('Deuda, intereses y costo total', 'Comprende cómo se acumulan las obligaciones y cómo leer su costo total.'),
    Lesson('Protección del consumidor y contratos', 'Reconoce información esencial, derechos y condiciones en servicios financieros.'),
    Lesson('Presupuesto, gastos fijos y variables', 'Distingue compromisos regulares de gastos que cambian y aprende a registrar ambos.'),
    Lesson('Impuestos y registros financieros personales', 'Reconoce por qué conviene conservar registros y consultar reglas tributarias oficiales.'),
    Lesson('Fondo para imprevistos', 'Distingue gastos previsibles de emergencias.'),
    Lesson('Interés simple y compuesto', 'Distingue dos formas de calcular intereses.'),
    Lesson('Inflación: nominal y real', 'Distingue el cambio nominal del poder adquisitivo real.'),
    Lesson('Presupuesto anual y gastos irregulares', 'Distribuye gastos anuales previsibles en un presupuesto mensual.'),
    Lesson('Depreciación de bienes duraderos', 'Comprende cómo el desgaste afecta al valor contable de un bien.'),
    Lesson('Balance personal: activos y pasivos', 'Organiza una fotografía de lo que se posee y lo que se debe.'),
    Lesson('Liquidez y solvencia personal', 'Distingue la capacidad de cubrir pagos próximos de la situación patrimonial general.'),
    Lesson('Riesgo de concentración en las finanzas personales', 'Comprende por qué depender de una sola fuente de ingresos o mantener todos los recursos comprometidos en una sola obligación puede aumentar la vulnerabilidad.'),
  ]),
  Module('Blockchain', 'Comprende la tecnología de registros compartidos.', [
    Lesson('Bloques y transacciones', 'Cómo se agrupan y enlazan registros.'),
    Lesson('Nodos y consenso', 'Cómo una red distribuida acuerda el estado de su registro.'),
    Lesson('Claves criptográficas', 'Qué hacen las claves públicas y privadas y por qué deben protegerse.'),
    Lesson('Contratos inteligentes', 'Programas que ejecutan reglas predefinidas en una red.'),
    Lesson('Escalabilidad y comisiones', 'Por qué las redes tienen límites de capacidad y costes variables.'),
    Lesson('Gobernanza y actualizaciones', 'Cómo se proponen, revisan y adoptan cambios en un protocolo.'),
    Lesson('Prueba de trabajo y participación', 'Dos familias de mecanismos de consenso y sus compromisos.'),
    Lesson('Contratos inteligentes y auditorías', 'Qué revisa una auditoría de código y cuáles son sus límites.'),
    Lesson('Oráculos y datos externos', 'Cómo una blockchain recibe información que ocurre fuera de la red.'),
    Lesson('Puentes entre cadenas y riesgos', 'Cómo se comunican redes distintas y por qué esa conexión añade riesgos.'),
    Lesson('Gobernanza y concentración de poder', 'Analiza quién puede proponer cambios y cómo se distribuye la influencia en una red.'),
    Lesson('Finalidad y reorganizaciones de bloques', 'Comprende cuándo una transacción se considera confirmada y por qué pueden cambiar registros recientes.'),
    Lesson('Privacidad y transparencia en cadenas públicas', 'Distingue la visibilidad de los registros de la identidad de las personas.'),
    Lesson('Estándares de tokens', 'Comprende qué reglas comunes describen ciertos tokens.'),
    Lesson('Oferta circulante y oferta total', 'Diferencia dos medidas de cantidad de tokens.'),
    Lesson('Inmutabilidad y correcciones', 'Comprende cómo se corrigen registros sin borrar su historial.'),
    Lesson('Identificadores de transacciones', 'Comprende qué representa un identificador de registro.'),
    Lesson('Marcas de tiempo en registros', 'Distingue la hora registrada de la hora de un hecho externo.'),
    Lesson('Bifurcaciones de protocolo', 'Distingue cambios compatibles de divisiones de reglas en una red.'),
    Lesson('Redes públicas y permisionadas', 'Compara quién puede consultar o validar registros según las reglas de una red.'),
    Lesson('Stablecoins: respaldo y riesgo de paridad', 'Analiza qué significa que un token intente mantener una referencia de valor y por qué esa referencia puede fallar.'),
  ]),
  Module('Información de mercado', 'Aprende a describir datos sin convertirlos en instrucciones operativas.', [
    Lesson('Precio y capitalización', 'Qué representan estas cifras y qué no permiten concluir.'),
    Lesson('Velas y temporalidades', 'Cómo representan datos históricos de apertura, máximo, mínimo y cierre.'),
    Lesson('Volumen y liquidez', 'Qué miden y cuáles son sus limitaciones.'),
    Lesson('Tendencias y rangos', 'Cómo describir movimientos pasados sin asumir que continuarán.'),
    Lesson('Fuentes y calidad de datos', 'Cómo detectar datos incompletos, retrasados o poco fiables.'),
    Lesson('Diferencial entre precios', 'Qué significa que existan cotizaciones distintas y cuáles son sus límites.'),
    Lesson('Datos manipulados o incompletos', 'Cómo detectar anomalías y límites en conjuntos de datos.'),
    Lesson('Liquidez y profundidad', 'Diferencia entre facilidad de intercambio y volumen disponible en un registro.'),
    Lesson('Deslizamiento y calidad de ejecución', 'Por qué una cotización observada puede diferir de un resultado registrado.'),
    Lesson('Fuentes primarias y datos secundarios', 'Distingue documentos originales de análisis que los interpretan o reproducen.'),
    Lesson('Indicadores, métricas y evidencia', 'Diferencia una cifra descriptiva de una prueba suficiente para sostener una conclusión.'),
    Lesson('Datos faltantes y calidad de conjuntos de datos', 'Identifica valores ausentes, sesgos de recopilación y límites de interpretación.'),
    Lesson('Promedios, medianas y valores atípicos', 'Compara medidas estadísticas y observa cómo valores extremos afectan una media.'),
    Lesson('Frecuencia de muestreo', 'Examina cómo la frecuencia de observación cambia una serie de datos.'),
    Lesson('Porcentajes y puntos porcentuales', 'Distingue cambios relativos de diferencias entre porcentajes.'),
    Lesson('Datos ajustados por estacionalidad', 'Reconoce por qué ciertos informes separan patrones de calendario.'),
    Lesson('Revisiones de datos publicados', 'Reconoce por qué una cifra histórica puede cambiar tras su publicación.'),
    Lesson('Índices con base 100', 'Interpreta un índice estadístico respecto a su periodo base.'),
    Lesson('Datos de cierre y zonas horarias', 'Reconoce cómo el horario de corte afecta la comparación de series.'),
    Lesson('Unidades, escalas y normalización', 'Comprueba que las cifras estén expresadas en unidades compatibles antes de compararlas.'),
    Lesson('Brechas y discontinuidades en series de datos', 'Reconoce saltos, periodos sin observaciones y cambios de metodología que pueden alterar la lectura de una gráfica.'),
  ]),
  Module('Riesgos y protección', 'Identifica peligros frecuentes del ecosistema digital.', [
    Lesson('Volatilidad extrema', 'Por qué los cambios de valor pueden ser rápidos e impredecibles.'),
    Lesson('Estafas y falsas promesas', 'Señales de alerta en ofertas de ganancias garantizadas.'),
    Lesson('Phishing', 'Cómo reconocer mensajes y sitios que intentan robar información.'),
    Lesson('Custodia y seguridad', 'Principios generales para proteger datos y cuentas.'),
    Lesson('Regulación y edad', 'Por qué los servicios financieros pueden tener restricciones legales y de edad.'),
    Lesson('Riesgo de contraparte', 'Qué puede ocurrir cuando dependes de una empresa o intermediario.'),
    Lesson('Ingeniería social', 'Cómo los engaños manipulan la confianza y la urgencia.'),
    Lesson('Privacidad y huella digital', 'Qué información puede quedar expuesta en servicios y redes públicas.'),
    Lesson('Autenticación multifactor', 'Capas adicionales de protección y sus limitaciones.'),
    Lesson('Seguridad de dispositivos', 'Actualizaciones, permisos y protección de equipos personales.'),
    Lesson('Copias de seguridad y recuperación de cuentas', 'Aprende principios para recuperar información sin exponer secretos.'),
    Lesson('Permisos de aplicaciones y sesiones', 'Revisa accesos concedidos y comprende cómo cerrar sesiones que ya no necesitas.'),
    Lesson('Fraudes de soporte técnico y suplantación', 'Reconoce contactos falsos que simulan ser personal de ayuda o seguridad.'),
    Lesson('Dispositivos compartidos y redes públicas', 'Identifica precauciones al usar equipos compartidos o conexiones que no controlas.'),
    Lesson('Garantías y reclamaciones del consumidor', 'Distingue una garantía comercial de una promesa publicitaria.'),
    Lesson('Lectura de comisiones y costos', 'Identifica costos explícitos e implícitos en documentos.'),
    Lesson('Plazos de cancelación y renovación', 'Identifica fechas y condiciones de renovación en contratos de servicios.'),
    Lesson('Reembolsos y condiciones de devolución', 'Distingue el reembolso de la cancelación de un servicio.'),
    Lesson('Conservación de comprobantes', 'Reconoce la utilidad de conservar recibos y documentos de servicios.'),
    Lesson('Interrupciones y continuidad del servicio', 'Comprende que la disponibilidad de un servicio puede verse afectada por incidentes.'),
    Lesson('Dependencia de proveedores externos', 'Identifica cómo un servicio puede depender de empresas e infraestructuras de terceros.'),
    Lesson('Riesgo de concentración y dependencia', 'Identifica cómo una exposición concentrada en una sola entidad, servicio o tecnología puede amplificar el impacto de un incidente.'),
  ]),
  Module('Pensamiento crítico', 'Evalúa afirmaciones y evita decisiones basadas en presión o rumores.', [
    Lesson('Probabilidad e incertidumbre', 'Diferencia entre posibilidad, probabilidad y certeza.'),
    Lesson('Sesgos cognitivos', 'Reconoce FOMO, exceso de confianza y sesgo de confirmación.'),
    Lesson('Verificar fuentes', 'Contrasta autoría, fecha, evidencia y conflictos de interés.'),
    Lesson('Desinformación y manipulación', 'Cómo reconocer afirmaciones engañosas y contenido fuera de contexto.'),
    Lesson('Conflictos de interés', 'Cómo identificar incentivos que pueden sesgar una recomendación.'),
    Lesson('Pensamiento probabilístico', 'Cómo interpretar tasas, muestras pequeñas y márgenes de error.'),
    Lesson('Sesgo de confirmación y supervivencia', 'Cómo las muestras visibles pueden distorsionar una conclusión.'),
    Lesson('Correlación y causalidad', 'Por qué dos variables relacionadas no demuestran una causa.'),
    Lesson('Tamaño de muestra y representatividad', 'Evalúa si los datos observados reflejan adecuadamente a la población.'),
    Lesson('Falacias de autoridad y popularidad', 'Identifica por qué fama, cargo o número de seguidores no sustituyen la evidencia.'),
    Lesson('Incertidumbre, intervalos y límites de las estimaciones', 'Interpreta rangos y reconoce por qué una estimación no es una certeza.'),
    Lesson('Muestras autoseleccionadas y encuestas en línea', 'Analiza por qué las respuestas voluntarias pueden no representar a toda una población.'),
    Lesson('Tasas base y contexto', 'Interpreta una afirmación considerando la frecuencia general del fenómeno.'),
    Lesson('Gráficos con ejes truncados', 'Reconoce cómo la escala influye en la interpretación visual.'),
    Lesson('Diferencia entre error y precisión', 'Distingue la cercanía al valor real de la consistencia de las mediciones.'),
    Lesson('Tamaño del intervalo de confianza', 'Interpreta la amplitud de un intervalo estadístico.'),
    Lesson('Definiciones operativas', 'Examina cómo una definición determina lo que mide un estudio.'),
    Lesson('Jerarquía y trazabilidad de la evidencia', 'Evalúa si una afirmación puede rastrearse hasta sus pruebas originales.'),
    Lesson('Hipótesis comprobables y falsabilidad', 'Distingue una afirmación que puede ponerse a prueba de otra que evita toda comprobación.'),
    Lesson('Sesgo retrospectivo', 'Distingue lo que podía conocerse antes de un acontecimiento de lo que parece obvio después de conocer el resultado.'),
  ]),
  Module('Evaluación integradora', 'Demuestra comprensión de los conceptos y sus riesgos.', [
    Lesson('Caso: volatilidad', 'Describe una serie ficticia y explica por qué no predice el futuro.'),
    Lesson('Caso: fraude', 'Identifica señales de alerta en una oferta ficticia.'),
    Lesson('Evaluación final', 'Repasa los conceptos esenciales de todos los módulos.'),
    Lesson('Caso: evaluar una afirmación', 'Aplica criterios de evidencia, contexto, riesgo y verificación.'),
    Lesson('Caso: verificar una fuente', 'Distingue una fuente primaria de una publicación que solo la repite.'),
    Lesson('Caso: analizar una interrupción', 'Evalúa causas, impacto, evidencia y límites de un informe técnico.'),
    Lesson('Caso: evaluar una auditoría', 'Distingue el alcance de una revisión técnica de una garantía absoluta.'),
    Lesson('Caso: comparar dos informes', 'Compara metodología, fecha, evidencia y limitaciones sin asumir conclusiones.'),
    Lesson('Caso: investigar una afirmación viral', 'Rastrea el origen, verifica pruebas y separa hechos de interpretaciones.'),
    Lesson('Caso: detectar un conflicto de interés', 'Examina incentivos, transparencia y evidencia en una recomendación ficticia.'),
    Lesson('Caso: verificar la identidad de una entidad', 'Comprueba la identidad legal y evita confiar en perfiles o contactos suplantados.'),
    Lesson('Caso: evaluar una noticia de ciberincidente', 'Separa hechos confirmados, declaraciones y aspectos aún no verificados en una noticia ficticia.'),
    Lesson('Caso: distinguir gastos previstos e imprevistos', 'Clasifica gastos de un presupuesto ficticio y explica la diferencia.'),
    Lesson('Caso: comparar porcentajes en un informe', 'Interpreta un cambio porcentual en un informe ficticio.'),
    Lesson('Caso: comparar ingresos y precios', 'Compara cambios nominales con cambios en poder adquisitivo.'),
    Lesson('Caso: revisar un informe provisional', 'Identifica cambios entre versiones de un informe ficticio.'),
    Lesson('Caso: comparar definiciones de un indicador', 'Detecta diferencias de definición antes de comparar dos informes.'),
    Lesson('Caso: elaborar un balance personal ficticio', 'Calcula patrimonio neto y distingue valor registrado de liquidez.'),
    Lesson('Caso: revisar un informe de reservas ficticio', 'Examina alcance, fecha, metodología y limitaciones de un informe ilustrativo.'),
    Lesson('Caso: límites de una simulación histórica', 'Evalúa por qué un escenario reproducido con datos pasados no demuestra que un resultado futuro vaya a repetirse.'),
  ]),
];

const lessonDetails = <String, String>{
  'Caso: revisar un informe de reservas ficticio': 'Un informe ficticio declara reservas por 500 unidades en una fecha concreta. Para interpretarlo, identifica qué activos incluye, qué obligaciones considera, quién realizó la revisión, qué documentos examinó y qué limitaciones declaró. Una revisión acotada no equivale a una garantía absoluta.',
  'Hipótesis comprobables y falsabilidad': 'Una hipótesis comprobable especifica qué observación podría apoyarla o contradecirla. Si una afirmación se modifica cada vez que aparece evidencia contraria y nunca admite una prueba posible, no ofrece una explicación verificable.',
  'Dependencia de proveedores externos': 'Una aplicación puede depender de alojamiento, proveedores de identidad, redes o servicios de datos externos. Una interrupción en cualquiera de ellos puede afectar el servicio. Evalúa si existe documentación sobre dependencias, comunicación de incidentes y alternativas de continuidad.',
  'Unidades, escalas y normalización': 'No compares directamente cantidades expresadas en dólares, córdobas, unidades o miles. Normalizar exige documentar conversión, fecha del tipo de cambio, escala y método. Una conversión incorrecta puede crear diferencias aparentes que no existen.',
  'Redes públicas y permisionadas': 'En una red pública, la consulta suele estar abierta y la participación sigue reglas públicas del protocolo. En una red permisionada, ciertas funciones se reservan a participantes autorizados. Ningún modelo garantiza por sí mismo transparencia, seguridad o descentralización.',
  'Liquidez y solvencia personal': 'La liquidez describe la disponibilidad de recursos para atender obligaciones cercanas. La solvencia considera si el conjunto de activos puede respaldar las obligaciones a más largo plazo. Una persona puede tener bienes valiosos y, aun así, carecer de efectivo suficiente para un pago inmediato.',
  'Caso: elaborar un balance personal ficticio': 'Caso ficticio: una persona registra ahorros de 700 unidades, un equipo valorado en 300 y una deuda de 250. Sus activos suman 1,000 y su patrimonio neto es 750. Sin embargo, solo 700 están registrados como ahorro disponible; el equipo no es efectivo inmediato.',
  'Jerarquía y trazabilidad de la evidencia': 'Una afirmación es más verificable cuando identifica documentos, datos, método y fecha. Una publicación que repite otra fuente sin enlazar evidencia dificulta la comprobación. Registra qué dato respalda cada conclusión y qué aspectos siguen sin resolverse.',
  'Interrupciones y continuidad del servicio': 'Una plataforma puede experimentar mantenimiento, fallos técnicos o interrupciones externas. Un plan de continuidad describe cómo comunica incidentes, conserva registros y restablece servicios. La existencia de un plan no garantiza que nunca haya interrupciones.',
  'Datos de cierre y zonas horarias': 'Dos proveedores pueden publicar cierres distintos porque utilizan zonas horarias o ventanas de cálculo diferentes. Para compararlos, identifica la hora de corte, el calendario, la fuente y si los datos están expresados en la misma unidad.',
  'Bifurcaciones de protocolo': 'Una bifurcación ocurre cuando cambian las reglas de un protocolo. Algunas actualizaciones mantienen compatibilidad; otras pueden crear comunidades que siguen reglas distintas. Antes de interpretar un anuncio, revisa la documentación oficial, el alcance y el consenso de participantes.',
  'Balance personal: activos y pasivos': 'Un balance personal resume activos y pasivos en una fecha concreta. Si una persona registra activos por 4,000 unidades y obligaciones por 1,500, su patrimonio neto contable es 2,500. La cifra depende de valoraciones y puede cambiar; no equivale necesariamente a dinero disponible.',
  'Caso: comparar definiciones de un indicador': 'Un informe cuenta visitas y otro personas únicas. Aunque ambos publiquen cifras correctas, no miden lo mismo. Identifica la unidad de análisis y solicita datos comparables antes de concluir que existe una contradicción.',
  'Definiciones operativas': 'Si dos informes definen de manera distinta un usuario activo, sus cifras pueden diferir sin que uno sea falso. Antes de compararlos, revisa la definición, el periodo y la población.',
  'Conservación de comprobantes': 'Un recibo con fecha, concepto y monto ayuda a documentar una reclamación. Conserva copias de forma privada y consulta los canales oficiales del consumidor si existe una discrepancia.',
  'Índices con base 100': 'Si un índice ficticio vale 120 con base 100, su nivel está 20 % por encima de la base. Esto no significa que todos sus componentes hayan aumentado 20 % ni permite predecir el futuro.',
  'Marcas de tiempo en registros': 'Una marca de tiempo indica una referencia temporal del registro. No demuestra por sí sola cuándo ocurrió un hecho fuera de la red; también importan las reglas del protocolo y la fuente del dato.',
  'Depreciación de bienes duraderos': 'Un equipo ficticio de 600 unidades con vida útil de seis años y valor residual cero puede registrar 100 unidades de depreciación anual mediante el método lineal. Es una asignación contable, no un precio de venta garantizado.',
  'Caso: revisar un informe provisional': 'Un informe ficticio estima 100 unidades en marzo y luego revisa la cifra a 108 al recibir registros atrasados. La diferencia entre versiones no significa que el fenómeno haya crecido ocho unidades después de marzo. Comprueba fecha, metodología y motivo de revisión.',
  'Tamaño del intervalo de confianza': 'Un intervalo más ancho suele expresar menor precisión de una estimación bajo los mismos supuestos. El nivel de confianza describe el procedimiento estadístico, no una garantía de que una cifra individual sea correcta.',
  'Reembolsos y condiciones de devolución': 'Cancelar puede impedir cobros futuros sin devolver pagos anteriores. Las condiciones de reembolso dependen del contrato y de la legislación aplicable. Conserva los comprobantes y consulta las condiciones oficiales.',
  'Revisiones de datos publicados': 'Una institución puede publicar cifras provisionales y revisarlas cuando recibe datos adicionales. Conserva la fecha y versión del informe para distinguir una revisión de un cambio real del fenómeno.',
  'Identificadores de transacciones': 'Un identificador permite localizar un registro concreto en una red. No demuestra por sí solo la identidad de una persona ni la legitimidad de una operación. Su formato depende de la red.',
  'Presupuesto anual y gastos irregulares': 'Un gasto anual conocido puede dividirse entre los meses para estimar una reserva mensual. Por ejemplo, 120 unidades al año equivalen a 10 al mes. La fecha de pago y los ingresos disponibles también importan.',
  'Caso: comparar ingresos y precios': 'En un caso ficticio, un ingreso aumenta 5 % mientras una cesta de bienes aumenta 8 %. Aunque el ingreso nominal creció, permite comprar menos de esa cesta. La conclusión depende de los periodos y de la cesta comparada.',
  'Diferencia entre error y precisión': 'Una medición puede repetirse con resultados muy similares y aun así estar desviada del valor real. La precisión describe consistencia; la exactitud describe cercanía al valor de referencia.',
  'Plazos de cancelación y renovación': 'Un servicio ficticio se renueva cada mes salvo cancelación previa. El plazo y el procedimiento deben verificarse en el contrato. Una fecha de cobro no siempre coincide con el último día para cancelar.',
  'Datos ajustados por estacionalidad': 'Las ventas pueden variar por festividades o estaciones. Un ajuste estacional intenta separar esos patrones recurrentes para facilitar comparaciones. La serie ajustada es una estimación y puede revisarse.',
  'Inmutabilidad y correcciones': 'En un registro distribuido, una corrección puede aparecer como un nuevo registro vinculado al anterior. La persistencia del historial no garantiza que los datos originales fueran verdaderos.',
  'Inflación: nominal y real': 'Si el ingreso sube 5 % y los precios 8 %, el poder adquisitivo disminuye aproximadamente 3 %. La comparación exacta divide 1,05 entre 1,08 y resta uno. El resultado depende de la cesta de precios utilizada.',
  'Caso: comparar porcentajes en un informe': 'Un informe ficticio muestra que una proporción pasó del 40 % al 50 %. La diferencia es de 10 puntos porcentuales y el aumento relativo es del 25 %. Verifica también que ambas cifras usen la misma población y metodología.',
  'Gráficos con ejes truncados': 'Un eje vertical que comienza cerca de los datos puede exagerar visualmente diferencias pequeñas. Revisa unidades, escala y valores originales. Un eje truncado no implica necesariamente engaño, pero debe estar claramente indicado.',
  'Lectura de comisiones y costos': 'Una tarifa anunciada puede no incluir todos los costos. Revisa cargos periódicos, condiciones y ejemplos completos. Una comparación útil emplea el mismo periodo y los mismos supuestos.',
  'Porcentajes y puntos porcentuales': 'Si una proporción pasa del 20 % al 25 %, aumenta 5 puntos porcentuales. El cambio relativo es del 25 % respecto al valor inicial. Indicar la base evita confundir ambas medidas.',
  'Oferta circulante y oferta total': 'La oferta circulante estima las unidades disponibles para circular. La oferta total incluye unidades emitidas que pueden no estar disponibles. Las definiciones varían entre fuentes; compara sus metodologías antes de interpretar cifras.',
  'Interés simple y compuesto': 'En el interés simple, el cálculo usa el capital inicial. En el compuesto, los intereses acumulados también pueden generar intereses. Por ejemplo, con 100 unidades al 10 % anual, dos años producen 120 con interés simple y 121 con compuesto anual, sin comisiones.',
  'Caso: distinguir gastos previstos e imprevistos': 'En un hogar ficticio, el pago mensual de electricidad es previsible aunque su importe varíe. Una reparación urgente no anticipada puede ser un imprevisto. Clasificar ambos gastos ayuda a planificar sin confundir variabilidad con emergencia.',
  'Tasas base y contexto': 'La tasa base es la frecuencia de un fenómeno en una población de referencia. Una afirmación llamativa puede parecer más probable si se ignora esa frecuencia. Antes de concluir, identifica la población, el periodo y la calidad de los datos disponibles.',
  'Garantías y reclamaciones del consumidor': 'Una garantía comercial establece compromisos sujetos a condiciones, plazos y exclusiones. Una frase publicitaria no sustituye un documento verificable. Los derechos del consumidor dependen del país y del servicio; conviene conservar comprobantes y consultar a la autoridad competente.',
  'Frecuencia de muestreo': 'La frecuencia de muestreo indica cada cuánto se registra una observación. Una serie diaria puede ocultar cambios ocurridos entre registros. Comparar series con frecuencias distintas exige reconocer esa diferencia; más observaciones no garantizan datos más fiables.',
  'Estándares de tokens': 'Un estándar de tokens define una interfaz común para que distintas aplicaciones puedan interpretar funciones de un token. Compartir un estándar no implica compartir valor, derechos ni garantías. Dos tokens compatibles pueden tener emisores y riesgos completamente diferentes.',
  'Fondo para imprevistos': 'Un fondo para imprevistos es una reserva destinada a gastos necesarios que no estaban previstos. No sustituye un presupuesto ni cubre cualquier deseo. Por ejemplo, una reparación urgente puede ser un imprevisto, mientras que una matrícula anunciada es un gasto planificable. La cantidad necesaria depende de las circunstancias del hogar.',
  'Qué es el dinero': 'El dinero es una herramienta social que facilita el intercambio. Suele cumplir tres funciones: medio de pago, unidad para expresar precios y reserva de valor. Su utilidad depende de la confianza, la aceptación y la estabilidad de las instituciones que lo respaldan. No todo objeto valioso funciona bien como dinero.',
  'Activos digitales': 'Un activo digital es un recurso que existe en formato electrónico y puede tener valor económico o derechos asociados. Las criptomonedas son una categoría, pero no todos los activos digitales son criptomonedas. Antes de valorar uno, conviene comprender qué representa, quién lo emite, qué derechos ofrece y qué riesgos técnicos o legales existen.',
  'Bitcoin': 'Bitcoin es un sistema de transferencia de valor entre pares que utiliza una red distribuida y reglas públicas. Su emisión está definida por el protocolo, pero eso no hace que su precio sea estable ni que esté garantizado. La red, el activo y las empresas que ofrecen servicios relacionados son cosas distintas.',
  'Ethereum': 'Ethereum es una red blockchain que permite ejecutar programas llamados contratos inteligentes. Su ecosistema admite aplicaciones y tokens, pero los programas pueden contener errores y las operaciones pueden ser irreversibles. La existencia de una aplicación en una red pública no significa que haya sido auditada o que sea confiable.',
  'Riesgo y volatilidad': 'El riesgo es la posibilidad de que ocurra un resultado desfavorable. La volatilidad describe la variación de un precio durante un periodo, pero no resume todos los riesgos. También existen riesgos de liquidez, tecnología, custodia, fraude, regulación y errores humanos. Un gráfico histórico no permite conocer con certeza el futuro.',
  'Bloques y transacciones': 'Una transacción es un registro de una operación dentro de una red. En muchas blockchains, varias transacciones se agrupan en bloques y cada bloque incluye una referencia criptográfica al anterior. Esta estructura ayuda a detectar modificaciones, aunque no elimina todos los riesgos de software, gobernanza o seguridad.',
  'Nodos y consenso': 'Los nodos son equipos que mantienen o verifican información de la red. El mecanismo de consenso permite que participantes distribuidos acuerden qué registros aceptar. Los diseños varían entre redes y tienen distintas implicaciones de rendimiento, seguridad, consumo de recursos y descentralización.',
  'Claves criptográficas': 'La criptografía de clave pública utiliza pares de claves relacionadas. Una clave pública puede compartirse para recibir o verificar información; una clave privada debe permanecer secreta. Perder el control de una clave privada puede significar perder el acceso asociado. Nunca se debe entregar a desconocidos ni introducirla en sitios recibidos por mensajes.',
  'Contratos inteligentes': 'Un contrato inteligente es un programa que se ejecuta en una blockchain cuando se cumplen determinadas condiciones. No es necesariamente un contrato legal ni garantiza que el código haga lo que promete la publicidad. Un error puede tener consecuencias difíciles de revertir, por eso importan las auditorías y la transparencia.',
  'Precio y capitalización': 'El precio suele representar el valor de una unidad en un mercado concreto. La capitalización se calcula multiplicando un precio por una cantidad de unidades definida por la fuente. Las metodologías pueden diferir y la cifra no equivale al dinero disponible para retirar ni demuestra que un proyecto sea sólido.',
  'Velas y temporalidades': 'Una vela resume cuatro datos de un intervalo: apertura, máximo, mínimo y cierre. Cambiar la duración del intervalo cambia la perspectiva del gráfico. Las velas son una forma de visualizar datos pasados, no una predicción ni una instrucción para realizar operaciones.',
  'Volumen y liquidez': 'El volumen mide cuánto se negoció durante un periodo según una fuente. La liquidez se refiere a la facilidad de intercambiar un activo sin provocar grandes variaciones de precio. Un volumen publicado puede ser incompleto o poco fiable; conviene conocer la fuente y sus limitaciones.',
  'Tendencias y rangos': 'Una tendencia es una descripción de la dirección observada en una serie de datos; un rango describe fluctuaciones entre niveles durante un periodo. Son conceptos retrospectivos y dependen del intervalo elegido. Dos personas pueden describir el mismo gráfico de forma distinta sin que eso permita anticipar el siguiente movimiento.',
  'Volatilidad extrema': 'En mercados volátiles, los precios pueden cambiar con rapidez y las cotizaciones de distintas plataformas pueden diferir. También puede resultar difícil encontrar contrapartes para intercambiar un activo. La volatilidad puede aumentar por noticias, baja liquidez, cambios regulatorios o eventos inesperados.',
  'Estafas y falsas promesas': 'Las estafas suelen usar urgencia, testimonios imposibles de verificar, celebridades falsas o promesas de beneficios garantizados. Desconfía de quien pide pagos para liberar supuestas ganancias o exige reclutar personas. Verifica la identidad de la entidad por canales oficiales independientes y no entregues dinero ni datos por presión.',
  'Phishing': 'El phishing intenta engañar a una persona para que revele contraseñas, códigos o datos privados. Los mensajes pueden imitar empresas conocidas y usar direcciones parecidas a las reales. No abras enlaces inesperados; escribe la dirección oficial por tu cuenta y confirma cualquier aviso desde la aplicación o canal auténtico.',
  'Custodia y seguridad': 'La custodia describe quién controla y protege los activos o las claves. En un servicio centralizado, la empresa puede controlar parte de ese proceso; en otros sistemas, el usuario conserva el control. Cada modelo tiene riesgos. Revisa responsabilidades, recuperación de acceso, autenticación adicional y procedimientos ante incidentes.',
  'Regulación y edad': 'Los servicios financieros y de activos virtuales pueden estar sujetos a leyes, autorizaciones y límites de edad que cambian según el país. Una autorización extranjera no equivale automáticamente a autorización local. Consulta organismos oficiales y respeta los requisitos legales; una aplicación disponible en una tienda no demuestra que todos puedan usarla.',
  'Probabilidad e incertidumbre': 'La probabilidad expresa qué tan posible es un resultado bajo ciertos supuestos. En sistemas complejos, los supuestos pueden ser incompletos y los resultados cambiar. Una estimación no es una certeza y una secuencia corta de resultados no demuestra una regla general.',
  'Sesgos cognitivos': 'El FOMO es el temor a quedarse fuera de una oportunidad. El exceso de confianza lleva a sobrevalorar la propia capacidad, y el sesgo de confirmación hace que busquemos solo datos que apoyen una idea previa. Reconocer estos sesgos ayuda a detenerse y evaluar evidencias contrarias.',
  'Verificar fuentes': 'Comprueba quién publica la información, cuándo se actualizó, qué evidencia aporta y si tiene intereses comerciales. Contrasta afirmaciones importantes con varias fuentes independientes y prioriza documentos oficiales para cuestiones regulatorias. Una captura de pantalla, un influencer o una reseña aislada no son pruebas suficientes.',
  'Caso: volatilidad': 'Imagina una serie ficticia de valores que sube y baja. Puedes describir el máximo, el mínimo y la variación observada, pero no debes afirmar que el siguiente dato repetirá el patrón. La tarea consiste en distinguir observación, interpretación e incertidumbre.',
  'Caso: fraude': 'Una oferta ficticia promete beneficios seguros, exige pagar hoy y solicita códigos privados. Identifica cada señal de alerta, explica qué información faltaría para verificar la entidad y señala por qué no se debe compartir información confidencial ni actuar bajo presión.',
  'Evaluación final': 'Repasa las diferencias entre precio y capitalización, volumen y liquidez, clave pública y privada, así como los riesgos tecnológicos, regulatorios y de fraude. La comprensión se demuestra explicando límites y fuentes, no memorizando promesas ni buscando resultados garantizados.',

  'Presupuesto y ahorro': 'Un presupuesto registra ingresos y gastos para comprender cómo se utiliza el dinero. Una forma sencilla de empezar es separar necesidades, compromisos y gastos opcionales, y revisar periódicamente si el plan refleja la realidad. El ahorro puede servir para objetivos futuros y emergencias. No existe una cantidad universal adecuada: depende de los ingresos, responsabilidades y circunstancias de cada persona. Evita endeudarte para perseguir promesas de ganancias.',
  'Escalabilidad y comisiones': 'La escalabilidad describe la capacidad de una red para procesar más actividad sin perder sus propiedades esenciales. Cuando la demanda supera la capacidad disponible, pueden aumentar los tiempos de confirmación o las comisiones. Las redes utilizan distintos diseños y soluciones, cada uno con compromisos técnicos. Una comisión baja por sí sola no demuestra que una red o servicio sea seguro.',
  'Fuentes y calidad de datos': 'Los datos pueden proceder de mercados, proveedores o metodologías diferentes. Comprueba la fecha y hora, zona horaria, unidad, cobertura, liquidez de la fuente y posibles interrupciones. Dos sitios pueden mostrar cifras distintas sin que uno necesariamente esté mintiendo. Si no se conoce el origen o la metodología, la conclusión debe expresarse con cautela.',
  'Riesgo de contraparte': 'El riesgo de contraparte aparece cuando dependes de que otra persona o entidad cumpla una obligación. Puede incluir insolvencia, suspensión de servicios, fallos operativos, restricciones de retiro o uso indebido de fondos. La publicidad y la disponibilidad de una aplicación no eliminan ese riesgo. Es importante comprender quién presta el servicio, qué responsabilidades asume y qué protecciones legales existen en el país.',
  'Desinformación y manipulación': 'Una afirmación engañosa puede usar cifras reales sin contexto, imágenes antiguas, titulares exagerados o testimonios no verificables. También puede presentar una opinión como si fuera un hecho confirmado. Busca la fuente original, revisa la fecha, compara la afirmación con documentos independientes y distingue evidencia de interpretación. No compartas contenido urgente si todavía no puedes comprobarlo.',
  'Caso: evaluar una afirmación': 'Lee una afirmación ficticia sobre un proyecto digital y separa sus componentes: qué hechos comprobables presenta, qué opiniones contiene, qué datos faltan y quién podría beneficiarse de difundirla. Después identifica los riesgos técnicos, legales y de contraparte que no se han explicado. Una conclusión responsable puede ser que la evidencia disponible no alcanza para confirmar la afirmación.',
  'Inflación y poder adquisitivo': 'La inflación describe un aumento generalizado de precios durante un periodo. Cuando los precios suben, una misma cantidad de dinero puede comprar menos bienes y servicios que antes. La inflación se mide mediante indicadores construidos con canastas y metodologías concretas; no todos los hogares experimentan el mismo cambio porque sus gastos son distintos. Distingue inflación de la variación aislada del precio de un producto.',
  'Gobernanza y actualizaciones': 'La gobernanza de un protocolo comprende los procesos mediante los cuales se proponen, discuten y adoptan cambios. Según el proyecto, pueden intervenir desarrolladores, validadores, usuarios u otras comunidades. Una propuesta no equivale automáticamente a una actualización aprobada. Conviene revisar documentos técnicos, debates públicos y el historial de cambios, recordando que la descentralización y la distribución real de influencia varían entre proyectos.',
  'Diferencial entre precios': 'El diferencial o spread es la distancia entre dos cotizaciones, como el precio de compra y el de venta publicados en un mercado. Puede variar según la liquidez, la actividad y las condiciones de cada plataforma. Comparar cifras exige observar el mismo momento, unidad y fuente. Un diferencial pequeño no garantiza que una plataforma sea segura, ni permite anticipar cómo cambiarán los precios.',
  'Ingeniería social': 'La ingeniería social consiste en manipular a las personas para que revelen información o realicen acciones que benefician al atacante. Puede usar suplantación, autoridad falsa, urgencia, miedo o confianza personal. La defensa empieza por detenerse, verificar la identidad por un canal independiente y no compartir contraseñas, códigos ni claves privadas. Ninguna solicitud urgente justifica saltarse una comprobación.',
  'Conflictos de interés': 'Existe un conflicto de interés cuando los incentivos personales, económicos o profesionales de quien comunica algo pueden influir en su juicio. Por ejemplo, una persona puede recibir pagos por promocionar un servicio sin explicarlo claramente. Revisa si hay patrocinios, comisiones, participaciones o relaciones comerciales. La existencia de un conflicto no demuestra por sí sola que todo sea falso, pero sí exige transparencia y verificación independiente.',
  'Caso: verificar una fuente': 'Una publicación cita un supuesto comunicado oficial, pero no incluye enlace verificable. Busca el organismo o autor original, localiza el documento en su sitio auténtico, comprueba fecha y contexto y revisa si el texto fue modificado o corregido. Si solo encuentras cuentas que se copian entre sí, todavía no tienes confirmación independiente. Registra qué pudiste comprobar y qué sigue siendo incierto.',
  'Flujo de caja personal': 'El flujo de caja resume el dinero que entra y sale durante un periodo. Un presupuesto puede mostrar categorías previstas, mientras que el flujo de caja ayuda a observar cuándo se reciben ingresos y cuándo vencen gastos. Tener un saldo positivo en un momento no significa que todos los compromisos futuros estén cubiertos. Los registros deben ser realistas, periódicos y proteger la privacidad de quien los lleva.',
  'Prueba de trabajo y participación': 'La prueba de trabajo y la prueba de participación son familias de mecanismos usadas por distintas redes para coordinar el consenso. La primera utiliza trabajo computacional; la segunda vincula la participación al compromiso de ciertos recursos según reglas del protocolo. No son equivalentes y cada diseño tiene riesgos, requisitos y efectos distintos. Ningún mecanismo elimina por completo errores, concentración de poder o fallos de implementación.',
  'Datos manipulados o incompletos': 'Un conjunto de datos puede estar sesgado, incompleto, duplicado o contener registros artificiales. Antes de interpretarlo, pregunta quién lo recopiló, qué elementos excluye, cómo se detectaron anomalías y si existe una metodología pública. Una gráfica bien presentada no corrige datos defectuosos. Si la calidad no puede establecerse, limita las conclusiones y explica la incertidumbre.',
  'Privacidad y huella digital': 'Las interacciones digitales pueden dejar rastros como direcciones públicas, identificadores, horarios y metadatos. En algunas redes, las transacciones son visibles de forma permanente y pueden analizarse junto con información externa. No publiques datos personales ni supongas que un seudónimo garantiza anonimato. Comprende qué información recopila cada servicio y limita los permisos que no sean necesarios.',
  'Pensamiento probabilístico': 'Pensar probabilísticamente significa expresar incertidumbre y considerar la calidad de la evidencia. Una muestra pequeña puede producir resultados extremos por azar y no representar a una población. Las tasas dependen de cómo se define el grupo observado y el periodo. Una probabilidad no es una promesa individual; explica supuestos, tamaño de muestra y posibles fuentes de error.',
  'Caso: analizar una interrupción': 'Un informe ficticio indica que un servicio digital dejó de responder durante un periodo. Separa los hechos confirmados de las hipótesis: busca comunicados originales, registros técnicos publicados, alcance geográfico, servicios afectados y hora de actualización. No atribuyas una causa si la evidencia no la confirma. Concluye qué se sabe, qué falta y qué medidas de transparencia serían útiles.',
  'Costo de oportunidad': 'El costo de oportunidad es el valor de la mejor alternativa que se deja de elegir cuando se toma una decisión. No siempre se expresa en dinero: también puede implicar tiempo, esfuerzo o renunciar a otra posibilidad. Para analizar una elección, identifica las opciones reales, sus consecuencias y las prioridades involucradas. El concepto ayuda a pensar con claridad, pero no convierte una decisión incierta en una garantía.',
  'Contratos inteligentes y auditorías': 'Una auditoría de contratos inteligentes es una revisión técnica del código para buscar errores, vulnerabilidades y supuestos inseguros. Su alcance depende de la versión examinada, las herramientas, el equipo y el tiempo disponible. Una auditoría no garantiza que el programa esté libre de fallos, que el proyecto sea honesto ni que futuras modificaciones sean seguras. Comprueba qué código se revisó, cuándo, por quién y qué problemas quedaron pendientes.',
  'Liquidez y profundidad': 'La liquidez describe la facilidad con la que puede realizarse un intercambio sin alterar mucho el precio; la profundidad describe las cantidades disponibles a distintos niveles de cotización en un mercado concreto. Son conceptos relacionados, pero no idénticos. Las cifras pueden cambiar rápidamente y variar entre plataformas. Una captura aislada no demuestra que exista liquidez estable ni que un servicio sea confiable.',
  'Autenticación multifactor': 'La autenticación multifactor combina dos o más factores de verificación, por ejemplo algo que sabes, algo que tienes o una característica biométrica. Añade una capa de protección frente al robo de contraseñas, pero no elimina el phishing, la suplantación ni el riesgo de perder acceso al dispositivo. Activa métodos ofrecidos por servicios legítimos, protege los códigos de recuperación y nunca los compartas con terceros.',
  'Sesgo de confirmación y supervivencia': 'El sesgo de confirmación aparece cuando damos más atención a la información que respalda una creencia y descartamos la que la contradice. El sesgo de supervivencia ocurre cuando analizamos solo los casos visibles que tuvieron éxito y olvidamos los que desaparecieron o fracasaron. Para reducirlos, busca evidencia contraria, define qué casos faltan y pregunta si la muestra representa el conjunto completo.',
  'Caso: evaluar una auditoría': 'Un informe ficticio afirma que un programa fue auditado. Revisa la identidad del auditor, la fecha, la versión exacta del código, el alcance, los hallazgos y si fueron corregidos. Distingue entre una revisión limitada y una evaluación integral. Si el código cambió después, el informe puede no cubrir la versión actual. La conclusión correcta debe ajustarse a lo que el documento demuestra, no a lo que su título sugiere.',
  'Protección del consumidor y contratos': 'Los contratos describen las condiciones de una relación entre un proveedor y una persona usuaria. Antes de aceptar un servicio, conviene identificar la entidad responsable, el alcance del servicio, los costos, las condiciones de cancelación, el tratamiento de datos, los mecanismos de reclamación y las jurisdicciones aplicables. Las frases promocionales no sustituyen el contrato. Las normas de protección varían según el país y el tipo de servicio. Si una condición no se entiende, no debe suponerse que es favorable: busca una explicación independiente y apoyo de una persona adulta de confianza antes de asumir obligaciones.',
  'Gobernanza y concentración de poder': 'La gobernanza reúne los procesos mediante los cuales se proponen, debaten y adoptan cambios en un protocolo o comunidad. La influencia puede depender de derechos de voto, control de infraestructura, desarrollo del software, validadores, financiación o capacidad de coordinar decisiones. Un sistema puede presentarse como descentralizado y, aun así, concentrar influencia en pocos participantes. Para evaluarlo, pregunta quién puede proponer cambios, quién los aprueba, cómo se informa a la comunidad y qué mecanismos existen para cuestionar decisiones.',
  'Indicadores, métricas y evidencia': 'Una métrica resume una característica observable, pero por sí sola no demuestra una explicación. Antes de interpretar una cifra, revisa qué mide exactamente, cómo se calculó, qué periodo cubre, qué datos faltan y si puede compararse con otras mediciones. Un indicador puede ser útil para describir una situación y aun así resultar insuficiente para establecer una causa o pronosticar un resultado. Las conclusiones deben ser proporcionales a la calidad y al alcance de la evidencia disponible.',
  'Permisos de aplicaciones y sesiones': 'Los permisos determinan a qué funciones o datos del dispositivo puede acceder una aplicación. Revisa si cada permiso guarda relación con la función que necesitas y retira los accesos innecesarios desde los ajustes del sistema. Comprueba las sesiones activas de tus cuentas y utiliza las opciones oficiales para cerrar las que no reconozcas o ya no utilices. Mantén el sistema actualizado y evita instalar aplicaciones desde archivos o enlaces desconocidos. Nunca compartas códigos de acceso para que otra persona revise tu dispositivo.',
  'Falacias de autoridad y popularidad': 'La falacia de autoridad aparece cuando una afirmación se acepta solo porque la expresa una persona famosa o con un cargo, sin revisar sus pruebas ni su especialidad en el tema. La apelación a la popularidad confunde que muchas personas repitan algo con que sea verdadero. La experiencia puede aportar contexto, pero no reemplaza métodos verificables, fuentes transparentes y evidencia pertinente. Pregunta qué datos respaldan la afirmación y si otras fuentes independientes llegan a conclusiones compatibles.',
  'Caso: detectar un conflicto de interés': 'Imagina que una publicación recomienda un servicio y no informa que su autor recibe una compensación por mencionarlo. Identifica quién comunica el mensaje, qué relación económica o personal podría existir, qué información se omite y si la recomendación presenta evidencia verificable. Compara la afirmación con documentos independientes y revisa si el incentivo puede influir en la selección de datos. La existencia de un incentivo no demuestra automáticamente que todo sea falso, pero sí exige transparencia y una evaluación más cuidadosa.',
  'Deuda, intereses y costo total': 'Una deuda es una obligación de devolver recursos bajo condiciones acordadas. El interés es el costo asociado al uso del dinero durante un periodo, y el costo total puede incluir comisiones, cargos y otros conceptos además del importe inicial. Para comprender un documento, identifica el monto, la tasa, el plazo, la frecuencia de cálculo, los cargos y las consecuencias de retrasos. Las tasas pueden ser fijas o variables y las condiciones dependen del contrato y de la legislación aplicable. No firmes ni aceptes obligaciones que no comprendas; pide a una persona adulta de confianza que te ayude a revisar documentos importantes.',
  'Puentes entre cadenas y riesgos': 'Un puente entre cadenas es un sistema que permite trasladar mensajes o representar activos entre redes blockchain distintas. Como las redes no comparten necesariamente el mismo estado ni las mismas reglas, el puente necesita mecanismos adicionales de verificación y custodia. Entre los riesgos se encuentran errores de contratos inteligentes, validadores comprometidos, fallos de diseño, concentración de control y problemas de comunicación. Que un puente funcione o haya sido auditado no elimina todos los riesgos. La lección es comprender la arquitectura y sus límites, no asumir que la interoperabilidad equivale a seguridad.',
  'Fuentes primarias y datos secundarios': 'Una fuente primaria presenta evidencia directa u original: por ejemplo, un documento oficial, un conjunto de datos publicado por su responsable o el informe técnico original. Una fuente secundaria resume, interpreta o comenta esa evidencia. Ambas pueden ser útiles, pero cumplen funciones distintas. Comprueba autoría, fecha, versión, metodología y enlaces al material original. Si una noticia cita un informe, intenta localizar el informe y verificar que la interpretación respete su contexto. Cuando el documento original no está disponible, explica esa limitación en vez de tratar la cita como confirmación definitiva.',
  'Copias de seguridad y recuperación de cuentas': 'Una copia de seguridad conserva una versión de información para recuperarla si el dispositivo falla, se pierde o deja de estar disponible. Debe guardarse en un lugar protegido, mantenerse actualizada y comprobarse periódicamente que realmente puede restaurarse. Para cuentas, utiliza los procedimientos oficiales de recuperación y protege los medios de verificación. Nunca compartas códigos temporales, contraseñas ni claves privadas con quien diga ayudarte. Desconfía de servicios de recuperación no verificados y de mensajes que exijan pagos o datos secretos para devolver el acceso.',
  'Tamaño de muestra y representatividad': 'Una muestra es una parte de una población que se estudia para aprender sobre el conjunto. Su tamaño importa, pero una muestra grande también puede estar sesgada si selecciona siempre el mismo tipo de casos. La representatividad depende del método de selección, la cobertura, las respuestas ausentes y las características relevantes de la población. Antes de generalizar, pregunta quién quedó incluido, quién quedó fuera y cómo se recogieron los datos. Una encuesta difundida solo entre seguidores de una cuenta no representa automáticamente a toda la población.',
  'Caso: investigar una afirmación viral': 'Analiza esta afirmación ficticia: “un informe demuestra que una tecnología elimina todos los riesgos”. Primero identifica quién la publicó y localiza la fuente original. Después revisa fecha, versión, metodología, tamaño y procedencia de los datos, alcance de la revisión y limitaciones declaradas. Busca confirmación independiente y evidencia que pueda contradecir la conclusión. Distingue lo que el documento demuestra de lo que la publicación añade. Si no encuentras la fuente o los datos no sostienen el titular, clasifica la afirmación como no verificada y explica qué evidencia falta.',
  'Objetivos financieros y planificación': 'Una meta financiera describe algo que se desea conseguir con recursos y un plazo definidos. Para planificarla, identifica su propósito, estima los recursos necesarios, considera gastos esenciales y revisa el avance periódicamente. Las metas deben adaptarse a circunstancias cambiantes y no justificar endeudarse sin comprender las obligaciones. Planificar ayuda a organizar prioridades; no garantiza que todos los resultados ocurran.',
  'Oráculos y datos externos': 'Un oráculo es un mecanismo que comunica a un contrato inteligente información procedente de fuera de la blockchain, como datos meteorológicos o referencias de eventos. La red puede verificar que recibió un dato, pero no necesariamente que ese dato externo sea verdadero. Importan la fuente, el método de recopilación, la disponibilidad y los incentivos de quienes lo proporcionan. Un oráculo introduce supuestos y riesgos adicionales.',
  'Deslizamiento y calidad de ejecución': 'El deslizamiento describe la diferencia entre una cotización observada y el valor final registrado en una operación, cuando las condiciones cambian durante el proceso. Puede relacionarse con liquidez, tamaño, volatilidad, latencia y reglas del servicio. Es un concepto descriptivo para entender por qué las cifras no siempre coinciden; no constituye una instrucción para realizar operaciones.',
  'Seguridad de dispositivos': 'La seguridad de un dispositivo depende de mantener el sistema y las aplicaciones actualizados, revisar permisos, usar bloqueo de pantalla y descargar software desde fuentes legítimas. Evita instalar archivos desconocidos o conceder accesos que no tengan una razón clara. Las copias de seguridad deben protegerse y probarse. Ninguna medida aislada elimina todos los riesgos, pero varias capas reducen la exposición.',
  'Correlación y causalidad': 'La correlación describe una relación estadística entre variables, pero no demuestra que una cause la otra. La asociación puede deberse al azar, a una tercera variable o a la forma en que se recopilaron los datos. Para evaluar causalidad se necesita un diseño adecuado, hipótesis explícitas y controles que reduzcan explicaciones alternativas. Una gráfica con dos líneas parecidas no basta para establecer una causa.',
  'Presupuesto, gastos fijos y variables': 'Los gastos fijos suelen repetirse con una frecuencia y un importe relativamente estables, como ciertos servicios o compromisos periódicos. Los gastos variables cambian según el consumo, la temporada o las circunstancias. La clasificación depende de la situación: un gasto puede variar de un mes a otro aunque sea habitual. Registrar ambos tipos ayuda a comprender el flujo de caja y detectar compromisos. Un presupuesto es una herramienta de organización, no una garantía de que los ingresos o gastos futuros serán iguales.',
  'Finalidad y reorganizaciones de bloques': 'La finalidad describe el grado de confianza de que un bloque o una transacción aceptada no será reemplazada por una reorganización posterior de la cadena. En algunas redes, los registros recientes pueden cambiar si distintos participantes proponen historiales competidores. Los protocolos establecen reglas y criterios para aumentar la confianza con el tiempo, pero los detalles varían. Por eso, “incluido en un bloque” y “finalidad económica o técnica” no siempre significan lo mismo. La confirmación reduce ciertos riesgos, pero no garantiza que una aplicación, contraparte o dato externo sea correcto.',
  'Datos faltantes y calidad de conjuntos de datos': 'Los datos faltantes aparecen cuando una observación esperada no está disponible. Su ausencia puede ser aleatoria o relacionarse con el propio fenómeno estudiado; por ejemplo, algunos registros pueden faltar precisamente en periodos de fallos técnicos. Sustituir valores sin explicar el método puede distorsionar resultados. Antes de analizar un conjunto, cuantifica los faltantes, investiga su origen, documenta cualquier tratamiento y compara las conclusiones con y sin supuestos relevantes. Si no puedes determinar por qué faltan datos, limita las afirmaciones y declara esa incertidumbre.',
  'Fraudes de soporte técnico y suplantación': 'Un estafador puede hacerse pasar por personal de soporte, seguridad o una empresa conocida y afirmar que existe un problema urgente. Puede contactar por llamadas, mensajes o perfiles falsos y pedir contraseñas, códigos, acceso remoto o pagos. El soporte legítimo no necesita que entregues secretos de autenticación. Finaliza el contacto inesperado y verifica la situación mediante los canales oficiales que busques por separado. No instales herramientas ni abras enlaces enviados por quien te presiona. Si eres menor, solicita ayuda de una persona adulta de confianza antes de responder.',
  'Incertidumbre, intervalos y límites de las estimaciones': 'Una estimación resume lo que sugieren ciertos datos y supuestos; un intervalo expresa un rango de valores compatibles con un método y nivel de confianza definidos. Un intervalo no significa que todos los valores sean igualmente probables ni que el resultado futuro tenga que quedar dentro de él. El rango depende de la calidad de los datos, el modelo, el tamaño de la muestra y las condiciones consideradas. Comunica los supuestos, el método y las limitaciones, y evita presentar una cifra puntual como certeza.',
  'Caso: verificar la identidad de una entidad': 'Imagina que recibes un mensaje de una entidad que dice ofrecer un servicio y solicita información personal. No te fíes únicamente del logotipo, el nombre visible o una cuenta con muchos seguidores. Busca por separado el sitio oficial y los datos legales de la entidad; compara el dominio, los canales de contacto y los avisos publicados por organismos competentes. Comprueba que el mensaje procede de un canal auténtico y que las condiciones coinciden con la documentación oficial. Si hay diferencias, urgencia o solicitudes de códigos privados, detén la interacción y pide apoyo a una persona adulta de confianza.',
  'Impuestos y registros financieros personales': 'Los ingresos, gastos y operaciones pueden tener implicaciones tributarias distintas según el país y la situación de cada persona. Mantener registros claros —fechas, conceptos, comprobantes y documentos emitidos por las entidades— facilita entender la propia actividad y responder a consultas legítimas. Las reglas cambian y no deben deducirse de publicaciones en redes sociales. Para conocer obligaciones concretas, consulta fuentes oficiales de la autoridad tributaria correspondiente y solicita orientación de un adulto responsable o profesional autorizado. Esta lección explica la importancia de documentar; no ofrece asesoramiento tributario individual.',
  'Privacidad y transparencia en cadenas públicas': 'Muchas cadenas públicas permiten que cualquier persona consulte los registros almacenados, pero una dirección criptográfica no muestra necesariamente el nombre real de su titular. Aun así, los patrones de actividad pueden relacionarse con información externa y reducir la privacidad. Transparencia del registro no significa anonimato completo. Evita publicar datos personales que permitan vincular una identidad con direcciones o movimientos. Las características de privacidad varían según la red, sus herramientas y la información que se comparte fuera de ella.',
  'Promedios, medianas y valores atípicos': 'La media se calcula sumando los valores y dividiendo entre la cantidad de observaciones; la mediana es el valor central después de ordenar los datos. Un valor atípico puede desplazar mucho la media y afectar menos a la mediana. Por eso conviene observar ambas medidas, la distribución y el contexto antes de resumir una serie. Ninguna medida describe por sí sola toda la información: informa el tamaño de la muestra, el periodo, las unidades y el método de recopilación.',
  'Dispositivos compartidos y redes públicas': 'En un equipo compartido, otras personas pueden tener acceso a sesiones abiertas, archivos descargados o información guardada por el navegador. En una red pública tampoco controlas quién administra la conexión ni cómo se configura. Evita introducir información sensible en dispositivos que no administras, no guardes contraseñas y cierra las sesiones al terminar. Mantén el sistema actualizado y utiliza conexiones cifradas. Si sospechas que una cuenta quedó expuesta, pide ayuda a una persona adulta de confianza y sigue el proceso oficial de seguridad del servicio.',
  'Muestras autoseleccionadas y encuestas en línea': 'Una encuesta abierta en internet suele recibir respuestas de personas que deciden participar por sí mismas. Quienes responden pueden tener más interés, tiempo o experiencias intensas que quienes no participan. Ese mecanismo de autoselección puede sesgar los resultados y hace que no sea correcto generalizarlos automáticamente a toda la población. Para valorar una encuesta, revisa cómo se invitó a participar, quién podía responder, cuántas respuestas hubo, qué preguntas se formularon y qué población se pretende describir.',
  'Caso: evaluar una noticia de ciberincidente': 'Lee una noticia ficticia que afirma que un servicio sufrió un incidente informático. Separa cuatro elementos: hechos confirmados por documentación, declaraciones atribuidas a la organización, interpretaciones del periodista y preguntas aún abiertas. Comprueba la fecha, el autor y si hay comunicados oficiales o avisos de organismos competentes. No confundas una interrupción con una filtración de datos si no existe evidencia de ello. Actualiza la conclusión cuando aparezcan datos verificables y evita compartir rumores o información personal de posibles afectados.',
  'Caso: comparar dos informes': 'Dos informes ficticios describen el mismo incidente con conclusiones diferentes. Compara quién los elaboró, cuándo se publicaron, qué datos utilizaron, cómo definieron el alcance y qué limitaciones reconocen. Busca documentos originales y distingue hechos observados de interpretaciones. Si la evidencia no permite resolver una discrepancia, indícala como incertidumbre en vez de elegir el informe más convincente por su presentación.',
  'Riesgo de concentración en las finanzas personales': 'La concentración aparece cuando una parte muy grande de los recursos o ingresos depende de un solo elemento. En un presupuesto ficticio, perder la única fuente de ingresos puede afectar todos los pagos. Identificar dependencias, diversificar fuentes cuando sea viable y mantener un plan de contingencia ayuda a comprender la exposición. Diversificar no elimina el riesgo y no existe una distribución universal adecuada.',
  'Stablecoins: respaldo y riesgo de paridad': 'Una stablecoin intenta mantener una relación con un activo o unidad de referencia, pero el mecanismo depende de sus reservas, garantías, reglas, custodios y condiciones de mercado. La paridad puede debilitarse si faltan activos, hay problemas de liquidez, fallos operativos o pérdida de confianza. El nombre stablecoin no constituye una garantía; es necesario leer informes, definiciones y limitaciones verificables.',
  'Brechas y discontinuidades en series de datos': 'Una brecha es una discontinuidad visible entre observaciones; también puede existir un intervalo sin datos por horarios, interrupciones o cambios de proveedor. No toda brecha representa un movimiento real: primero hay que revisar marcas de tiempo, cobertura, unidades y metodología. Si faltan observaciones, no inventes valores ni unas puntos como si fueran continuos. Documenta el vacío y limita la conclusión.',
  'Riesgo de concentración y dependencia': 'La concentración puede aparecer cuando varias funciones dependen de un único proveedor, cuando una organización controla demasiados componentes o cuando una persona depende de un solo servicio para información importante. Un fallo puede propagarse a todo lo que depende de ese punto. El análisis debe identificar dependencias, alternativas, mecanismos de recuperación y límites; distribuir dependencias reduce algunas concentraciones, pero no garantiza continuidad.',
  'Sesgo retrospectivo': 'El sesgo retrospectivo aparece cuando, después de conocer un resultado, creemos que era fácil de anticipar. La memoria reconstruye señales pasadas y resta importancia a la incertidumbre que existía en ese momento. Para reducirlo, conserva qué información estaba disponible, qué hipótesis se consideraron y qué aspectos eran desconocidos antes de evaluar el desenlace.',
  'Caso: límites de una simulación histórica': 'Un simulador histórico puede reconstruir una secuencia pasada, pero sus resultados dependen de la calidad de los datos, los supuestos, los costes incluidos y la forma de seleccionar el periodo. Puede omitir interrupciones, cambios estructurales o condiciones que no aparecen en el conjunto. Describe qué reproduce, qué excluye y qué no puede demostrar. Un resultado histórico favorable no garantiza resultados futuros.',
  'Sesgo de medición diferencial y no diferencial': 'El error de medición es diferencial cuando su magnitud o patrón cambia entre grupos o condiciones; es no diferencial cuando el proceso de error no depende de esa clasificación. Ambos pueden distorsionar asociaciones y comparaciones, pero sus efectos dependen del diseño y de las variables. Compara cómo se obtuvo cada medición en los grupos. Revisa instrumentos, preguntas, criterios y cambios de procedimiento antes de interpretar diferencias.',
  'Redondeo y precisión numérica': 'El redondeo reduce la cantidad de dígitos mostrados, mientras que la precisión numérica depende de la resolución y del método de medición o cálculo. Mostrar más decimales no crea información adicional y redondear en etapas intermedias puede acumular diferencias. Conserva la precisión original durante los cálculos y redondea al presentar resultados. Declara la regla usada y evita interpretar decimales como certeza.',
  'Propagación de incertidumbre': 'Cuando un resultado se calcula a partir de varias mediciones, la incertidumbre de cada entrada puede afectar el resultado final. La propagación depende de la fórmula y de la relación entre errores; no basta con sumar márgenes sin justificarlo. Identifica entradas inciertas, unidades, supuestos de independencia y método de propagación. Informa el resultado junto con una incertidumbre coherente.',
  'Falacia ecológica y datos agregados': 'La falacia ecológica consiste en atribuir a individuos una relación observada en grupos agregados. Un promedio regional o institucional no describe necesariamente a cada integrante, y la asociación grupal puede diferir de la individual. Separa las conclusiones sobre grupos de las conclusiones individuales. Busca datos al nivel adecuado y evita inferir características personales desde promedios colectivos.',
  'Privacidad estadística y divulgación de datos': 'Un conjunto puede revelar información sensible incluso después de retirar nombres, especialmente cuando combina variables poco frecuentes o puede cruzarse con otras fuentes. La divulgación estadística busca compartir resultados útiles reduciendo el riesgo de identificar personas. Revisa granularidad, variables raras y posibilidad de vinculación con fuentes externas. Comparte agregados apropiados y limita datos individuales que no sean necesarios.',
  'Rendimiento simple y periodo de referencia': 'El rendimiento simple compara el cambio entre un valor inicial y uno final respecto de la base inicial. Su interpretación depende del periodo, la unidad y la forma de tratar distribuciones, aportaciones o retiros. Comparar porcentajes sin alinear periodos puede inducir conclusiones incorrectas. Identifica valor inicial, valor final y duración del intervalo. Comprueba que las series comparadas usan la misma definición y periodo; no conviertas una observación histórica en expectativa futura.',
  'Rendimientos compuestos y secuencia temporal': 'Los rendimientos de varios periodos se componen multiplicando los factores de cada intervalo; no se obtiene el resultado acumulado sumando porcentajes sin más. La secuencia y la magnitud de los cambios afectan el resultado compuesto. Construye un ejemplo con pocos periodos ficticios y compara la composición con la suma simple. Explica por qué ambos cálculos responden preguntas diferentes.',
  'Drawdown histórico y recuperación': 'El drawdown describe una caída desde un máximo previo hasta un mínimo posterior dentro de una serie. La duración de la recuperación y el periodo elegido influyen en la medida. Es una descripción histórica, no una predicción ni una recomendación. Localiza el máximo previo, el mínimo posterior y el punto de recuperación en una serie ficticia. Declara el intervalo observado y evita comparar medidas calculadas con ventanas distintas.',
  'Ejes truncados y escalas engañosas': 'Un gráfico cuyo eje comienza lejos de cero puede exagerar visualmente diferencias pequeñas; una escala logarítmica, por su parte, representa cambios relativos y requiere una explicación clara. La elección del eje cambia la percepción sin cambiar los datos. Lee las etiquetas, el origen y los intervalos del eje antes de interpretar la magnitud visual. Compara la misma serie con escalas declaradas y explica qué perspectiva aporta cada una.',
  'Histogramas y elección de intervalos': 'Un histograma agrupa observaciones en intervalos. El ancho y los límites de esos intervalos pueden cambiar la forma aparente de la distribución, por lo que una única configuración no debe tratarse como verdad definitiva. Compara histogramas del mismo conjunto ficticio con distintos anchos de intervalo. Comprueba qué rasgos permanecen y cuáles dependen de la agrupación.',
  'Selección de referencias comparables': 'Una referencia o benchmark solo resulta útil si comparte propósito, periodo, unidad y características relevantes con el conjunto que se analiza. Elegir una referencia conveniente después de ver los resultados puede distorsionar la evaluación. Compara el objetivo, la composición, la cobertura temporal y la metodología de dos referencias ficticias. Explica cuál responde mejor a la pregunta y qué diferencias impiden una comparación directa. Pregunta qué representa cada referencia y si ambas cubren el mismo universo, periodo y criterio de medición.',
  'Cambios en la población de referencia': 'Una métrica puede variar porque cambió la población incluida, aunque el comportamiento de cada grupo se mantenga. La entrada, salida o reclasificación de participantes modifica la composición y puede alterar promedios y proporciones. Compara dos periodos ficticios y revisa qué grupos entraron, salieron o cambiaron de categoría. Separa el cambio dentro de cada grupo del cambio producido por la composición total. Separa los resultados por grupo y revisa cuántas observaciones aporta cada uno en cada periodo.',
  'Pruebas de estrés y pronósticos': 'Una prueba de estrés explora qué ocurriría bajo supuestos exigentes o hipotéticos; un pronóstico intenta estimar resultados futuros bajo un modelo y supuestos determinados. Un escenario de estrés no es una predicción ni una probabilidad garantizada. Clasifica escenarios ficticios según su propósito, identifica los supuestos impuestos y explica por qué un resultado condicional no debe presentarse como pronóstico. Busca expresiones condicionales como «cuando se presenta» y separa el supuesto del resultado calculado.',
  'Reproducibilidad y semillas aleatorias': 'Los procedimientos que incorporan aleatoriedad pueden producir resultados distintos entre ejecuciones. Registrar datos, código, parámetros, versiones y semilla aleatoria permite repetir una ejecución y explicar diferencias. Compara dos ejecuciones ficticias de un mismo procedimiento. Comprueba si se conservaron los datos, la versión, los parámetros y la semilla; distingue reproducibilidad de validez del método. Comprueba si se registraron los datos de entrada, las versiones y todos los parámetros que controlan la ejecución.',
  'Linaje de datos y registro de transformaciones': 'El linaje documenta el recorrido de los datos desde su origen hasta el resultado: filtros, conversiones, uniones, exclusiones y cálculos aplicados. Permite localizar dónde pudo introducirse un cambio y reconstruir el conjunto utilizado. Sigue un conjunto ficticio desde su fuente hasta una tabla final. Enumera transformaciones, reglas de exclusión y conversiones; identifica qué paso no está documentado. Sigue cada paso entre el archivo de origen y el resultado: limpieza, filtros, conversiones y operaciones.',
  'Matriz de confusión': 'Una matriz de confusión cruza predicciones con etiquetas de referencia. Revisa la orientación de filas y columnas, las clases y la calidad de las etiquetas antes de calcular métricas.',
  'Precisión positiva y exhaustividad': 'La precisión positiva divide verdaderos positivos entre todas las predicciones positivas. La exhaustividad divide verdaderos positivos entre todos los positivos de referencia. Cada una usa un denominador distinto.',
  'Falsos positivos y falsos negativos': 'Un falso positivo es una predicción positiva incorrecta; un falso negativo es un positivo real que el sistema no detectó. La relevancia de cada error depende del contexto y no debe suponerse universal.',
  'Calibración de probabilidades': 'La calibración compara probabilidades asignadas con frecuencias observadas en grupos de casos. Un modelo puede ordenar bien los casos y aun así asignar probabilidades mal calibradas.',
  'Deriva de etiquetas y criterios de clasificación': 'Las etiquetas pueden variar por cambios de definición, anotación o población. Documenta versiones y criterios para que una comparación no confunda cambios de referencia con cambios del sistema.',
  'Cambio de prevalencia entre conjuntos': 'El cambio de prevalencia modifica la proporción de positivos en la población. Compara clases, periodos y fuentes antes de explicar diferencias en métricas.',
  'Cambio de distribución de variables': 'El desplazamiento de variables describe cambios en las entradas observadas. Comprueba distribuciones y procesos de recopilación para no confundir cambios de población con errores de medición.',
  'Promedios macro y micro en clasificación': 'El promedio macro da igual peso a cada clase; el micro agrega conteos antes de calcular. La elección modifica la interpretación cuando los tamaños de clase difieren.',
  'Métricas dependientes del umbral': 'Las métricas de un umbral concreto pueden cambiar al variar el punto de corte. Declara el umbral y revisa el balance entre tipos de error sin convertirlo en una instrucción operativa.',
  'Línea base y clasificador de referencia': 'Una línea base sencilla contextualiza el resultado de un modelo más complejo. Revisa clases y métricas complementarias, especialmente si la distribución está desequilibrada.',
  'Validación cruzada agrupada': 'Si varias filas proceden de una misma entidad, una división aleatoria puede colocar observaciones relacionadas en entrenamiento y evaluación. La evaluación agrupada separa por identificador de grupo. Verifica que ningún identificador aparezca en ambos lados y explica qué unidad define la dependencia.',
  'Validación cruzada anidada': 'El ciclo interno selecciona hiperparámetros o configuraciones; el ciclo externo evalúa el procedimiento de selección completo. Si se informa como desempeño final el mejor resultado del ciclo usado para elegir, la estimación puede ser optimista. Conserva separadas ambas funciones.',
  'Acuerdo entre evaluadores y kappa': 'Kappa ajusta el acuerdo observado por el acuerdo esperado según las frecuencias marginales. No es una medida universal de calidad: puede cambiar con la prevalencia de las categorías y con el diseño. Presenta también la tabla de desacuerdos y el contexto de anotación.',
  'Ruido y errores en las etiquetas': 'Una etiqueta de referencia puede ser incorrecta o ambigua. Registra el origen, la versión del criterio y el proceso de revisión. En una auditoría ficticia, conserva tanto la etiqueta inicial como la corrección justificada para que el cambio sea trazable.',
  'Evaluación desglosada por subgrupos sintéticos': 'Un promedio general puede ocultar diferencias entre grupos. Para cada grupo ficticio, informa el tamaño de muestra, la métrica y, cuando sea posible, un intervalo de incertidumbre. Evita inferir causas a partir de diferencias descriptivas y no uses atributos personales sensibles.'

};

const glossary = <String, String>{
  'Hash criptográfico': 'Función matemática que transforma datos en una huella de longitud definida; pequeños cambios en la entrada suelen producir resultados muy distintos.',
  'Nodo': 'Equipo o programa que participa en una red y cumple funciones definidas por el protocolo.',
  'Bloque': 'Conjunto de registros agrupados y enlazados con información del bloque anterior, según el diseño de la cadena.',
  'Árbol de Merkle': 'Estructura que resume muchos datos mediante hashes y permite verificar pertenencia con pruebas compactas.',
  'Dirección pública': 'Identificador que puede compartirse para localizar una cuenta o destino en una red; no demuestra por sí solo la identidad civil.',
  'Custodia': 'Responsabilidad de conservar y controlar activos o credenciales; importa quién tiene control efectivo y bajo qué condiciones.',
  'Prueba de reservas': 'Informe o procedimiento que busca aportar evidencia sobre determinados activos; su alcance puede no incluir todas las obligaciones.',
  'Pasivo': 'Obligación económica pendiente que una persona u organización debe atender.',
  'Patrimonio neto': 'Diferencia entre activos y pasivos en una fecha determinada; no equivale necesariamente a efectivo disponible.',
  'Valor nominal': 'Cantidad expresada en unidades monetarias sin ajustar por cambios de precios.',
  'Valor real': 'Valor interpretado considerando el poder adquisitivo o un ajuste de precios definido.',
  'Tipo de cambio': 'Relación de valor entre dos monedas en una fecha y fuente determinadas.',
  'Riesgo sistémico': 'Posibilidad de que problemas interconectados afecten a un sistema o a varias entidades.',
  'Diversificación': 'Distribución de exposiciones entre elementos distintos; puede reducir ciertas concentraciones, pero no elimina el riesgo.',
  'Reembolso': 'Devolución de un pago según las condiciones aplicables.',
  'Dato provisional': 'Cifra publicada que puede revisarse con información adicional.',
  'Identificador de transacción': 'Referencia que permite localizar una transacción en una red.',
  'Intervalo de confianza': 'Rango producido por un procedimiento estadístico bajo ciertos supuestos.',
  'Ajuste estacional': 'Estimación que separa patrones recurrentes del calendario.',
  'Exactitud': 'Cercanía de una medición al valor de referencia.',
  'Precisión': 'Consistencia entre mediciones repetidas.',
  'Renovación automática': 'Continuación de un servicio según las condiciones del contrato.',
  'Interés compuesto': 'Interés que puede calcularse también sobre intereses acumulados.',
  'Oferta circulante': 'Estimación de unidades disponibles para circular.',
  'Punto porcentual': 'Unidad de diferencia entre dos porcentajes.',
  'Eje truncado': 'Eje cuya escala omite parte del intervalo desde cero.',
  'Fondo para imprevistos': 'Reserva para gastos necesarios no previstos.',
  'Estándar de token': 'Interfaz común que define funciones de un token.',
  'Frecuencia de muestreo': 'Intervalo o ritmo con que se registran observaciones.',
  'Garantía comercial': 'Compromiso sujeto a condiciones y plazos definidos.',
  'Tasa base': 'Frecuencia de un fenómeno en una población de referencia.',
  'Blockchain': 'Registro digital distribuido donde los bloques se enlazan criptográficamente.',
  'Bitcoin': 'Sistema de dinero digital entre pares descrito en un protocolo público.',
  'Criptografía': 'Técnicas matemáticas para proteger información y verificar autenticidad.',
  'Liquidez': 'Facilidad con la que un activo puede intercambiarse sin grandes cambios de precio.',
  'Volatilidad': 'Medida de cuánto varía un valor durante un periodo.',
  'Capitalización': 'Valor calculado al multiplicar un precio por la oferta considerada.',
  'Phishing': 'Engaño que intenta obtener información privada suplantando a una entidad.',
  'Clave privada': 'Secreto criptográfico que permite autorizar acciones; nunca debe compartirse.',
  'Contrato inteligente': 'Programa desplegado en una blockchain que ejecuta reglas predefinidas.',
  'Stablecoin': 'Token diseñado para mantener una referencia de valor; puede perderla.',

  'Comisión de red': 'Coste asociado a procesar una operación en una red blockchain.',
  'Riesgo de contraparte': 'Posibilidad de que una entidad con la que dependes no cumpla sus obligaciones.',
  'Escalabilidad': 'Capacidad de un sistema para atender mayor actividad bajo determinados límites.',
  'FOMO': 'Temor a quedarse fuera de algo que parece una oportunidad; puede presionar a actuar sin verificar.',
  'Inflación': 'Aumento generalizado de los precios durante un periodo.',
  'Poder adquisitivo': 'Cantidad de bienes y servicios que puede comprarse con una cantidad de dinero.',
  'Gobernanza': 'Procesos mediante los que una comunidad propone y decide cambios en un sistema.',
  'Spread': 'Diferencia entre dos cotizaciones, como el precio comprador y vendedor.',
  'Ingeniería social': 'Manipulación de personas para obtener información o inducir acciones.',
  'Conflicto de interés': 'Situación en la que un incentivo puede afectar la imparcialidad de una recomendación.',
  'Flujo de caja': 'Registro de entradas y salidas de dinero durante un periodo.',
  'Prueba de trabajo': 'Mecanismo de consenso que utiliza trabajo computacional para validar bloques.',
  'Prueba de participación': 'Mecanismo de consenso que vincula la validación a recursos comprometidos según reglas.',
  'Huella digital': 'Rastro de información que dejan las actividades en servicios digitales.',
  'Muestra': 'Subconjunto de datos usado para estudiar una población.',
  'Metadatos': 'Información que describe otros datos, como fecha, origen o formato.',
  'Costo de oportunidad': 'Valor de la mejor alternativa a la que se renuncia al elegir.',
  'Auditoría de código': 'Revisión técnica de un programa para identificar errores y vulnerabilidades.',
  'Profundidad de mercado': 'Cantidad disponible en diferentes niveles de cotización según una fuente.',
  'Autenticación multifactor': 'Verificación de identidad mediante dos o más factores distintos.',
  'Sesgo de confirmación': 'Tendencia a favorecer información que respalda una creencia previa.',
  'Sesgo de supervivencia': 'Error de analizar solo los casos visibles e ignorar los que no aparecen.',
  'Oráculo': 'Mecanismo que transmite datos externos a una blockchain o contrato inteligente.',
  'Deslizamiento': 'Diferencia entre una cotización observada y el resultado finalmente registrado.',
  'Correlación': 'Medida de asociación entre variables que no demuestra causalidad.',
  'Causalidad': 'Relación en la que un cambio produce un efecto bajo condiciones definidas.',
  'Meta financiera': 'Objetivo relacionado con recursos económicos, prioridades y un plazo.',
  'Actualización de seguridad': 'Cambio de software que corrige fallos o reduce vulnerabilidades.',
  'Deuda': 'Obligación de devolver recursos bajo condiciones acordadas.',
  'Interés': 'Costo asociado al uso de dinero durante un periodo.',
  'Puente entre cadenas': 'Sistema que transmite mensajes o representa activos entre blockchains.',
  'Fuente primaria': 'Documento o conjunto de datos original que aporta evidencia directa.',
  'Muestra representativa': 'Subconjunto que refleja características relevantes de una población.',
  'Copia de seguridad': 'Copia protegida que permite recuperar información ante una pérdida.',
  'Protección del consumidor': 'Normas y mecanismos que buscan proteger a quienes utilizan bienes o servicios.',
  'Gobernanza de protocolo': 'Procesos para proponer, debatir y adoptar cambios en un sistema.',
  'Métrica': 'Medida cuantitativa o cualitativa usada para describir una característica.',
  'Permiso de aplicación': 'Autorización para que una aplicación acceda a funciones o datos del dispositivo.',
  'Falacia de autoridad': 'Aceptar una afirmación solo por quién la expresa, sin evaluar sus pruebas.',
  'Gasto fijo': 'Gasto que suele repetirse con una frecuencia e importe relativamente estables.',
  'Gasto variable': 'Gasto cuyo importe cambia según consumo o circunstancias.',
  'Finalidad': 'Grado de confianza de que un registro aceptado no será reemplazado.',
  'Dato faltante': 'Valor esperado que no está disponible en un conjunto de datos.',
  'Suplantación': 'Engaño que imita la identidad de una persona u organización.',
  'Intervalo de estimación': 'Rango calculado mediante un método para expresar incertidumbre.',
  'Registro financiero': 'Documento que conserva datos y comprobantes de ingresos, gastos o movimientos.',
  'Privacidad en blockchain': 'Grado en que la actividad y sus vínculos con identidades pueden ser observados.',
  'Mediana': 'Valor central de un conjunto de datos ordenado.',
  'Valor atípico': 'Observación que se aleja notablemente del patrón general de los datos.',
  'Muestra autoseleccionada': 'Grupo formado por personas que deciden participar voluntariamente.',
  'Hecho confirmado': 'Afirmación respaldada por evidencia verificable y atribuible.',
  'Incentivo económico': 'Beneficio monetario que puede influir en una decisión o recomendación.',
  'Riesgo de concentración': 'Exposición elevada a una sola fuente, entidad, proveedor o componente.',
  'Riesgo de paridad': 'Posibilidad de que un token diseñado para mantener una referencia de valor se aparte de ella.',
  'Brecha de datos': 'Discontinuidad entre observaciones de una serie que puede deberse a cambios reales o ausencia de registros.',
  'Sesgo retrospectivo': 'Tendencia a creer, después de conocer un resultado, que era más previsible de lo que realmente era.',
  'Simulación histórica': 'Reproducción de un escenario con datos pasados y supuestos definidos; no predice ni garantiza resultados futuros.'
};

class QuizQuestion {
  const QuizQuestion(this.prompt, this.options, this.correct, this.explanation);
  final String prompt;
  final List<String> options;
  final int correct;
  final String explanation;
}

const quizQuestions = <QuizQuestion>[
  QuizQuestion('¿Qué diferencia mejor liquidez y solvencia?', [
    'Son exactamente lo mismo',
    'Liquidez atiende pagos próximos; solvencia considera obligaciones y recursos en conjunto',
    'Solvencia solo mide efectivo diario',
    'Liquidez garantiza ingresos futuros',
  ], 1, 'La liquidez se relaciona con disponibilidad inmediata y la solvencia con la capacidad patrimonial general.'),
  QuizQuestion('¿Qué caracteriza a una red permisionada?', [
    'No tiene reglas',
    'Todos los datos son necesariamente secretos',
    'Algunas funciones se reservan a participantes autorizados',
    'Garantiza ausencia de fallos',
  ], 2, 'El acceso a determinadas funciones está limitado por permisos definidos.'),
  QuizQuestion('¿Qué debe revisarse antes de comparar dos cifras?', [
    'Solo el color del gráfico',
    'El número de seguidores de quien las publica',
    'Que tengan títulos parecidos',
    'Unidades, escala, fecha y método de conversión',
  ], 3, 'Las unidades y la metodología deben ser compatibles para una comparación válida.'),

  QuizQuestion('¿Qué representa el patrimonio neto personal?', [
    'La suma de ingresos de un mes',
    'Activos menos pasivos en una fecha',
    'Solo el efectivo disponible',
    'El valor futuro garantizado de los bienes',
  ], 1, 'El patrimonio neto es la diferencia entre activos y pasivos; no equivale necesariamente a liquidez.'),
  QuizQuestion('¿Por qué dos datos de cierre pueden diferir?', [
    'Porque uno siempre es falso',
    'Porque el precio debe ser idéntico en todo momento',
    'Porque pueden usar zonas horarias o ventanas distintas',
    'Porque las fechas no importan',
  ], 2, 'La hora de corte y la metodología deben coincidir para comparar series.'),
  QuizQuestion('¿Qué mejora la trazabilidad de una afirmación?', [
    'Un gran número de seguidores',
    'Una frase repetida muchas veces',
    'Un diseño llamativo',
    'Enlaces a datos originales, método y fecha',
  ], 3, 'La evidencia rastreable permite comprobar el origen y el contexto de una afirmación.'),

  QuizQuestion('¿Qué indica un índice de 120 con base 100?', [
    'Un nivel 20 % superior a la base',
    'Una garantía de crecimiento futuro',
    'Que todos los componentes subieron igual',
    'Una caída del 20 %',
  ], 0, 'El índice compara el nivel observado con el periodo base.'),
  QuizQuestion('¿Son directamente comparables visitas y personas únicas?', [
    'Sí, siempre',
    'No, son unidades de análisis diferentes',
    'Solo si el informe es reciente',
    'Sí, si ambas cifras son grandes',
  ], 1, 'Una persona puede realizar varias visitas; las definiciones deben coincidir.'),
  QuizQuestion('¿Qué representa la depreciación lineal?', [
    'Una garantía de precio de venta',
    'Una predicción del mercado',
    'Una asignación del valor depreciable a lo largo de la vida útil',
    'Un ingreso automático',
  ], 2, 'La depreciación distribuye contablemente el valor depreciable.'),

  QuizQuestion('¿Qué describe mejor una blockchain?', [
    'Una base de datos distribuida con registros enlazados',
    'Una garantía de ganancias',
    'Una cuenta bancaria',
    'Un tipo de contraseña',
  ], 0, 'Una blockchain mantiene registros compartidos mediante mecanismos criptográficos y de consenso.'),
  QuizQuestion('¿Qué significa volatilidad?', [
    'Que el precio nunca cambia',
    'La magnitud de las variaciones de un valor',
    'Una promesa de rentabilidad',
    'La cantidad de usuarios de una aplicación',
  ], 1, 'La volatilidad describe cuánto varía un valor durante un periodo; no indica por sí sola qué ocurrirá después.'),
  QuizQuestion('¿Qué debes hacer si alguien te promete ganancias seguras y rápidas?', [
    'Enviar dinero antes de que termine la oferta',
    'Compartir tus claves para verificar tu cuenta',
    'Desconfiar y verificar la afirmación con fuentes independientes',
    'Pedir un préstamo para aprovechar la oportunidad',
  ], 2, 'Las ganancias no están garantizadas. La presión y las promesas extraordinarias son señales de alerta.'),
  QuizQuestion('¿Qué información nunca debes compartir?', [
    'Una explicación pública sobre blockchain',
    'Tu clave privada o códigos de acceso',
    'El nombre de una criptomoneda',
    'Una definición de volatilidad',
  ], 1, 'La clave privada y los códigos de acceso deben permanecer secretos.'),
  QuizQuestion('¿Un movimiento pasado del precio garantiza el movimiento futuro?', [
    'Sí, siempre',
    'Solo si aparece en un gráfico',
    'No; los datos pasados no garantizan resultados futuros',
    'Sí, si muchas personas lo publican',
  ], 2, 'Los datos históricos describen el pasado. No eliminan la incertidumbre ni garantizan resultados.'),

  QuizQuestion('¿Para qué sirve un presupuesto personal?', [
    'Para garantizar ingresos futuros',
    'Para organizar ingresos, gastos y prioridades',
    'Para eliminar cualquier imprevisto',
    'Para conocer el precio futuro de un activo',
  ], 1, 'Un presupuesto ayuda a comprender y organizar el dinero disponible; no garantiza resultados ni elimina imprevistos.'),
  QuizQuestion('¿Qué puede provocar una red congestionada?', [
    'Que desaparezcan todos los riesgos',
    'Que las comisiones o los tiempos de confirmación aumenten',
    'Que todas las transacciones sean gratuitas',
    'Que el precio futuro quede asegurado',
  ], 1, 'La demanda elevada puede superar la capacidad disponible y afectar costes y tiempos.'),
  QuizQuestion('¿Qué debes revisar al comparar datos de distintas fuentes?', [
    'Solo el color del gráfico',
    'La fecha, metodología y procedencia de los datos',
    'Cuál fuente promete el mayor resultado',
    'La cantidad de seguidores del autor',
  ], 1, 'La procedencia, fecha y metodología permiten interpretar las diferencias y limitaciones de los datos.'),
  QuizQuestion('¿Qué describe el riesgo de contraparte?', [
    'La posibilidad de que una entidad no cumpla sus obligaciones',
    'Una variación normal de una cifra',
    'Una actualización de software',
    'La cantidad de bloques de una red',
  ], 0, 'Depender de una empresa o intermediario implica riesgos de solvencia, operación y cumplimiento.'),
  QuizQuestion('¿Cómo se debe tratar una afirmación extraordinaria en redes sociales?', [
    'Compartirla inmediatamente',
    'Creerla si tiene muchas reacciones',
    'Buscar la fuente original y contrastar la evidencia',
    'Aceptar cualquier captura de pantalla como prueba',
  ], 2, 'La popularidad no demuestra veracidad. Hay que revisar el origen, la fecha y fuentes independientes.'),
  QuizQuestion('¿Qué describe la inflación?', [
    'La subida de un único producto',
    'Un aumento generalizado de precios durante un periodo',
    'Una garantía de ahorro',
    'Una caída obligatoria de todos los salarios',
  ], 1, 'La inflación se refiere a un aumento general de precios; su impacto varía según los gastos de cada hogar.'),
  QuizQuestion('¿Qué es la gobernanza de un protocolo?', [
    'El precio de su token',
    'El proceso para proponer y adoptar cambios',
    'Una garantía de que no habrá errores',
    'La contraseña de los desarrolladores',
  ], 1, 'La gobernanza describe cómo se debaten y deciden cambios; los mecanismos varían entre proyectos.'),
  QuizQuestion('¿Qué puede explicar diferencias entre cotizaciones?', [
    'La hora, liquidez y fuente de los datos',
    'Que una cifra sea siempre falsa',
    'Que el futuro esté asegurado',
    'El número de seguidores de una cuenta',
  ], 0, 'Las cotizaciones pueden diferir por momento, mercado, liquidez y metodología de cada proveedor.'),
  QuizQuestion('¿Cuál es una señal de ingeniería social?', [
    'Una explicación técnica documentada',
    'Una petición urgente de códigos bajo presión',
    'Una política pública de privacidad',
    'Una actualización publicada oficialmente',
  ], 1, 'La urgencia y la solicitud de códigos privados son tácticas frecuentes de manipulación.'),
  QuizQuestion('¿Qué conviene revisar al evaluar una recomendación patrocinada?', [
    'Solo la cantidad de visualizaciones',
    'Si existen pagos, comisiones o relaciones comerciales',
    'Si utiliza muchos emojis',
    'Si promete resultados seguros',
  ], 1, 'Los incentivos comerciales pueden influir en una recomendación y deben declararse con transparencia.'),
  QuizQuestion('¿Qué representa el flujo de caja?', [
    'Solo el valor de los activos digitales',
    'Las entradas y salidas de dinero durante un periodo',
    'Una garantía de ingresos',
    'El precio de una moneda',
  ], 1, 'El flujo de caja permite observar cuándo entra y sale dinero; no garantiza que los compromisos futuros estén cubiertos.'),
  QuizQuestion('¿Qué afirmación sobre los mecanismos de consenso es correcta?', [
    'Todos usan exactamente el mismo método',
    'La prueba de trabajo y la de participación tienen diseños y riesgos distintos',
    'El consenso elimina todos los errores',
    'Un mecanismo garantiza la seguridad absoluta',
  ], 1, 'Los mecanismos tienen supuestos, requisitos y compromisos diferentes; ninguno elimina todos los riesgos.'),
  QuizQuestion('¿Qué debes hacer si un conjunto de datos parece incompleto?', [
    'Ignorar su procedencia',
    'Explicar límites y comprobar metodología y origen',
    'Asumir que la gráfica es correcta',
    'Completar los datos inventando valores',
  ], 1, 'La calidad y procedencia determinan qué conclusiones pueden sostenerse.'),
  QuizQuestion('¿Qué significa costo de oportunidad?', [
    'El precio más alto de un producto',
    'La mejor alternativa a la que se renuncia al elegir',
    'Una ganancia garantizada',
    'Un impuesto obligatorio',
  ], 1, 'Toda elección implica alternativas; el costo de oportunidad considera la mejor opción descartada.'),
  QuizQuestion('¿Qué demuestra una auditoría de código?', [
    'Que un proyecto nunca tendrá errores',
    'Que toda inversión está protegida',
    'Que se revisó cierto alcance y versión del código',
    'Que el equipo no puede cambiar el programa',
  ], 2, 'Una auditoría tiene alcance y fecha concretos; no garantiza ausencia total de fallos ni cubre cambios posteriores.'),
  QuizQuestion('¿Qué ayuda a reducir el sesgo de confirmación?', [
    'Leer solo opiniones similares',
    'Buscar evidencia que pueda contradecir la hipótesis',
    'Ignorar las fuentes originales',
    'Elegir la publicación más popular',
  ], 1, 'Contrastar evidencia contraria ayuda a evitar que una creencia previa determine la conclusión.'),
  QuizQuestion('¿Qué demuestra una correlación entre dos variables?', [
    'Que una variable siempre causa la otra',
    'Que no existe incertidumbre',
    'Que existe una asociación, pero no necesariamente causalidad',
    'Que los datos son necesariamente falsos',
  ], 2, 'La correlación describe asociación. Para sostener causalidad se necesita evidencia y un diseño apropiado.'),
  QuizQuestion('¿Qué función cumple un oráculo en una blockchain?', [
    'Garantizar que todo dato externo sea verdadero',
    'Comunicar datos externos a un contrato inteligente',
    'Eliminar los riesgos del software',
    'Reemplazar todos los nodos',
  ], 1, 'Un oráculo comunica información externa, pero la calidad y veracidad de esa fuente siguen siendo cuestiones importantes.'),
  QuizQuestion('¿Qué debe compararse al revisar dos informes técnicos?', [
    'Solo el diseño de sus portadas',
    'Cuál tiene más seguidores',
    'Metodología, fecha, evidencia y limitaciones',
    'Cuál presenta la conclusión más segura',
  ], 2, 'La metodología, la fecha, la evidencia y las limitaciones permiten valorar el alcance real de cada informe.'),
  QuizQuestion('¿Qué permite conocer el costo total de una deuda?', [
    'Solo el importe que se recibe al inicio',
    'El importe, los intereses, el plazo y los cargos aplicables',
    'Una garantía de que siempre se podrá pagar',
    'Únicamente la cuota del primer periodo',
  ], 1, 'El costo total puede incluir intereses, comisiones y otros cargos; hay que revisar todas las condiciones.'),
  QuizQuestion('¿Qué limitación tiene un puente entre blockchains?', [
    'Elimina todos los riesgos de las redes conectadas',
    'Hace que todas las redes compartan automáticamente sus reglas',
    'Añade componentes y supuestos de seguridad propios',
    'Garantiza que los datos externos sean verdaderos',
  ], 2, 'Los puentes añaden mecanismos adicionales que pueden tener errores o concentrar controles.'),
  QuizQuestion('¿Qué indica que una muestra sea representativa?', [
    'Que contiene solo muchos registros',
    'Que refleja características relevantes de la población estudiada',
    'Que todos los datos confirman la hipótesis',
    'Que fue publicada en redes sociales',
  ], 1, 'La representatividad depende del método de selección y de quién quedó incluido o excluido.'),
  QuizQuestion('¿Qué conviene revisar antes de aceptar un contrato de servicio?', [
    'Solo el diseño de la página',
    'Entidad responsable, costos, condiciones y reclamaciones',
    'La cantidad de seguidores del proveedor',
    'Una promesa de resultados garantizados',
  ], 1, 'Las condiciones, los costos y la entidad responsable definen obligaciones y derechos.'),
  QuizQuestion('¿Por qué una métrica aislada no demuestra una causa?', [
    'Porque las métricas nunca sirven',
    'Porque puede describir una asociación sin descartar otras explicaciones',
    'Porque toda cifra es falsa',
    'Porque una cifra popular siempre es correcta',
  ], 1, 'Una medida describe lo que captura, pero no descarta variables externas ni errores de método.'),
  QuizQuestion('¿Qué demuestra que una afirmación sea popular?', [
    'Que ha sido verificada por especialistas',
    'Que necesariamente es verdadera',
    'Que muchas personas la repiten, no que esté demostrada',
    'Que no necesita fuentes',
  ], 2, 'La popularidad no sustituye evidencia verificable ni revisión independiente.'),
  QuizQuestion('¿Cuál es una diferencia entre gastos fijos y variables?', [
    'Los fijos suelen repetirse; los variables cambian según circunstancias',
    'Los gastos variables nunca se registran',
    'Los gastos fijos siempre son innecesarios',
    'No existe ninguna diferencia',
  ], 0, 'La clasificación ayuda a describir el presupuesto, aunque algunos gastos habituales también pueden cambiar.'),
  QuizQuestion('¿Qué significa finalidad en una blockchain?', [
    'Que un precio nunca cambiará',
    'El grado de confianza de que un registro aceptado no será reemplazado',
    'Que todo dato externo es verdadero',
    'Que desaparecen los errores de software',
  ], 1, 'La finalidad se relaciona con la estabilidad del registro; sus reglas y garantías dependen del protocolo.'),
  QuizQuestion('¿Cómo debes tratar un mensaje inesperado de supuesto soporte técnico?', [
    'Compartir los códigos para demostrar tu identidad',
    'Instalar cualquier herramienta que recomiende',
    'Verificar por un canal oficial independiente y no compartir secretos',
    'Pagar para evitar que bloqueen la cuenta',
  ], 2, 'La suplantación suele usar urgencia y pedir accesos. Verifica por separado y protege contraseñas y códigos.'),
  QuizQuestion('¿Qué describe mejor la mediana?', [
    'La suma de todos los valores',
    'El valor central de los datos ordenados',
    'El valor más grande siempre',
    'La cantidad de observaciones faltantes',
  ], 1, 'La mediana es el valor central de una serie ordenada y suele verse menos afectada por valores extremos que la media.'),
  QuizQuestion('¿Qué limitación puede tener una encuesta abierta en redes?', [
    'Siempre representa a toda la población',
    'No puede contener preguntas',
    'Puede atraer respuestas de personas que se autoseleccionan',
    'No necesita indicar cuándo se realizó',
  ], 2, 'Las personas que deciden participar pueden diferir de quienes no responden, lo que limita la representatividad.'),
  QuizQuestion('¿Qué debes hacer al leer una noticia sobre un supuesto ciberincidente?', [
    'Compartirla antes de verificar',
    'Asumir que toda interrupción implica robo de datos',
    'Separar hechos confirmados de declaraciones y aspectos no verificados',
    'Confiar solo en capturas sin fecha',
  ], 2, 'Una evaluación cuidadosa distingue evidencia, declaraciones e incertidumbre y consulta fuentes atribuibles.'),
  QuizQuestion('¿Cuál es un ejemplo de gasto imprevisto?', ['Una reparación urgente no anticipada', 'Una matrícula anunciada', 'Un alquiler mensual', 'Una factura habitual'], 0, 'Un gasto variable no es necesariamente imprevisto.'),
  QuizQuestion('¿Qué indica la frecuencia de muestreo?', ['Una garantía de precisión', 'Cada cuánto se registra un dato', 'El valor futuro', 'El tamaño de un token'], 1, 'La frecuencia describe el ritmo de observación.'),
  QuizQuestion('¿Qué aporta una tasa base?', ['Una certeza individual', 'Una promesa de resultado', 'La frecuencia en una población de referencia', 'Una prueba de causalidad'], 2, 'La tasa base aporta contexto estadístico, no certeza individual.'),
  QuizQuestion('¿Cuánto son 100 unidades al 10 % anual compuesto durante dos años?', ['110', '120', '121', '200'], 2, 'El segundo año se calcula sobre 110: 110 por 1,10 da 121.'),
  QuizQuestion('¿Cuántos puntos porcentuales hay entre 20 % y 25 %?', ['5', '25', '20', '45'], 0, 'La diferencia entre los porcentajes es de 5 puntos porcentuales.'),
  QuizQuestion('¿Qué conviene revisar en un gráfico con eje truncado?', ['Solo el color', 'La escala, las unidades y los valores', 'El número de seguidores', 'Únicamente el título'], 1, 'La escala puede modificar la impresión visual de las diferencias.'),
  QuizQuestion('Si los ingresos suben 5 % y los precios 8 %, ¿qué ocurre con el poder adquisitivo?', ['Aumenta 8 %', 'Disminuye', 'No cambia', 'Se duplica'], 1, 'Los precios crecen más que los ingresos nominales.'),
  QuizQuestion('¿Qué describe la precisión de una medición?', ['Su popularidad', 'Su precio', 'La consistencia de mediciones repetidas', 'Una garantía de exactitud'], 2, 'Mediciones consistentes pueden estar alejadas del valor real.'),
  QuizQuestion('¿Qué intenta separar un ajuste estacional?', ['Patrones recurrentes del calendario', 'Todos los errores posibles', 'La identidad de las personas', 'Las comisiones de un contrato'], 0, 'El ajuste estima patrones recurrentes y puede revisarse.'),
  QuizQuestion('Un gasto anual de 120 unidades equivale a una reserva mensual de:', ['120', '10', '60', '1'], 1, 'Dividir 120 entre 12 da 10 unidades mensuales.'),
  QuizQuestion('¿Qué demuestra por sí solo un identificador de transacción?', ['La identidad del propietario', 'Que no existe fraude', 'Permite localizar un registro', 'Que el activo es seguro'], 2, 'Un identificador sirve para localizar un registro, no para certificar su legitimidad.'),
  QuizQuestion('¿Por qué puede revisarse un dato provisional?', ['Porque llegaron registros adicionales', 'Porque toda cifra es falsa', 'Porque cambia el calendario', 'Porque desaparece la fuente'], 0, 'Los datos provisionales pueden actualizarse al recibirse información adicional.'),
  QuizQuestion('¿Cancelar un servicio garantiza un reembolso?', ['Siempre', 'Solo si hay publicidad', 'Sí, sin condiciones', 'No, depende de las condiciones aplicables'], 3, 'Cancelar cobros futuros y recibir una devolución son cuestiones distintas.'),

  QuizQuestion('¿Qué diferencia existe entre una cadena pública y la identidad civil?', ['Toda dirección revela automáticamente el nombre legal', 'Un registro público puede ser visible sin identificar por sí solo a la persona', 'La privacidad está garantizada en cualquier red', 'Los registros públicos no pueden consultarse'], 1, 'La visibilidad de una dirección o transacción no demuestra por sí sola quién controla esa dirección.'),
  QuizQuestion('¿Qué debe incluir una comparación de informes con definiciones distintas?', ['Solo el valor más alto', 'Una conversión improvisada', 'La definición de cada indicador y sus unidades', 'Una conclusión basada en el título'], 2, 'Si los indicadores miden cosas distintas, primero hay que explicar esa diferencia y evitar comparaciones directas.'),
  QuizQuestion('¿Por qué un presupuesto debe contemplar gastos anuales?', ['Porque todos ocurren cada semana', 'Para distribuir previsiones y evitar tratarlos como sorpresas mensuales', 'Porque eliminan cualquier emergencia', 'Para garantizar ingresos'], 1, 'Identificar gastos periódicos no mensuales ayuda a planificar con una visión más completa.'),
  QuizQuestion('¿Qué diferencia hay entre cancelar y obtener un reembolso?', ['Son siempre el mismo trámite', 'Cancelar elimina necesariamente todos los cargos pasados', 'El reembolso depende de condiciones y derechos aplicables', 'Un reembolso nunca requiere comprobantes'], 2, 'La cancelación puede detener renovaciones futuras, mientras que una devolución se rige por condiciones distintas.'),
  QuizQuestion('¿Qué permite evaluar el alcance de una auditoría?', ['Solo el logotipo del auditor', 'La versión examinada, metodología, fecha y exclusiones', 'La cantidad de seguidores del proyecto', 'Una promesa comercial'], 1, 'Una auditoría solo respalda conclusiones dentro del alcance y momento documentados.'),
  QuizQuestion('¿Qué es una marca de tiempo en un registro?', ['Una prueba infalible de la hora real del hecho externo', 'Un dato temporal asociado al registro según las reglas del sistema', 'Una identidad verificada', 'Una garantía de orden universal'], 1, 'La marca refleja el tiempo registrado por el sistema y debe interpretarse según su mecanismo y precisión.'),
  QuizQuestion('¿Qué significa que una cifra sea provisional?', ['Que no puede cambiar', 'Que es necesariamente falsa', 'Que puede revisarse cuando llegue información adicional', 'Que no tiene fecha'], 2, 'Las cifras provisionales pueden cambiar al completarse la recopilación o validación de datos.'),
  QuizQuestion('¿Qué demuestra un informe de reservas limitado?', ['La solvencia futura garantizada de una entidad', 'Que no existen obligaciones fuera del alcance', 'Solo los elementos y procedimientos descritos en su alcance', 'Que todos los activos son líquidos'], 2, 'Un informe acotado no equivale a una garantía absoluta ni demuestra aspectos que no examinó.'),
  QuizQuestion('¿Qué práctica protege mejor la privacidad al usar un dispositivo compartido?', ['Guardar contraseñas en el navegador público', 'Dejar la sesión abierta', 'Cerrar sesión y evitar guardar credenciales', 'Compartir códigos con quien use el equipo'], 2, 'Cerrar sesiones y no conservar credenciales reduce la exposición en equipos que otras personas pueden utilizar.'),
  QuizQuestion('¿Qué describe la solvencia de una entidad?', ['La rapidez de una página web', 'Su capacidad general para responder por sus obligaciones', 'El número de visitas', 'La cantidad de mensajes recibidos'], 1, 'La solvencia considera recursos y obligaciones en conjunto; no es lo mismo que disponer de efectivo inmediato.'),
  QuizQuestion('¿Qué debe hacerse ante una afirmación que no puede indicar qué evidencia la refutaría?', ['Aceptarla por ser convincente', 'Tratarla como no comprobable mientras no defina una prueba posible', 'Compartirla como hecho', 'Sustituir evidencia por popularidad'], 1, 'Una hipótesis comprobable debe admitir observaciones que puedan ponerla a prueba.'),
  QuizQuestion('¿Qué conviene hacer cuando un proveedor depende de servicios externos?', ['Suponer que nunca fallarán', 'Identificar dependencias, comunicación de incidentes y medidas de continuidad', 'Ignorar los proveedores', 'Confundir disponibilidad con seguridad absoluta'], 1, 'Las dependencias externas pueden afectar disponibilidad y recuperación; conocerlas permite evaluar límites.'),
];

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
  int selected = 0;
  Set<String> completed = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      completed.addAll(prefs.getStringList('lesson_progress_v1') ?? []);
      loading = false;
    });
  }

  Future<void> _mark(String id, bool value) async {
    setState(() {
      if (value) {
        completed.add(id);
      } else {
        completed.remove(id);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('lesson_progress_v1', completed.toList());
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(backgroundColor: navy, body: Center(child: CircularProgressIndicator(color: teal)));
    }
    final pages = [
      HomePage(done: completed.length, onGo: (i) => setState(() => selected = i)),
      AcademyPage(completed: completed, onMark: _mark),
      const ConceptsPage(),
      const SafetyPage(),
      ProgressPage(completed: completed, onReset: () async {
        if (mounted) setState(() => completed = {});
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove('lesson_progress_v1');
      }),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: selected, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (i) => setState(() => selected = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.school_outlined), label: 'Academia'),
          NavigationDestination(icon: Icon(Icons.query_stats), label: 'Laboratorio'),
          NavigationDestination(icon: Icon(Icons.shield_outlined), label: 'Seguridad'),
          NavigationDestination(icon: Icon(Icons.insights_outlined), label: 'Progreso'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.done, required this.onGo});
  final int done;
  final ValueChanged<int> onGo;
  @override
  Widget build(BuildContext context) {
    final total = modules.fold<int>(0, (sum, module) => sum + module.lessons.length);
    return ListView(padding: const EdgeInsets.all(20), children: [
      const SizedBox(height: 10),
      const Text('EDUTRADING', style: TextStyle(color: teal, letterSpacing: 3, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Aprende a comprender\nla economía digital.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800)),
      const SizedBox(height: 20),
      Card(color: panel, child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('TU APRENDIZAJE', style: TextStyle(color: teal, letterSpacing: 1.4)),
        const SizedBox(height: 8),
        Text(done.toString() + ' de ' + total.toString() + ' lecciones', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 9),
        LinearProgressIndicator(value: total == 0 ? 0 : done / total, color: teal, backgroundColor: navy),
        const SizedBox(height: 6),
        const Text('El progreso se guarda en este dispositivo.', style: TextStyle(color: muted, fontSize: 12)),
      ]))),
      const SizedBox(height: 20),
      _HomeTile(icon: Icons.menu_book_outlined, title: 'Academia', subtitle: 'Seis módulos de aprendizaje.', onTap: () => onGo(1)),
      _HomeTile(icon: Icons.query_stats, title: 'Laboratorio de trading simulado', subtitle: 'Gráficos dinámicos y profesor integrado para aprender a leer el mercado.', onTap: () => onGo(2)),
      _HomeTile(icon: Icons.shield_outlined, title: 'Seguridad digital', subtitle: 'Reconoce estafas y protege tu información.', onTap: () => onGo(3)),
      _HomeTile(icon: Icons.insights_outlined, title: 'Mi progreso', subtitle: 'Consulta tus temas estudiados.', onTap: () => onGo(4)),
      const _Notice(text: 'Aplicación educativa. No permite operar, no se conecta a plataformas financieras y no ofrece recomendaciones de inversión.'),
    ]);
  }
}

class _HomeTile extends StatelessWidget {
  const _HomeTile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
    color: panel,
    margin: const EdgeInsets.only(bottom: 9),
    child: ListTile(onTap: onTap, leading: Icon(icon, color: teal), title: Text(title), subtitle: Text(subtitle, style: const TextStyle(color: muted)), trailing: const Icon(Icons.chevron_right)),
  );
}

class AcademyPage extends StatelessWidget {
  const AcademyPage({super.key, required this.completed, required this.onMark});
  final Set<String> completed;
  final Future<void> Function(String, bool) onMark;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('ACADEMIA', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    const Text('Aprende paso a paso', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
    const Text('Estudia cada explicación y marca el tema al terminar.', style: TextStyle(color: muted)),
    const SizedBox(height: 10),
    FilledButton.icon(
      onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const QuizPage())),
      icon: const Icon(Icons.quiz_outlined),
      label: const Text('Realizar evaluación de conocimientos'),
    ),
    const SizedBox(height: 12),
    ...modules.asMap().entries.map((entry) => Card(
      color: panel,
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        leading: CircleAvatar(backgroundColor: const Color(0x2621C7B7), child: Text((entry.key + 1).toString(), style: const TextStyle(color: teal))),
        title: Text(entry.value.title),
        subtitle: Text(entry.value.description, style: const TextStyle(color: muted, fontSize: 12)),
        children: entry.value.lessons.asMap().entries.map((item) {
          final id = entry.key.toString() + '_' + item.key.toString();
          return CheckboxListTile(
            value: completed.contains(id),
            onChanged: (value) => onMark(id, value ?? false),
            activeColor: teal,
            title: Text(item.value.title),
            subtitle: Text(item.value.description),
            secondary: IconButton(
              tooltip: 'Leer explicación completa',
              icon: const Icon(Icons.menu_book_outlined, color: teal),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => LessonDetailPage(
                  title: item.value.title,
                  description: item.value.description,
                  content: lessonDetails[item.value.title] ?? item.value.description,
                ),
              )),
            ),
            controlAffinity: ListTileControlAffinity.leading,
          );
        }).toList(),
      ),
    )),
  ]);
}

class LessonDetailPage extends StatelessWidget {
  const LessonDetailPage({super.key, required this.title, required this.description, required this.content});
  final String title;
  final String description;
  final String content;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Lección')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('ACADEMIA · EXPLICACIÓN', style: TextStyle(color: teal, letterSpacing: 1.5, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Text(title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text(description, style: const TextStyle(color: muted, fontSize: 15)),
      const SizedBox(height: 20),
      Card(color: panel, child: Padding(
        padding: const EdgeInsets.all(18),
        child: Text(content, style: const TextStyle(fontSize: 16, height: 1.55)),
      )),
      const _Notice(text: 'Contenido educativo. Los ejemplos explican conceptos y riesgos; no son señales ni instrucciones para comprar o vender activos.'),
    ]),
  );
}

class ConceptsPage extends StatefulWidget {
  const ConceptsPage({super.key});
  @override
  State<ConceptsPage> createState() => _ConceptsPageState();
}

class _ConceptsPageState extends State<ConceptsPage> {
  int selectedTopic = 0;
  int candleOffset = 0;
  bool playing = false;
  Timer? _timer;
  final Set<int> viewedTopics = {};
  bool loading = true;
  int practiceScenarioIndex = 0;
  int? practiceAnswer;
  bool practiceAnswered = false;
  int practiceScore = 0;
  int practiceCompleted = 0;
  bool autoHintVisible = true;
  bool autoHintIsScenario = true;
  String autoHintTitle = 'Nueva situación de práctica';
  String autoHintMessage = 'Observa primero qué datos aparecen, cuál es el intervalo y qué información falta antes de interpretar el gráfico.';

  static const practiceScenarios = <_PracticeScenario>[
    _PracticeScenario(
      title: 'Lee el rango de una vela',
      prompt: 'En una vela, ¿qué datos permiten conocer el recorrido completo observado durante ese intervalo?',
      options: ['Apertura y cierre', 'Máximo y mínimo', 'Solo el precio de cierre', 'El color del cuerpo'],
      correct: 1,
      topicIndex: 0,
      explanation: 'El máximo y el mínimo delimitan los extremos observados. La apertura y el cierre describen dónde comenzó y terminó el intervalo.',
    ),
    _PracticeScenario(
      title: 'Compara máximos y mínimos',
      prompt: 'En varios segmentos consecutivos, los máximos y mínimos se desplazan gradualmente hacia arriba. ¿Qué descripción histórica encaja mejor?',
      options: ['Tendencia ascendente', 'Movimiento lateral', 'Ausencia de variación', 'Datos necesariamente manipulados'],
      correct: 0,
      topicIndex: 1,
      explanation: 'Una secuencia de máximos y mínimos crecientes puede describirse como tendencia ascendente. Es una descripción del tramo observado, no una predicción.',
    ),
    _PracticeScenario(
      title: 'Reconoce un rango',
      prompt: 'Durante muchos intervalos, los valores oscilan dentro de una franja parecida sin progresar claramente en una dirección. ¿Cómo se describe?',
      options: ['Tendencia definida', 'Movimiento lateral o consolidación', 'Ruptura confirmada', 'Dato de cierre ausente'],
      correct: 1,
      topicIndex: 5,
      explanation: 'Cuando los valores permanecen dentro de un rango relativamente acotado, se describe como movimiento lateral o consolidación. La escala y el periodo pueden cambiar esa lectura.',
    ),
    _PracticeScenario(
      title: 'Distingue una ruptura falsa',
      prompt: 'Una observación supera brevemente un rango y las siguientes vuelven a quedar dentro. ¿Qué interpretación prudente corresponde?',
      options: ['El cambio quedó garantizado', 'Ruptura falsa posible; falta contexto', 'La serie dejó de tener volatilidad', 'El rango nunca existió'],
      correct: 1,
      topicIndex: 4,
      explanation: 'Un movimiento breve fuera del rango que revierte puede ser una falsa ruptura. Hay que revisar más observaciones y la calidad de los datos; no existe confirmación infalible.',
    ),
    _PracticeScenario(
      title: 'Detecta datos incompletos',
      prompt: 'Una serie tiene intervalos ausentes justo durante un movimiento brusco. ¿Qué debes concluir primero?',
      options: ['Que el precio no cambió', 'Que la tendencia es segura', 'Que la interpretación tiene una limitación importante', 'Que los datos ausentes pueden ignorarse'],
      correct: 2,
      topicIndex: 6,
      explanation: 'Los intervalos ausentes pueden ocultar parte del movimiento y distorsionar medidas de variación. Antes de interpretar, hay que identificar la ausencia y su posible efecto.',
    ),
    _PracticeScenario(
      title: 'Compara cuerpo y mechas',
      prompt: 'Dos velas tienen cuerpos pequeños, pero una presenta mechas mucho más largas. ¿Qué describe mejor esa diferencia?',
      options: ['La segunda tuvo un rango observado más amplio', 'Ambas tuvieron exactamente el mismo recorrido', 'La primera tuvo más volumen necesariamente', 'La segunda garantiza un cambio de tendencia'],
      correct: 0,
      topicIndex: 8,
      explanation: 'Las mechas muestran extremos alcanzados fuera del cuerpo. Mechas más largas pueden reflejar mayor recorrido dentro del intervalo, pero no permiten deducir por sí solas volumen, causa ni dirección futura.',
    ),
    _PracticeScenario(
      title: 'Detecta una escala temporal distinta',
      prompt: 'Un gráfico de una hora parece lateral, mientras que uno diario muestra una secuencia de máximos y mínimos crecientes. ¿Qué conclusión es más rigurosa?',
      options: ['Uno de los gráficos tiene que estar manipulado', 'Las dos lecturas pueden describir escalas distintas', 'El gráfico corto siempre tiene prioridad', 'La tendencia diaria garantiza el siguiente intervalo'],
      correct: 1,
      topicIndex: 9,
      explanation: 'Cada intervalo resume distinta cantidad de información. Dos escalas pueden mostrar estructuras diferentes sin contradecirse; hay que indicar el marco temporal al describirlas.',
    ),
    _PracticeScenario(
      title: 'Interpreta el volumen con cautela',
      prompt: 'Una gráfica muestra una columna de volumen alta, pero no identifica proveedor ni unidad. ¿Qué falta antes de interpretarla?',
      options: ['Nada; una columna alta siempre confirma una causa', 'La fuente, unidad y metodología del volumen', 'Solo cambiar el color de la columna', 'Suponer que representa todas las plataformas'],
      correct: 1,
      topicIndex: 10,
      explanation: 'El volumen puede representar unidades, contratos o actividad de una fuente concreta. Sin procedencia y metodología no es correcto asumir que cubre todo el mercado ni atribuirle una causa.',
    ),
    _PracticeScenario(
      title: 'Compara precios cotizados',
      prompt: 'Una pantalla presenta un precio de referencia y otro ligeramente distinto para la operación hipotética. ¿Qué concepto puede explicar parte de la diferencia?',
      options: ['Diferencial entre cotizaciones y costes asociados', 'Una garantía de rentabilidad', 'Una tendencia confirmada', 'La eliminación del riesgo'],
      correct: 0,
      topicIndex: 11,
      explanation: 'El diferencial es la distancia entre cotizaciones de compra y venta publicadas. También pueden existir comisiones y otros costes. Las condiciones dependen del proveedor y del momento; el ejemplo solo ilustra el concepto.',
    ),
    _PracticeScenario(
      title: 'Separa noticia y causalidad',
      prompt: 'Una variación aparece poco después de una noticia económica. ¿Qué permite afirmar esa coincidencia por sí sola?',
      options: ['Que la noticia causó todo el movimiento', 'Que no hubo otros factores', 'Que existe coincidencia temporal, no causalidad demostrada', 'Que el dato es necesariamente falso'],
      correct: 2,
      topicIndex: 12,
      explanation: 'La cercanía temporal no demuestra causalidad. Se necesitan fuentes, contexto, comparación con otros factores y una metodología adecuada para sostener una explicación.',
    ),
    _PracticeScenario(
      title: 'Compara series con bases distintas',
      prompt: 'Dos índices parten de bases diferentes. El índice A pasa de 100 a 110 y el B de 250 a 275. ¿Qué lectura permite compararlos?',
      options: ['A creció más porque terminó en 110', 'Ambos registraron un aumento del 10 %', 'B creció más porque sus cifras son mayores', 'No se pueden comparar nunca'],
      correct: 1,
      topicIndex: 13,
      explanation: 'Las cifras absolutas usan bases distintas, pero ambos índices aumentaron un 10 % respecto de su propio punto inicial. La comparación requiere porcentajes calculados con la misma lógica y periodos equivalentes.',
    ),
    _PracticeScenario(
      title: 'Distingue correlación de causalidad',
      prompt: 'En una muestra ficticia, dos series suben durante el mismo mes. No se conoce la metodología ni se han revisado otras variables. ¿Qué conclusión está respaldada?',
      options: ['Una serie causó la subida de la otra', 'La coincidencia demuestra una relación permanente', 'Se observa asociación temporal, pero la causa no está establecida', 'Las dos series miden lo mismo'],
      correct: 2,
      topicIndex: 14,
      explanation: 'Dos variables pueden moverse juntas por azar, por una tercera variable o por una relación indirecta. Sin diseño y evidencia adecuados, solo puede describirse la asociación observada.',
    ),
    _PracticeScenario(
      title: 'Detecta una muestra sesgada',
      prompt: 'Un informe recoge respuestas solo de personas que decidieron participar en un foro especializado. ¿Qué limitación debe señalarse?',
      options: ['La muestra representa automáticamente a toda la población', 'Puede existir sesgo de autoselección', 'El tamaño de la muestra elimina cualquier sesgo', 'Las respuestas son necesariamente falsas'],
      correct: 1,
      topicIndex: 15,
      explanation: 'Quienes participan voluntariamente pueden tener características distintas de quienes no responden. Aumentar el número de respuestas no corrige por sí solo el sesgo de selección.',
    ),
    _PracticeScenario(
      title: 'Evalúa profundidad y cobertura',
      prompt: 'Dos informes muestran actividad parecida, pero uno cubre una sola plataforma y el otro agrega varias fuentes. ¿Qué dato es esencial antes de compararlos?',
      options: ['El color de sus gráficos', 'La cobertura, unidad y metodología de cada fuente', 'El título más llamativo', 'Suponer que ambas fuentes representan todo el mercado'],
      correct: 1,
      topicIndex: 16,
      explanation: 'La cobertura y la metodología determinan qué actividad se incluye. Una cifra de una sola fuente no equivale necesariamente al total agregado de varias fuentes.',
    ),
    _PracticeScenario(
      title: 'Resuelve evidencia contradictoria',
      prompt: 'Dos proveedores publican valores distintos para el mismo periodo y no explican su hora de corte. ¿Cuál es la respuesta más rigurosa?',
      options: ['Elegir el valor que parece más conveniente', 'Promediarlos sin revisar nada', 'Suspender la conclusión y verificar horarios, unidades y metodología', 'Afirmar que ambos manipulan datos'],
      correct: 2,
      topicIndex: 16,
      explanation: 'La discrepancia puede deberse a horarios, fuentes, unidades o métodos distintos. Antes de concluir, hay que hacer comparables los datos y documentar lo que siga sin resolverse.',
    ),
    _PracticeScenario(
      title: 'Normaliza marcas de tiempo',
      prompt: 'Dos registros muestran las 09:00, pero uno está en UTC y otro en hora local UTC−5. ¿Qué debes hacer antes de unir las series?',
      options: ['Ordenarlos solo por la hora escrita', 'Convertir ambos a una misma referencia temporal', 'Eliminar la fecha', 'Suponer que representan el mismo instante'],
      correct: 1,
      topicIndex: 17,
      explanation: 'La misma hora escrita puede representar instantes diferentes. Normalizar la referencia temporal permite ordenar y comparar observaciones sin desplazarlas accidentalmente.',
    ),
    _PracticeScenario(
      title: 'Identifica una serie ajustada',
      prompt: 'Un proveedor ofrece dos columnas históricas para el mismo activo: una ajustada por eventos corporativos y otra sin ajustes. ¿Qué comparación es correcta?',
      options: ['Mezclarlas sin documentarlo', 'Tratar ambas como si fueran idénticas', 'Identificar la metodología y comparar series del mismo tipo', 'Descartar siempre la serie sin ajustes'],
      correct: 2,
      topicIndex: 18,
      explanation: 'Las dos series pueden responder a definiciones legítimas diferentes. La comparación requiere conocer qué eventos incorpora cada una y mantener una metodología coherente.',
    ),
    _PracticeScenario(
      title: 'Lee la escala del gráfico',
      prompt: 'Una gráfica cambia de escala lineal a logarítmica y la pendiente parece distinta. ¿Qué explica mejor el cambio visual?',
      options: ['La escala transforma la distancia representada', 'Los datos necesariamente fueron alterados', 'La escala logarítmica elimina la volatilidad', 'La pendiente visual demuestra causalidad'],
      correct: 0,
      topicIndex: 19,
      explanation: 'Las escalas representan las variaciones de manera diferente. Antes de comparar pendientes, hay que leer las etiquetas del eje y conocer la transformación usada.',
    ),
    _PracticeScenario(
      title: 'Distingue cierre de dato perdido',
      prompt: 'Una serie no contiene observaciones durante el fin de semana y el proveedor declara que la fuente no opera esos días. ¿Qué descripción es más precisa?',
      options: ['Faltan datos por un fallo confirmado', 'Es una pausa compatible con el calendario declarado', 'El valor permaneció constante', 'La serie debe interpolarse automáticamente'],
      correct: 1,
      topicIndex: 20,
      explanation: 'La ausencia puede corresponder al calendario normal de la fuente. Se debe documentar la sesión y no inventar observaciones para llenar el intervalo.',
    ),
    _PracticeScenario(
      title: 'Examina un indicador derivado',
      prompt: 'Dos analistas calculan el mismo indicador con ventanas de distinta duración y obtienen curvas diferentes. ¿Qué factor debe revisarse?',
      options: ['Solo el color de las curvas', 'La fórmula, los parámetros y los datos de entrada', 'Cuál curva parece más atractiva', 'Suponer que una predice con certeza el futuro'],
      correct: 1,
      topicIndex: 21,
      explanation: 'Los parámetros afectan la transformación de los datos históricos. Para comparar resultados hay que documentar fórmula, ventana y fuente; ningún indicador garantiza resultados futuros.',
    ),

    _PracticeScenario(
      title: 'Compara formas de distribución',
      prompt: 'Dos muestras tienen el mismo promedio, pero una concentra casi todos sus valores cerca del centro y la otra presenta dos grupos separados. ¿Qué conclusión es más precisa?',
      options: ['Las distribuciones son idénticas', 'El promedio no describe por sí solo la forma de ambas muestras', 'La muestra con dos grupos está necesariamente mal', 'El promedio demuestra causalidad'],
      correct: 1,
      topicIndex: 22,
      explanation: 'El mismo promedio puede coexistir con distribuciones muy distintas. Conviene revisar forma, dispersión, asimetría y posibles grupos antes de resumir los datos.',
    ),
    _PracticeScenario(
      title: 'Investiga un valor atípico',
      prompt: 'Un registro es diez veces mayor que los demás. No hay documentación que explique la diferencia. ¿Qué procedimiento es más riguroso?',
      options: ['Eliminarlo sin dejar registro', 'Cambiarlo por el promedio', 'Verificar la fuente, unidad y contexto antes de decidir cómo tratarlo', 'Afirmar que toda la muestra es falsa'],
      correct: 2,
      topicIndex: 23,
      explanation: 'Un valor extremo puede ser un error o una observación legítima. Debe investigarse y documentarse; cualquier análisis con exclusión debe mostrar el criterio y su efecto.',
    ),
    _PracticeScenario(
      title: 'Evalúa un suavizado',
      prompt: 'Una media móvil de ventana amplia parece más estable que la serie original. ¿Qué limitación debe señalarse?',
      options: ['El suavizado elimina todo error', 'La ventana puede ocultar variaciones breves y retrasar cambios visibles', 'La curva suavizada contiene más observaciones reales', 'La estabilidad visual garantiza continuidad'],
      correct: 1,
      topicIndex: 24,
      explanation: 'El suavizado transforma la serie y depende de la ventana elegida. La serie original debe conservarse para que el resumen no oculte fluctuaciones ni detalles temporales.',
    ),
    _PracticeScenario(
      title: 'Interpreta incertidumbre muestral',
      prompt: 'Dos muestras independientes de la misma población producen promedios algo distintos. ¿Qué explicación es compatible con este resultado?',
      options: ['La variación muestral puede producir diferencias', 'Una de las muestras es necesariamente fraudulenta', 'El promedio de una muestra es siempre exacto', 'Las poblaciones cambiaron obligatoriamente'],
      correct: 0,
      topicIndex: 25,
      explanation: 'Las muestras distintas pueden producir estimaciones diferentes por variabilidad muestral. Para interpretar la diferencia hay que revisar diseño, tamaño, dispersión e incertidumbre.',
    ),
    _PracticeScenario(
      title: 'Lee un valor p con cautela',
      prompt: 'Un informe presenta un valor p pequeño, pero no informa el tamaño del efecto ni describe sus supuestos. ¿Qué falta para interpretar el resultado?',
      options: ['Declarar probada la causalidad', 'Conocer diseño, supuestos, tamaño del efecto y relevancia práctica', 'Suponer que la hipótesis tiene esa misma probabilidad de ser verdadera', 'Ignorar el método porque el valor p es pequeño'],
      correct: 1,
      topicIndex: 26,
      explanation: 'El valor p no mide la magnitud del efecto ni la probabilidad de que una hipótesis sea verdadera. La interpretación requiere supuestos, diseño y contexto sustantivo.',
    ),

    _PracticeScenario(
      title: 'Interpreta un percentil',
      prompt: 'Un dato está en el percentil 80 de una muestra ordenada. ¿Qué descripción es la más adecuada?',
      options: ['Es un 80 % de probabilidad de ganar', 'Aproximadamente el 80 % de las observaciones queda en ese valor o por debajo, según el método usado', 'El dato es un 80 % mayor que la media', 'El dato garantiza un resultado futuro'],
      correct: 1,
      topicIndex: 27,
      explanation: 'El percentil describe la posición relativa dentro de una distribución observada. No expresa una probabilidad personal de éxito ni una predicción del siguiente dato.',
    ),
    _PracticeScenario(
      title: 'Compara medidas de dispersión',
      prompt: 'Dos conjuntos tienen la misma media, pero uno presenta una desviación estándar mayor. ¿Qué indica esa diferencia?',
      options: ['El segundo conjunto tiene mayor dispersión respecto de su media', 'El segundo conjunto tiene necesariamente una media mayor', 'Ambos conjuntos son idénticos', 'La desviación estándar demuestra causalidad'],
      correct: 0,
      topicIndex: 28,
      explanation: 'Una desviación estándar mayor indica mayor dispersión bajo la misma definición y unidades. No explica por sí sola la forma de la distribución ni el origen de las diferencias.',
    ),
    _PracticeScenario(
      title: 'Revisa un modelo probabilístico',
      prompt: 'Un informe aplica una distribución teórica sin explicar por qué sus supuestos describen los datos observados. ¿Qué revisión corresponde?',
      options: ['Aceptar el modelo por ser conocido', 'Comprobar supuestos y ajuste frente a las observaciones', 'Tratar todas las probabilidades como certezas', 'Eliminar los datos que no encajan'],
      correct: 1,
      topicIndex: 29,
      explanation: 'Un modelo probabilístico es una representación condicionada por supuestos. Debe contrastarse con los datos y documentar sus limitaciones, sin forzar observaciones para que encajen.',
    ),
    _PracticeScenario(
      title: 'Lee un intervalo de confianza',
      prompt: 'Un estudio informa un intervalo de confianza del 95 %. ¿Cuál es la interpretación estadística más rigurosa?',
      options: ['Hay un 95 % de probabilidad de que el parámetro fijo cambie dentro de este intervalo', 'El procedimiento usado cubriría el parámetro en aproximadamente el 95 % de repeticiones bajo sus supuestos', 'El resultado tiene un 95 % de importancia práctica', 'La estimación está libre de sesgo por definición'],
      correct: 1,
      topicIndex: 30,
      explanation: 'La cobertura del 95 % describe el comportamiento a largo plazo del procedimiento, si se cumplen sus supuestos. No elimina sesgos ni garantiza relevancia práctica.',
    ),
    _PracticeScenario(
      title: 'Detecta comparaciones múltiples',
      prompt: 'Un análisis realiza 40 pruebas y solo comunica la que obtuvo un valor p pequeño, sin mencionar las otras. ¿Qué problema debe investigarse?',
      options: ['La cantidad de pruebas no importa', 'Puede existir selección de resultados y aumento de falsos positivos', 'El resultado elegido demuestra causalidad', 'Las demás pruebas deben descartarse automáticamente'],
      correct: 1,
      topicIndex: 31,
      explanation: 'Cuando se realizan muchas pruebas, aumenta la posibilidad de encontrar resultados llamativos por azar. Hay que informar el conjunto de análisis y los ajustes aplicados.',

    ),
    _PracticeScenario(
      title: 'Detecta dependencia temporal',
      prompt: 'Una serie presenta valores consecutivos parecidos y su autocorrelación es positiva. ¿Qué indica esa observación?',
      options: ['Que los datos consecutivos pueden estar relacionados', 'Que cada observación es independiente', 'Que existe causalidad demostrada', 'Que el siguiente valor queda garantizado'],
      correct: 0,
      topicIndex: 32,
      explanation: 'La autocorrelación describe asociación entre observaciones de una misma serie separadas por ciertos intervalos. Puede afectar los análisis estadísticos, pero no demuestra por sí sola una causa ni permite asegurar el siguiente dato.',
    ),
    _PracticeScenario(
      title: 'Reconoce un patrón estacional',
      prompt: 'Una serie ficticia repite aumentos en determinados meses durante varios años. ¿Qué revisión ayuda a evaluar si existe estacionalidad?',
      options: ['Revisar varios ciclos completos y la metodología de calendario', 'Tomar únicamente el último dato', 'Afirmar que el patrón se repetirá siempre', 'Eliminar los años que no encajan'],
      correct: 0,
      topicIndex: 33,
      explanation: 'La estacionalidad requiere observar patrones que se repiten en ciclos comparables. Hay que revisar suficientes periodos, cambios estructurales y efectos de calendario; una repetición pasada no garantiza continuidad.',
    ),
    _PracticeScenario(
      title: 'Limita una extrapolación',
      prompt: 'Una línea resume una tendencia histórica y alguien la prolonga varios años fuera del rango observado. ¿Qué advertencia corresponde?',
      options: ['La extrapolación es una certeza matemática', 'La relación puede dejar de mantenerse fuera de los datos observados', 'La línea demuestra qué causó los cambios', 'No hace falta conocer el tamaño de la muestra'],
      correct: 1,
      topicIndex: 34,
      explanation: 'Una tendencia descriptiva resume el periodo observado. Fuera de ese rango pueden cambiar las condiciones, la estructura o la relación entre variables; toda extrapolación exige supuestos explícitos y cautela.',
    ),
    _PracticeScenario(
      title: 'Examina variables omitidas',
      prompt: 'Una regresión relaciona dos variables, pero el informe no explica qué otros factores relevantes quedaron fuera. ¿Qué limitación debe señalarse?',
      options: ['La asociación ya prueba causalidad', 'Las variables omitidas podrían influir en la relación estimada', 'Agregar variables siempre mejora el modelo', 'El coeficiente no depende de los datos'],
      correct: 1,
      topicIndex: 35,
      explanation: 'Una variable omitida relacionada con las variables analizadas puede sesgar la estimación. La regresión describe una relación bajo un modelo; por sí sola no establece causalidad ni corrige un diseño deficiente.',
    ),
    _PracticeScenario(
      title: 'Lee los residuos de un modelo',
      prompt: 'Los residuos de un modelo muestran un patrón curvo y una dispersión que aumenta con los valores ajustados. ¿Qué indica?',
      options: ['El modelo describe perfectamente los datos', 'Puede haber estructura no capturada y varianza no constante', 'Los residuos deben eliminarse', 'El patrón confirma una predicción futura'],
      correct: 1,
      topicIndex: 36,
      explanation: 'Los residuos deberían examinarse para detectar patrones, valores extremos y cambios de dispersión. Una estructura visible puede indicar que los supuestos o la forma del modelo no representan adecuadamente los datos.',
    ),

    _PracticeScenario(
      title: 'Evalúa la estabilidad de una serie',
      prompt: 'Una serie muestra que su promedio y su dispersión cambian notablemente entre la primera y la segunda mitad. ¿Qué cuestión estadística debe revisarse?',
      options: ['Si la serie cumple razonablemente la estacionariedad requerida por el análisis', 'Si el color del gráfico es uniforme', 'Si el último dato confirma todos los anteriores', 'Si se puede ignorar el cambio de periodo'],
      correct: 0,
      topicIndex: 37,
      explanation: 'La estacionariedad implica propiedades estadísticas relativamente estables en el tiempo, según la definición usada. Cambios en media o dispersión pueden invalidar ciertos análisis; hay que estudiar el contexto y no asumir estabilidad.',
    ),
    _PracticeScenario(
      title: 'Identifica un cambio estructural',
      prompt: 'Una serie mantiene un comportamiento durante años y después presenta un cambio persistente en su nivel. ¿Qué hipótesis conviene investigar?',
      options: ['Un posible cambio estructural en el proceso generador de datos', 'Que todos los registros anteriores son falsos', 'Que el nuevo nivel se mantendrá para siempre', 'Que la diferencia es solo un error visual'],
      correct: 0,
      topicIndex: 38,
      explanation: 'Un cambio estructural puede alterar las relaciones o propiedades de una serie. Deben revisarse eventos, metodología, cobertura y evidencia estadística; detectar un cambio no explica automáticamente su causa.',
    ),
    _PracticeScenario(
      title: 'Investiga el patrón de datos ausentes',
      prompt: 'En una base, faltan más registros precisamente en periodos de alta variabilidad. ¿Qué precaución corresponde?',
      options: ['Suponer que la ausencia es completamente aleatoria', 'Investigar si la ausencia depende del valor o del contexto no observado', 'Sustituir todos los datos por cero', 'Eliminar las fechas sin documentarlo'],
      correct: 1,
      topicIndex: 39,
      explanation: 'El mecanismo de ausencia puede estar relacionado con variables observadas o no observadas. Si los faltantes no son aleatorios, los resúmenes pueden quedar sesgados. La causa y el patrón deben investigarse.',
    ),
    _PracticeScenario(
      title: 'Distingue interpolación e imputación',
      prompt: 'Un analista rellena un punto faltante usando los valores vecinos y después presenta el resultado como si hubiera sido medido. ¿Qué corrección es necesaria?',
      options: ['Marcar el valor como estimado y documentar el método', 'Afirmar que el dato fue observado', 'Eliminar la serie original', 'Suponer que todos los métodos producen el mismo resultado'],
      correct: 0,
      topicIndex: 40,
      explanation: 'La interpolación estima valores entre observaciones conocidas; la imputación es un término más amplio para completar datos ausentes. Ninguno convierte una estimación en observación real. Deben conservarse indicadores y trazabilidad.',
    ),
    _PracticeScenario(
      title: 'Comprende el remuestreo bootstrap',
      prompt: 'Un estudio repite muchas muestras con reemplazo a partir de los datos observados para evaluar la variabilidad de una estadística. ¿Qué método está utilizando?',
      options: ['Bootstrap o remuestreo con reemplazo', 'Una medición directa de toda la población', 'Una garantía de que el modelo es correcto', 'Una eliminación de la incertidumbre'],
      correct: 0,
      topicIndex: 41,
      explanation: 'Bootstrap aproxima la variabilidad de una estadística mediante remuestras de los datos disponibles. Su utilidad depende de que la muestra y el esquema de remuestreo sean adecuados; no corrige automáticamente sesgos ni sustituye un diseño representativo.',
    ),
    _PracticeScenario(title: 'Compara variables estandarizadas', prompt: 'Una variable tiene media 10 y desviación 2. Una observación vale 14. ¿Cuál es su valor estandarizado?', options: ['2', '4', '7', '14'], correct: 0, topicIndex: 42, explanation: 'Se resta la media y se divide por la desviación: (14 − 10) / 2 = 2.'),
    _PracticeScenario(title: 'Detecta un sesgo de medición', prompt: 'Un sensor registra valores muy parecidos entre sí, pero todos están por encima de una referencia conocida. ¿Qué indica?', options: ['Posible error sistemático', 'Ausencia de error', 'Mayor representatividad', 'Error necesariamente aleatorio'], correct: 0, topicIndex: 43, explanation: 'La baja dispersión no elimina un desplazamiento sistemático respecto de la referencia.'),
    _PracticeScenario(title: 'Evita la fuga temporal', prompt: 'Se evalúa una serie temporal usando datos futuros para ajustar un modelo que luego se prueba en el pasado. ¿Qué problema existe?', options: ['Fuga de información temporal', 'Validación cronológica correcta', 'Ausencia de incertidumbre', 'Calibración perfecta'], correct: 0, topicIndex: 44, explanation: 'La evaluación debe respetar la disponibilidad temporal de la información.'),
    _PracticeScenario(title: 'Reconoce el sobreajuste', prompt: 'Un modelo tiene error muy bajo en los datos de ajuste y mucho mayor en datos nuevos comparables. ¿Qué posibilidad sugiere?', options: ['Sobreajuste', 'Generalización garantizada', 'Ausencia de variación', 'Medición exacta'], correct: 0, topicIndex: 45, explanation: 'La diferencia de errores puede indicar sobreajuste; deben revisarse también las diferencias entre muestras.'),
    _PracticeScenario(title: 'Interpreta el error cuadrático', prompt: 'Dos modelos se evalúan sobre los mismos datos. Uno presenta un error extremo aislado. ¿Qué métrica suele darle mayor peso relativo?', options: ['Raíz del error cuadrático medio', 'Error absoluto medio', 'Mediana de observaciones', 'Número de datos'], correct: 0, topicIndex: 46, explanation: 'Elevar los errores al cuadrado aumenta el peso relativo de los errores grandes.'),
    _PracticeScenario(title: 'Detecta sesgo de selección', prompt: 'Un informe analiza únicamente días de baja variabilidad y afirma describir todos los días del año. ¿Qué problema presenta?', options: ['Sesgo de selección', 'Potencia elevada', 'Causalidad demostrada', 'Error de redondeo'], correct: 0, topicIndex: 47, explanation: 'Excluir sistemáticamente días de alta variabilidad limita la representatividad.'),
    _PracticeScenario(title: 'Reconoce la paradoja de Simpson', prompt: 'Una asociación es positiva en cada uno de dos grupos, pero negativa al combinar los datos. ¿Qué fenómeno puede ocurrir?', options: ['Paradoja de Simpson', 'Ausencia de datos', 'Calibración perfecta', 'Independencia garantizada'], correct: 0, topicIndex: 48, explanation: 'La composición desigual de los grupos puede invertir la asociación agregada.'),
    _PracticeScenario(title: 'Interpreta correlación parcial', prompt: 'Se calcula la asociación lineal entre dos variables controlando una tercera. ¿Qué medida se obtiene?', options: ['Correlación parcial', 'Varianza total', 'Media ponderada', 'Percentil'], correct: 0, topicIndex: 49, explanation: 'La correlación parcial controla la relación lineal con las variables especificadas.'),
    _PracticeScenario(title: 'Evalúa la potencia', prompt: 'Una prueba con muestra pequeña no detecta una diferencia. ¿Qué conclusión es prudente?', options: ['La prueba podría tener poca potencia', 'Se demostró que no hay diferencia', 'La muestra es necesariamente perfecta', 'La diferencia es exactamente cero'], correct: 0, topicIndex: 50, explanation: 'Un resultado no significativo no demuestra ausencia de efecto.'),
    _PracticeScenario(title: 'Distingue magnitud y significación', prompt: 'Una diferencia muy pequeña resulta estadísticamente significativa en una muestra enorme. ¿Qué falta valorar?', options: ['El tamaño del efecto y su importancia práctica', 'Solo el valor p', 'Que toda diferencia sea importante', 'Que no exista incertidumbre'], correct: 0, topicIndex: 51, explanation: 'La significación estadística no determina la relevancia práctica.'),
    _PracticeScenario(title: 'Distingue predicción y media', prompt: 'Un informe estima la media de una serie y quiere describir la incertidumbre de una observación individual futura. ¿Qué intervalo corresponde?', options: ['Intervalo de predicción', 'Intervalo solo para la media', 'Rango observado necesariamente', 'Valor exacto garantizado'], correct: 0, topicIndex: 52, explanation: 'El intervalo de predicción incorpora la variabilidad de una observación individual.'),
    _PracticeScenario(title: 'Detecta varianza cambiante', prompt: 'Los residuos son estrechos en valores ajustados bajos y muy dispersos en valores altos. ¿Qué fenómeno sugiere?', options: ['Heterocedasticidad', 'Varianza constante demostrada', 'Independencia garantizada', 'Ausencia de error'], correct: 0, topicIndex: 53, explanation: 'La dispersión cambiante es una señal de heterocedasticidad.'),
    _PracticeScenario(title: 'Examina predictores relacionados', prompt: 'Dos variables explicativas casi siempre cambian juntas y sus coeficientes estimados son inestables. ¿Qué problema conviene investigar?', options: ['Colinealidad', 'Ausencia de observaciones', 'Error de redondeo exclusivamente', 'Cobertura simultánea'], correct: 0, topicIndex: 54, explanation: 'La relación fuerte entre predictores dificulta separar sus contribuciones.'),
    _PracticeScenario(title: 'Evalúa cobertura conjunta', prompt: 'Un estudio presenta veinte intervalos y afirma que todos cubren conjuntamente sus parámetros con el nivel nominal de cada intervalo. ¿Qué falta revisar?', options: ['El método de cobertura simultánea', 'Solo el color del gráfico', 'Que todos tengan igual longitud', 'Que la muestra sea una población'], correct: 0, topicIndex: 55, explanation: 'La cobertura individual no implica automáticamente la misma cobertura conjunta.'),
    _PracticeScenario(title: 'Comprueba la sensibilidad', prompt: 'Una conclusión cambia de signo al aplicar dos supuestos razonables. ¿Qué corresponde informar?', options: ['Que la conclusión es sensible a los supuestos', 'Que ambos resultados son idénticos', 'Que el primer resultado es seguro', 'Que no existe incertidumbre'], correct: 0, topicIndex: 56, explanation: 'La sensibilidad revela dependencia de las decisiones metodológicas.'),
    _PracticeScenario(title: 'Interpreta autocorrelación parcial', prompt: 'Una serie tiene relación con el rezago dos aun después de controlar el rezago uno. ¿Qué describe esta relación?', options: ['Autocorrelación parcial', 'Causalidad demostrada', 'Ausencia de dependencia', 'Error de medición necesariamente'], correct: 0, topicIndex: 57, explanation: 'La autocorrelación parcial controla linealmente los rezagos intermedios.'),
    _PracticeScenario(title: 'Revisa una permutación', prompt: 'Un análisis mezcla al azar observaciones de una serie con fuerte dependencia temporal. ¿Qué supuesto debe revisar?', options: ['Intercambiabilidad de las observaciones', 'Que todas las fechas sean iguales', 'Que la media sea cero', 'Que no existan unidades'], correct: 0, topicIndex: 58, explanation: 'La dependencia temporal puede invalidar la permutación libre.'),
    _PracticeScenario(title: 'Compara densidades', prompt: 'Dos curvas de densidad usan los mismos datos, pero distintos anchos de banda. ¿Por qué pueden diferir?', options: ['Por el grado de suavizado', 'Porque los datos necesariamente cambiaron', 'Por una causalidad demostrada', 'Porque toda densidad es discreta'], correct: 0, topicIndex: 59, explanation: 'El ancho de banda influye en los detalles de la estimación.'),
    _PracticeScenario(title: 'Detecta supervivencia', prompt: 'Un informe histórico incluye solo empresas que todavía existen y omite las cerradas. ¿Qué sesgo puede aparecer?', options: ['Sesgo de supervivencia', 'Ausencia de sesgo', 'Error de redondeo', 'Cobertura completa'], correct: 0, topicIndex: 60, explanation: 'Excluir entidades desaparecidas puede distorsionar la muestra histórica.'),
    _PracticeScenario(title: 'Reconoce censura', prompt: 'Un registro indica que una duración supera 30 días, pero no informa su valor final. ¿Cómo debe tratarse?', options: ['Como observación censurada', 'Como duración exacta de 30 días', 'Como cero', 'Como dato necesariamente falso'], correct: 0, topicIndex: 61, explanation: 'Se conoce un límite, no la duración exacta.'),
    _PracticeScenario(title: 'Analiza una agregación engañosa', prompt: 'Dos regiones tienen resultados individuales similares, pero al combinarlas la tasa total parece distinta porque sus tamaños son muy diferentes. ¿Qué debes revisar?', options: ['Los pesos y la composición de cada grupo', 'Solo el color del gráfico', 'Eliminar la región más pequeña', 'Asumir que una región causó el cambio'], correct: 0, topicIndex: 62, explanation: 'La agregación puede ocultar diferencias de composición. Hay que conservar denominadores y tamaños de grupo.'),
    _PracticeScenario(title: 'Comprueba el denominador', prompt: 'Un informe muestra 40 incidentes en un grupo de 200 personas y 60 en otro de 600. ¿Qué comparación es más informativa?', options: ['Comparar tasas: 20 % y 10 %', 'Comparar solo 40 con 60', 'Sumar ambos conteos sin contexto', 'Suponer que el grupo mayor tiene más riesgo individual'], correct: 0, topicIndex: 63, explanation: 'Los conteos dependen del tamaño de cada grupo. Las tasas permiten una comparación relativa si las definiciones y periodos son equivalentes.'),
    _PracticeScenario(title: 'Evalúa un estimador robusto', prompt: 'Una serie contiene un valor extremo por un error de captura. ¿Qué análisis ayuda a comprobar cuánto afecta a la descripción?', options: ['Comparar media, mediana y medidas robustas', 'Borrar el dato sin documentarlo', 'Cambiar la escala hasta ocultarlo', 'Concluir que toda la serie es inválida'], correct: 0, topicIndex: 64, explanation: 'Comparar estimadores permite medir sensibilidad; cualquier exclusión debe justificarse y quedar documentada.'),
    _PracticeScenario(title: 'Compara versiones de un conjunto de datos', prompt: 'Un proveedor revisa cifras históricas después de recibir registros tardíos. ¿Qué práctica conserva la trazabilidad?', options: ['Guardar fecha de publicación y versión usada', 'Sobrescribir todo sin registro', 'Mezclar versiones en una misma tabla', 'Tratar la primera cifra como definitiva'], correct: 0, topicIndex: 65, explanation: 'La fecha de extracción y la versión permiten reproducir qué información estaba disponible en cada análisis.'),
    _PracticeScenario(title: 'Delimita una ventana de evento', prompt: 'Un análisis atribuye un cambio a una noticia, pero la ventana temporal incluye otros anuncios y datos económicos. ¿Cuál es la conclusión correcta?', options: ['La atribución causal no está aislada', 'La noticia es la causa demostrada', 'Los otros eventos no importan', 'La coincidencia confirma causalidad'], correct: 0, topicIndex: 66, explanation: 'Eventos simultáneos y factores externos impiden atribuir el cambio a una sola noticia sin un diseño adecuado.'),
    _PracticeScenario(title: 'Detecta información futura filtrada', prompt: 'Un conjunto de entrenamiento incluye una columna que solo se conoce después del periodo que se intenta evaluar. ¿Qué problema aparece?', options: ['Fuga de información y evaluación artificialmente optimista', 'Mayor representatividad automática', 'Una muestra aleatoria perfecta', 'Una garantía de generalización'], correct: 0, topicIndex: 67, explanation: 'La información posterior no estaba disponible en el momento evaluado. Incluirla contamina el análisis y exagera su validez.'),
    _PracticeScenario(title: 'Reconoce el sesgo de anticipación', prompt: 'Una evaluación histórica utiliza el dato final del mes para explicar una situación ocurrida a mitad de ese mismo mes. ¿Qué debe revisarse?', options: ['Si ese dato ya estaba publicado y disponible en la fecha evaluada', 'Solo el color de la gráfica', 'Aumentar el número de decimales', 'Suponer que todos conocían el dato'], correct: 0, topicIndex: 68, explanation: 'Hay que reconstruir qué información existía en cada instante. Usar datos publicados después introduce sesgo de anticipación.'),
    _PracticeScenario(title: 'Compara frecuencias de agregación', prompt: 'Una serie diaria se convierte en datos semanales, pero el informe no explica si usa promedio, suma o último registro. ¿Qué falta?', options: ['Documentar la regla de agregación y el calendario', 'Cambiar el título del gráfico', 'Eliminar los días con variación', 'Asumir que todas las reglas producen lo mismo'], correct: 0, topicIndex: 69, explanation: 'La frecuencia y la regla de agregación cambian el significado de los datos. Deben declararse y mantenerse consistentes.'),
    _PracticeScenario(title: 'Distingue valores nominales y reales', prompt: 'Un informe compara importes de dos años distintos sin considerar que los precios generales cambiaron. ¿Qué limitación tiene?', options: ['La comparación nominal no refleja por sí sola el poder adquisitivo', 'Los importes son automáticamente equivalentes', 'La inflación no afecta comparaciones temporales', 'El año más reciente siempre tiene mayor valor real'], correct: 0, topicIndex: 70, explanation: 'Para comparar poder adquisitivo se necesita una medida de precios y una metodología explícita; el ajuste también tiene límites.'),
    _PracticeScenario(title: 'Verifica unidades y conversiones', prompt: 'Una tabla mezcla porcentajes, fracciones y puntos porcentuales como si fueran la misma unidad. ¿Cuál es la corrección metodológica?', options: ['Normalizar las unidades y explicar cada conversión', 'Sumar todos los valores directamente', 'Ocultar las etiquetas', 'Elegir la unidad que produzca el mayor número'], correct: 0, topicIndex: 71, explanation: 'Las unidades determinan qué operaciones y comparaciones son válidas. Cada conversión debe ser explícita y reproducible.'),
    _PracticeScenario(title: 'Detecta medición diferencial', prompt: 'Dos grupos responden una encuesta, pero las preguntas se explican de forma distinta a cada grupo. ¿Qué riesgo introduce esa diferencia?', options: ['Error de medición diferencial', 'Muestra perfectamente comparable', 'Causalidad confirmada', 'Ausencia de sesgo'], correct: 0, topicIndex: 72, explanation: 'El procedimiento de medición cambia entre grupos y puede producir diferencias que no reflejan el fenómeno estudiado.'),
    _PracticeScenario(title: 'Revisa el redondeo acumulado', prompt: 'Un informe redondea cada dato antes de sumarlos y obtiene un total distinto al calculado con los valores originales. ¿Qué práctica es más adecuada?', options: ['Calcular con la precisión disponible y redondear al presentar', 'Redondear cada dato a un entero siempre', 'Ocultar la diferencia', 'Cambiar los datos originales'], correct: 0, topicIndex: 73, explanation: 'El redondeo intermedio puede acumular diferencias. Conserva los valores originales y documenta la regla de presentación.'),
    _PracticeScenario(title: 'Propaga la incertidumbre', prompt: 'Un indicador se calcula combinando dos mediciones que tienen márgenes de incertidumbre. ¿Qué debe hacer el informe?', options: ['Explicar cómo la incertidumbre de las entradas afecta al resultado', 'Ignorar los márgenes', 'Sumarlos siempre sin considerar la fórmula', 'Presentar el resultado como exacto'], correct: 0, topicIndex: 74, explanation: 'La incertidumbre resultante depende de la fórmula, las unidades y la relación entre las mediciones.'),
    _PracticeScenario(title: 'Evita la falacia ecológica', prompt: 'Un estudio encuentra que las regiones con mayor ingreso promedio también tienen más años de escolaridad. ¿Qué conclusión no está justificada?', options: ['Que cada persona con mayor ingreso estudió más años', 'Que existe una asociación entre los promedios regionales', 'Que hacen falta datos individuales para otra conclusión', 'Que la relación observada es grupal'], correct: 0, topicIndex: 75, explanation: 'Una relación entre promedios de grupos no demuestra que la misma relación exista entre individuos.'),
    _PracticeScenario(title: 'Evalúa el riesgo de reidentificación', prompt: 'Una tabla elimina nombres, pero conserva localidad pequeña, edad exacta y una característica poco común. ¿Qué debe revisar el equipo?', options: ['El riesgo de vincular registros con otras fuentes e identificar personas', 'Solo que la columna de nombres esté vacía', 'Aumentar los decimales', 'Publicar todos los registros sin evaluación'], correct: 0, topicIndex: 76, explanation: 'Quitar nombres no garantiza anonimato. La combinación de atributos puede permitir la reidentificación.'),
    _PracticeScenario(title: 'Calcula un rendimiento simple', prompt: 'Una serie ficticia pasa de 100 unidades a 108 unidades durante el periodo observado. ¿Qué describe el cálculo simple respecto de la base inicial?', options: ['Un aumento del 8 %', 'Un aumento del 108 %', 'Una variación del 0,8 %', 'No puede calcularse sin conocer el color del gráfico'], correct: 0, topicIndex: 77, explanation: 'El cambio de 8 unidades equivale al 8 % de la base inicial de 100. La interpretación sigue limitada al periodo y definición usados.'),
    _PracticeScenario(title: 'Distingue composición de suma', prompt: 'Dos periodos ficticios registran +10 % y luego −10 %. ¿Qué afirmación es correcta?', options: ['El resultado compuesto no es cero porque los porcentajes se aplican a bases distintas', 'La suma cero demuestra que se recuperó exactamente el valor inicial', 'El orden y la base no importan', 'Los porcentajes deben sumarse siempre'], correct: 0, topicIndex: 78, explanation: 'El segundo porcentaje se aplica al valor resultante del primer periodo. La composición no equivale a sumar tasas.'),
    _PracticeScenario(title: 'Identifica un drawdown', prompt: 'Una serie ficticia alcanza un máximo de 120 unidades y después registra un mínimo de 90 antes de recuperarse. ¿Qué representa ese tramo?', options: ['Una caída desde un máximo previo hasta un mínimo posterior', 'Una garantía sobre el siguiente periodo', 'Una medida de inflación', 'Una comparación entre dos proveedores'], correct: 0, topicIndex: 79, explanation: 'El drawdown describe la caída observada desde el máximo previo. Debe informarse la ventana y el criterio de recuperación.'),
    _PracticeScenario(title: 'Detecta un eje truncado', prompt: 'Dos gráficos muestran la misma diferencia entre valores, pero uno inicia el eje vertical cerca de los datos y el otro desde cero. ¿Qué debes revisar?', options: ['El origen y la escala del eje antes de juzgar la magnitud visual', 'Solo el color de las barras', 'Asumir que los datos cambiaron', 'Elegir el gráfico que parezca más dramático'], correct: 0, topicIndex: 80, explanation: 'El origen del eje puede amplificar visualmente una diferencia. La escala debe leerse junto con los valores y etiquetas.'),
    _PracticeScenario(title: 'Compara intervalos de histograma', prompt: 'El mismo conjunto de datos produce dos histogramas con formas aparentes distintas al cambiar el ancho de los intervalos. ¿Qué conclusión es prudente?', options: ['La apariencia depende parcialmente de la agrupación y conviene contrastar varias configuraciones', 'Los datos necesariamente se modificaron', 'Una sola configuración demuestra la distribución verdadera', 'Los intervalos no afectan la lectura'], correct: 0, topicIndex: 81, explanation: 'El ancho y los límites de los intervalos afectan la forma visible. Se deben contrastar configuraciones y revisar los datos originales.'),
    _PracticeScenario(title: 'Elige una referencia pertinente', prompt: 'Un informe ficticio compara una serie de datos de tecnología con un índice general de sectores muy distintos. ¿Qué revisión es más importante antes de interpretar la diferencia?', options: ['Comprobar si la composición, el objetivo y el periodo de la referencia son pertinentes', 'Elegir la referencia que produzca la diferencia más pequeña', 'Suponer que cualquier índice sirve como comparación', 'Ignorar la metodología de ambos conjuntos'], correct: 0, topicIndex: 82, explanation: 'Una referencia debe corresponder a la pregunta analizada. La semejanza de nombre o disponibilidad no garantiza comparabilidad; hay que documentar composición, periodo y metodología.'),
    _PracticeScenario(title: 'Detecta un cambio de composición', prompt: 'Una encuesta ficticia muestra que el promedio general aumentó. Sin embargo, cada grupo mantuvo su promedio y solo cambió el peso de los grupos en la muestra. ¿Qué debes investigar?', options: ['El cambio en la composición y ponderación de la población observada', 'Concluir que todos los grupos mejoraron', 'Afirmar que la medición individual necesariamente cambió', 'Eliminar los grupos con menor tamaño'], correct: 0, topicIndex: 83, explanation: 'El promedio agregado puede cambiar por variaciones en la composición, incluso si los resultados internos de cada grupo permanecen estables. Deben mostrarse ambos niveles.'),
    _PracticeScenario(title: 'Distingue estrés de pronóstico', prompt: 'Un informe plantea una caída hipotética del 30 % para evaluar la resistencia de un sistema. ¿Cómo debe describirse ese resultado?', options: ['Como resultado condicional de un escenario de estrés, no como predicción', 'Como certeza de que la caída ocurrirá', 'Como probabilidad exacta sin modelo ni datos', 'Como garantía de que el sistema resistirá'], correct: 0, topicIndex: 84, explanation: 'La prueba responde qué pasaría si se cumplen los supuestos definidos. No afirma que el escenario vaya a ocurrir ni asigna por sí sola una probabilidad.'),
    _PracticeScenario(title: 'Revisa una ejecución reproducible', prompt: 'Dos personas ejecutan el mismo análisis aleatorio y obtienen resultados diferentes. ¿Qué información ayuda primero a reproducir la ejecución original?', options: ['Datos, versión del procedimiento, parámetros y semilla aleatoria', 'Solo el título del informe', 'Únicamente el resultado final', 'El color usado en el gráfico'], correct: 0, topicIndex: 85, explanation: 'La reproducibilidad requiere conservar los elementos que determinan la ejecución. Repetir un resultado no demuestra que el método sea correcto, pero permite auditarlo.'),
    _PracticeScenario(title: 'Reconstruye el recorrido de los datos', prompt: 'Una tabla final presenta cifras distintas a la fuente original. ¿Qué registro permite investigar cómo se produjo la diferencia?', options: ['El historial de filtros, conversiones, uniones y cálculos aplicados', 'Una captura del resultado sin contexto', 'El nombre del archivo final únicamente', 'Una opinión sobre cuál cifra parece correcta'], correct: 0, topicIndex: 86, explanation: 'El linaje permite reconstruir las transformaciones entre fuente y resultado. Sin ese historial no se puede atribuir con rigor dónde surgió la diferencia.'),
    _PracticeScenario(title: 'Interpreta una matriz de confusión', prompt: 'En una evaluación ficticia, una tabla cruza las etiquetas reales con las predicciones de un clasificador. ¿Qué permite leer primero?', options: ['La cantidad de aciertos y errores por categoría', 'La causa de cada caso individual', 'El rendimiento futuro garantizado', 'La calidad de los datos sin revisarlos'], correct: 0, topicIndex: 87, explanation: 'La matriz de confusión resume aciertos y errores por clase. Para interpretarla, confirma qué eje contiene la referencia y revisa si las etiquetas son fiables.'),
    _PracticeScenario(title: 'Distingue precisión y exhaustividad', prompt: 'Un sistema detecta 8 de 10 casos positivos reales, pero solo 8 de 20 predicciones positivas son correctas. ¿Qué lectura es adecuada?', options: ['Precisión positiva 80 % y exhaustividad 40 %', 'Precisión positiva 40 % y exhaustividad 80 %', 'Ambas métricas son 100 %', 'No se pueden distinguir ambas métricas'], correct: 1, topicIndex: 88, explanation: 'La precisión positiva es 8/20 = 40 %. La exhaustividad es 8/10 = 80 %. Los denominadores responden a preguntas diferentes.'),
    _PracticeScenario(title: 'Clasifica los dos tipos de error', prompt: 'En un conjunto ficticio, el sistema marca como positivo un caso que la referencia clasifica como negativo. ¿Cómo se llama ese resultado?', options: ['Verdadero positivo', 'Falso positivo', 'Falso negativo', 'Verdadero negativo'], correct: 1, topicIndex: 89, explanation: 'Es un falso positivo: la predicción es positiva, pero la referencia es negativa. Un falso negativo ocurre cuando no se detecta un positivo real.'),
    _PracticeScenario(title: 'Evalúa la calibración', prompt: 'Un modelo asigna probabilidad media de 0,7 a un grupo de casos y aproximadamente el 70 % de ellos cumple la condición según la referencia. ¿Qué sugiere?', options: ['Calibración razonable en ese grupo', 'Ausencia total de error', 'Causalidad demostrada', 'Que todos los casos individuales tienen certeza del 70 %'], correct: 0, topicIndex: 90, explanation: 'La frecuencia observada se aproxima a la probabilidad media del grupo, lo que es compatible con calibración en ese intervalo. Hace falta revisar más grupos, tamaños de muestra e incertidumbre.'),
    _PracticeScenario(title: 'Detecta un cambio en las etiquetas', prompt: 'Dos evaluaciones usan la misma herramienta, pero una cambia la definición de la etiqueta positiva. ¿Qué debe hacerse antes de comparar sus métricas?', options: ['Compararlas directamente', 'Revisar y armonizar las definiciones y el etiquetado', 'Suponer que la diferencia es mejora del modelo', 'Eliminar la evaluación anterior'], correct: 1, topicIndex: 91, explanation: 'Las métricas dependen de la definición de las clases y de las etiquetas de referencia. Sin criterios comparables, una diferencia no puede atribuirse al comportamiento del modelo.'),
    _PracticeScenario(title: 'Compara la prevalencia de dos conjuntos', prompt: 'En dos conjuntos ficticios, la proporción de casos positivos pasa del 10 % al 30 %. ¿Qué debe revisarse al comparar métricas?', options: ['El cambio de prevalencia y la composición de cada conjunto', 'Solo el color del gráfico', 'Suponer que el modelo cambió', 'Eliminar la clase menos frecuente'], correct: 0, topicIndex: 92, explanation: 'La frecuencia de las clases afecta algunas métricas agregadas. Antes de atribuir la diferencia al sistema, compara la prevalencia y la población de referencia.'),
    _PracticeScenario(title: 'Identifica un cambio en las variables', prompt: 'Un conjunto nuevo contiene valores de entrada con una distribución distinta a la del conjunto de evaluación original. ¿Cuál es la primera revisión?', options: ['Comparar distribuciones, unidades y método de recopilación', 'Afirmar que el modelo es mejor', 'Ignorar el cambio', 'Cambiar las etiquetas para igualar los resultados'], correct: 0, topicIndex: 93, explanation: 'Un desplazamiento en las variables puede hacer que la evaluación anterior represente peor la nueva población. Revisa también posibles cambios de captura y procesamiento.'),
    _PracticeScenario(title: 'Distingue promedios macro y micro', prompt: 'Un informe quiere dar el mismo peso a cada clase, aunque tengan tamaños diferentes. ¿Qué promedio corresponde?', options: ['Promedio macro', 'Promedio micro', 'Suma de porcentajes sin ponderar por clase', 'Exactitud global necesariamente'], correct: 0, topicIndex: 94, explanation: 'El promedio macro calcula la métrica por clase y luego promedia dando el mismo peso a cada clase. El micro agrega conteos antes del cálculo.'),
    _PracticeScenario(title: 'Reconoce el efecto del umbral', prompt: 'Un clasificador asigna probabilidades y luego las convierte en etiquetas usando un umbral. ¿Qué puede ocurrir si cambia ese umbral?', options: ['Puede cambiar el balance entre falsos positivos y falsos negativos', 'Las etiquetas de referencia cambian automáticamente', 'La calibración queda garantizada', 'El tamaño de la muestra aumenta'], correct: 0, topicIndex: 95, explanation: 'El umbral cambia qué casos se etiquetan como positivos y puede modificar los tipos de error. La evaluación debe declarar el umbral y el contexto.'),
    _PracticeScenario(title: 'Evalúa una línea base', prompt: 'Un modelo complejo obtiene 82 % de exactitud y una regla trivial 80 % en un conjunto muy desbalanceado. ¿Qué falta revisar?', options: ['Métricas por clase y desempeño frente a una línea base pertinente', 'Solo el porcentaje de exactitud', 'El nombre del modelo', 'La apariencia de la interfaz'], correct: 0, topicIndex: 96, explanation: 'La exactitud puede ocultar un mal desempeño en la clase minoritaria. Compara métricas por clase y una línea base sencilla antes de extraer conclusiones.'),
    _PracticeScenario(title: 'Separa grupos en la validación', prompt: 'Un conjunto contiene varias filas del mismo dispositivo. ¿Cómo evitar que información del mismo dispositivo aparezca en entrenamiento y evaluación?', options: ['Mantener todas sus filas en una sola partición', 'Repartir sus filas al azar', 'Duplicar las filas', 'Eliminar las etiquetas'], correct: 0, topicIndex: 97, explanation: 'La partición agrupada mantiene juntas las observaciones relacionadas y reduce la fuga de información entre conjuntos.'),
    _PracticeScenario(title: 'Distingue los ciclos de validación', prompt: 'Un equipo usa un ciclo para elegir configuraciones y otro para estimar el desempeño del procedimiento completo. ¿Qué método describe?', options: ['Validación cruzada anidada', 'Evaluación sobre entrenamiento', 'Imputación simple', 'Muestreo sin reemplazo'], correct: 0, topicIndex: 98, explanation: 'El ciclo interno selecciona configuraciones y el externo estima el desempeño sin reutilizar la misma evaluación para ambas tareas.'),
    _PracticeScenario(title: 'Interpreta el acuerdo entre evaluadores', prompt: 'Dos evaluadores coinciden en muchas etiquetas, pero algunas coincidencias podrían ocurrir por azar. ¿Qué medida ajusta el acuerdo observado?', options: ['Kappa', 'Media aritmética', 'Drawdown', 'Desviación estándar'], correct: 0, topicIndex: 99, explanation: 'Kappa compara el acuerdo observado con un acuerdo esperado bajo un modelo de azar. Su interpretación depende de la distribución y del diseño.'),
    _PracticeScenario(title: 'Detecta ruido en las etiquetas', prompt: 'En una muestra ficticia, varios casos tienen etiquetas contradictorias según el criterio documentado. ¿Qué debe hacerse primero?', options: ['Revisar criterios y registrar desacuerdos', 'Cambiar todas las etiquetas', 'Ocultar los casos', 'Elegir la etiqueta que mejore la métrica'], correct: 0, topicIndex: 100, explanation: 'Los desacuerdos deben investigarse con criterios consistentes y trazables, no resolverse para favorecer un resultado.'),
    _PracticeScenario(title: 'Compara resultados por subgrupos', prompt: 'Una métrica global parece estable, pero los resultados varían entre dos grupos ficticios con tamaños muy distintos. ¿Qué revisión es necesaria?', options: ['Comparar métricas, tamaños e incertidumbre por grupo', 'Ignorar los tamaños', 'Concluir causalidad', 'Combinar los grupos sin documentarlo'], correct: 0, topicIndex: 101, explanation: 'El desglose revela variaciones que el promedio global puede ocultar. Los tamaños y la incertidumbre ayudan a evitar conclusiones exageradas.')

  ];

  static const topics = <_MarketTopic>[
    _MarketTopic('Velas japonesas', 'Una vela resume cuatro datos de un intervalo: apertura, máximo, mínimo y cierre. El cuerpo muestra la diferencia entre apertura y cierre; las mechas muestran extremos observados. Una vela aislada no explica todo el contexto.', 'Lee primero la escala, el intervalo y los cuatro valores. No confundas una vela grande con una garantía de continuidad.'),
    _MarketTopic('Tendencia y contexto', 'Una tendencia describe una secuencia histórica de máximos y mínimos. En este escenario didáctico se observa un tramo ascendente, pero la serie puede cambiar y el pasado no determina el siguiente movimiento.', 'Compara varios segmentos y comprueba si la descripción sigue siendo válida al ampliar el periodo. No conviertas una tendencia pasada en una predicción.'),
    _MarketTopic('Soporte: zona de observación', 'Un soporte es una zona histórica donde el precio dejó de caer o rebotó en ocasiones anteriores. No es una barrera física: puede atravesarse y su lectura depende del periodo, la calidad de los datos y el contexto.', 'La zona sombreada marca observaciones anteriores, no una instrucción de compra. Pregunta qué evidencia existe y qué podría invalidar esa interpretación.'),
    _MarketTopic('Resistencia: zona de observación', 'Una resistencia es una zona histórica donde el avance encontró dificultades. No impide que el precio la supere. Los niveles dependen de cómo se seleccionan los datos y pueden variar entre analistas.', 'La zona sombreada sirve para estudiar reacciones pasadas. No significa que el precio necesariamente vaya a retroceder.'),
    _MarketTopic('Rupturas y falsas rupturas', 'Una ruptura ocurre cuando el precio se desplaza más allá de un rango observado. Un movimiento breve fuera del rango puede revertirse; también puede faltar información para clasificarlo. No hay confirmación infalible.', 'Compara el cierre, las observaciones posteriores, el volumen disponible y la fuente. Una sola marca fuera de una zona no demuestra un cambio estable.'),
    _MarketTopic('Consolidación o movimiento lateral', 'En una consolidación, las observaciones permanecen dentro de un rango relativamente acotado durante el periodo elegido. La amplitud depende de la escala y del intervalo utilizado.', 'Reduce o amplía la ventana para comprobar si el rango sigue siendo visible. No confundas poco movimiento con ausencia de riesgo.'),
    _MarketTopic('Volatilidad', 'La volatilidad describe cuánto varían los valores durante un periodo. Velas más amplias y cambios rápidos pueden reflejar mayor variabilidad, pero una muestra corta no resume todo el riesgo.', 'Compara amplitudes en periodos equivalentes y revisa si existen datos faltantes. No interpretes una subida o bajada rápida como una señal.'),
    _MarketTopic('Temporalidades y noticias', 'Cada temporalidad agrupa observaciones de manera distinta. Una noticia también puede coincidir con cambios bruscos, pero la coincidencia temporal no demuestra por sí sola causalidad.', 'Compara intervalos sin mezclar unidades y verifica fecha, hora, zona horaria y fuente de la noticia antes de formular una explicación.'),
    _MarketTopic('Cuerpo y mechas de las velas', 'El cuerpo representa la distancia entre apertura y cierre; las mechas reflejan extremos observados durante el intervalo. Una mecha larga no revela por sí sola quién provocó el movimiento ni qué ocurrirá después.', 'Compara el tamaño del cuerpo con las mechas y consulta los valores OHLC. No deduzcas volumen, intención o dirección futura a partir de la forma aislada.'),
    _MarketTopic('Marcos temporales', 'Un gráfico agrupa datos en intervalos determinados. Una estructura visible en una escala puede no aparecer igual en otra porque cada una resume distinta cantidad de observaciones.', 'Anota siempre el intervalo que estás describiendo. Compara periodos equivalentes y evita mezclar una vela diaria con una vela de minutos como si representaran lo mismo.'),
    _MarketTopic('Volumen y procedencia', 'El volumen intenta cuantificar actividad, pero su significado depende del mercado, proveedor, unidad y cobertura. En algunos mercados fragmentados, una fuente no representa toda la actividad.', 'Antes de comparar columnas, identifica qué mide el proveedor, qué periodo cubre y si la unidad se mantiene. Una cifra alta no prueba por sí sola una causa ni una dirección.'),
    _MarketTopic('Diferencial y costes', 'El diferencial es la distancia entre cotizaciones de compra y venta. Pueden añadirse comisiones y otros cargos; su existencia y cálculo dependen del instrumento y del proveedor.', 'Distingue precio de referencia, cotizaciones publicadas y costes declarados. Un ejemplo didáctico no representa tarifas universales ni una condición vigente.'),
    _MarketTopic('Comparación normalizada', 'Los valores absolutos pueden ser engañosos cuando dos series parten de bases, unidades o escalas diferentes. Un índice base 100 facilita describir cambios relativos si el método es consistente.', 'Comprueba el punto inicial, el periodo, la unidad y la fórmula. No compares cifras finales sin considerar sus bases.'),
    _MarketTopic('Correlación y variables externas', 'Dos series pueden variar al mismo tiempo sin que una cause la otra. Una tercera variable, una coincidencia o una selección de datos puede explicar parte de la asociación.', 'Describe primero lo observado y luego identifica qué evidencia haría falta para investigar una posible relación causal.'),
    _MarketTopic('Muestreo y sesgo de selección', 'Una muestra voluntaria o tomada de un solo grupo puede no representar a la población completa. Más respuestas no garantizan representatividad si el método de selección está sesgado.', 'Pregunta quién pudo participar, quién quedó fuera, cómo se reclutó la muestra y si el método se documentó.'),
    _MarketTopic('Cobertura y profundidad de datos', 'Una cifra agregada depende de qué fuentes incluye, cómo elimina duplicados y qué unidades suma. Una fuente aislada puede describir solo una parte de la actividad observada.', 'Compara cobertura, periodo, unidad y metodología antes de interpretar diferencias entre informes.'),
    _MarketTopic('Discrepancias entre proveedores', 'Dos proveedores pueden mostrar cifras distintas por diferencias de horario, redondeo, cobertura, filtros o metodología. Una discrepancia no demuestra por sí sola manipulación.', 'Conserva ambas cifras, identifica sus metadatos y evita promediarlas hasta confirmar que miden lo mismo.'),

    _MarketTopic('Marcas de tiempo y zonas horarias', 'Una observación necesita una fecha, hora y referencia de zona horaria para ubicarse correctamente. Dos registros con la misma hora escrita pueden representar instantes distintos si usan zonas horarias diferentes o no documentan el horario de verano.', 'Verifica si la marca temporal está en UTC o en hora local, cómo se manejan los cambios de horario y si los registros están ordenados. No unas series por la hora escrita sin normalizar su referencia.'),
    _MarketTopic('Series ajustadas y eventos corporativos', 'Algunas series históricas se ajustan para reflejar eventos como divisiones de acciones o distribuciones. El valor ajustado puede diferir del precio histórico observado; ambos responden a definiciones distintas.', 'Comprueba si la serie es ajustada o no ajustada, qué eventos incorpora y qué metodología declara el proveedor. No mezcles ambas versiones en una misma comparación sin explicarlo.'),
    _MarketTopic('Escalas lineales y logarítmicas', 'Una escala lineal asigna la misma distancia visual a cambios absolutos iguales. Una escala logarítmica representa proporciones iguales con distancias parecidas, por lo que puede cambiar la impresión visual de una tendencia.', 'Lee las etiquetas y unidades de ambos ejes antes de comparar pendientes. La apariencia de una línea depende de la escala; describe siempre qué transformación utiliza el gráfico.'),
    _MarketTopic('Sesiones, cierres y discontinuidades', 'En series asociadas a horarios de actividad, pueden existir pausas por cierres programados, fines de semana o calendarios específicos. Un salto entre sesiones no equivale necesariamente a un dato perdido.', 'Consulta el calendario y el horario de la fuente. Distingue una pausa esperada de una interrupción técnica y evita conectar segmentos como si hubiera observaciones continuas.'),
    _MarketTopic('Indicadores derivados y sensibilidad', 'Un indicador técnico transforma datos anteriores mediante una fórmula y parámetros elegidos. Distintos periodos, fuentes o métodos pueden producir resultados diferentes; el indicador no añade certeza ni demuestra por sí mismo una explicación.', 'Identifica la fórmula, ventana, parámetros y datos de entrada. Compara cómo cambia el resultado al modificar un parámetro y recuerda que sigue siendo una transformación de datos históricos.'),

    _MarketTopic('Distribuciones y forma de los datos', 'Una distribución describe cómo se reparten las observaciones: dónde se concentran, cuánto se dispersan y si existe asimetría o más de un grupo. Dos conjuntos pueden compartir promedio y, aun así, tener formas muy distintas.', 'Observa la distribución completa, compara centro y dispersión y busca asimetrías o agrupaciones. No resumas toda la muestra con una sola cifra.'),
    _MarketTopic('Valores atípicos y robustez', 'Un valor atípico se aleja notablemente del patrón general. Puede surgir por error de registro, un evento poco frecuente o una característica real de la población. Detectarlo no justifica eliminarlo automáticamente.', 'Comprueba el dato original, la unidad, el contexto y el método de detección. Presenta cómo cambia el resumen con y sin ese valor, sin ocultar ninguna versión.'),
    _MarketTopic('Suavizado y medias móviles descriptivas', 'Una media móvil resume una ventana de observaciones y reduce parte de las fluctuaciones visibles. El resultado depende de la longitud de la ventana y puede ocultar cambios breves o reaccionar con retraso.', 'Identifica la ventana y la regla de cálculo. Compara la serie original con la suavizada y explica qué detalle se pierde; úsala como resumen descriptivo, no como señal.'),
    _MarketTopic('Variabilidad muestral e incertidumbre', 'Una estadística calculada con una muestra puede cambiar si se seleccionan otras observaciones. El tamaño, la dispersión y el método de muestreo influyen en la incertidumbre de una estimación.', 'Distingue el valor estimado de su incertidumbre. Revisa cómo se obtuvo la muestra y evita presentar una cifra puntual como si fuera exacta para toda la población.'),
    _MarketTopic('Pruebas de hipótesis y valor p', 'Una prueba de hipótesis evalúa qué tan compatibles son los datos con un modelo nulo bajo supuestos definidos. El valor p no es la probabilidad de que la hipótesis sea verdadera ni mide por sí solo la importancia práctica.', 'Lee la hipótesis, los supuestos, el diseño y el tamaño del efecto. No confundas significación estadística con causalidad, relevancia práctica o certeza.'),

    _MarketTopic('Percentiles y rango intercuartílico', 'Los percentiles sitúan una observación dentro de una distribución ordenada. Los cuartiles dividen los datos en cuatro partes y el rango intercuartílico resume la amplitud de la mitad central, con menor sensibilidad a extremos que el rango total.', 'Indica el percentil y el método de cálculo utilizado. Compara mediana y rango intercuartílico cuando existan valores extremos; no interpretes un percentil como una probabilidad individual de resultado futuro.'),
    _MarketTopic('Varianza y desviación estándar', 'La varianza resume la dispersión cuadrática respecto de la media y la desviación estándar expresa esa dispersión en las unidades originales. Ambas dependen de la muestra, la unidad y el periodo analizado.', 'Comprueba si se usa fórmula poblacional o muestral y conserva las unidades. Una desviación estándar no describe por sí sola la forma completa ni garantiza que los datos sigan una distribución específica.'),
    _MarketTopic('Distribuciones de probabilidad', 'Una distribución de probabilidad representa los resultados posibles de una variable y sus probabilidades bajo un modelo. El modelo elegido debe justificarse; una distribución teórica no convierte un fenómeno incierto en predecible.', 'Identifica la variable, los supuestos y el dominio del modelo. Compara el ajuste con observaciones y explica dónde el modelo puede fallar; no trates probabilidades estimadas como certezas.'),
    _MarketTopic('Intervalos de confianza', 'Un intervalo de confianza se construye mediante un procedimiento que, bajo sus supuestos, alcanza una cobertura definida a largo plazo. No significa que exista esa probabilidad de que un parámetro fijo esté dentro de un intervalo ya calculado.', 'Explica el nivel de confianza, el método y los supuestos. Distingue precisión estadística de importancia práctica y evita interpretar el intervalo fuera de la población o diseño que lo sustenta.'),
    _MarketTopic('Comparaciones múltiples y falsos positivos', 'Al realizar muchas pruebas, aumenta la posibilidad de obtener resultados aparentemente significativos por azar. Los procedimientos de ajuste controlan determinados errores, pero también pueden cambiar la sensibilidad del análisis.', 'Cuenta cuántas hipótesis se evaluaron y si se aplicó un ajuste. Informa el análisis completo, no solo el resultado más llamativo, y evita seleccionar pruebas después de ver los datos.'),

    _MarketTopic('Autocorrelación y dependencia temporal', 'La autocorrelación mide la relación entre observaciones de una misma serie separadas por uno o más intervalos. Una dependencia temporal puede hacer que los métodos que suponen observaciones independientes produzcan conclusiones engañosas.', 'Identifica el intervalo o rezago analizado, la longitud de la serie y posibles tendencias o estacionalidad. Una correlación temporal no demuestra causalidad ni permite asegurar el siguiente valor.'),
    _MarketTopic('Estacionalidad y patrones recurrentes', 'La estacionalidad es un patrón que tiende a repetirse en periodos conocidos, como meses, trimestres o días de la semana. Puede confundirse con tendencias, cambios estructurales o efectos de calendario.', 'Compara varios ciclos completos, documenta el calendario y distingue patrones regulares de acontecimientos excepcionales. No supongas que un patrón histórico permanecerá estable.'),
    _MarketTopic('Tendencia lineal y límites de extrapolación', 'Una tendencia lineal resume una relación promedio entre el tiempo y una variable dentro de un periodo observado. La línea es una simplificación: puede ocultar curvaturas, cambios de régimen y variabilidad.', 'Revisa el periodo, los residuos y la estabilidad de la relación. No prolongues una línea fuera de la muestra como si fuera una predicción segura; declara los supuestos y la incertidumbre.'),
    _MarketTopic('Regresión descriptiva y variables omitidas', 'La regresión cuantifica una relación estadística entre una variable de respuesta y una o más variables explicativas bajo una especificación concreta. Variables relevantes omitidas, mediciones deficientes o selección de muestra pueden distorsionar los coeficientes.', 'Identifica la variable respuesta, los predictores, la muestra y la especificación. Considera factores omitidos y confusión; una asociación estimada no demuestra causalidad por sí sola.'),
    _MarketTopic('Residuos y diagnóstico de ajuste', 'Los residuos son diferencias entre valores observados y valores ajustados por un modelo. Su análisis ayuda a detectar patrones no explicados, valores influyentes, cambios de dispersión y posibles incumplimientos de supuestos.', 'Examina gráficos de residuos frente a valores ajustados y orden temporal. Busca patrones, asimetría y varianza no constante; no evalúes un modelo solo por una métrica resumida.'),

    _MarketTopic('Estacionariedad y estabilidad estadística', 'Una serie es estacionaria, en sentido amplio, cuando propiedades como la media, la varianza y la estructura de autocovarianza se mantienen estables a lo largo del tiempo. Muchas series reales presentan tendencias, estacionalidad o cambios de régimen que rompen esa condición.', 'Examina gráficos, periodos y pruebas apropiadas antes de asumir estacionariedad. Una transformación puede ayudar a ciertos análisis, pero también cambia la pregunta y no garantiza que todos los supuestos se cumplan.'),
    _MarketTopic('Cambios estructurales y puntos de cambio', 'Un cambio estructural ocurre cuando las propiedades o relaciones de una serie cambian entre periodos. Puede coincidir con modificaciones económicas, institucionales, metodológicas o de cobertura, pero la coincidencia no identifica por sí sola la causa.', 'Compara periodos, revisa metadatos y documenta posibles eventos. Distingue un cambio persistente de un valor atípico aislado y evita ajustar modelos como si toda la historia siguiera una sola regla.'),
    _MarketTopic('Mecanismos de datos ausentes', 'Los datos ausentes pueden ser completamente aleatorios, depender de variables observadas o relacionarse con valores no observados. El mecanismo de ausencia influye en el sesgo y en qué métodos de análisis o imputación son razonables.', 'Cuantifica faltantes por variable y periodo, busca patrones y explica qué información puede faltar sistemáticamente. No asumas aleatoriedad ni reemplaces ausencias por cero sin justificación.'),
    _MarketTopic('Interpolación e imputación documentada', 'La interpolación estima valores entre observaciones conocidas, mientras que la imputación engloba métodos para completar datos ausentes. Los valores completados siguen siendo estimaciones y pueden introducir suavidad artificial o reducir la variabilidad aparente.', 'Conserva la serie original, identifica cada valor imputado y documenta el método y sus supuestos. Compara resultados con y sin imputación cuando sea relevante; nunca presentes estimaciones como mediciones observadas.'),
    _MarketTopic('Bootstrap y remuestreo', 'Bootstrap es una familia de métodos que genera remuestras, normalmente con reemplazo, para estudiar la variabilidad de una estadística. Su validez depende de la representatividad de los datos y de respetar la estructura de la muestra, especialmente en series dependientes.', 'Define la unidad de remuestreo y conserva dependencias cuando existan. Explica qué estadística se estima y qué supuestos se necesitan; bootstrap no elimina sesgos ni convierte una muestra deficiente en representativa.'),
    _MarketTopic('Estandarización de variables', 'Estandarizar consiste en restar la media y dividir por la desviación estándar de referencia. Permite expresar distancias en unidades comparables; no vuelve normales los datos y es indefinido si la desviación es cero.', 'Identifica la muestra de referencia y comprueba si existe variación. Conserva las unidades originales para interpretar el resultado.'),
    _MarketTopic('Error de medición y calibración', 'Una medición puede contener error sistemático, que desplaza los resultados, y error aleatorio, que produce dispersión. La calibración compara un instrumento con una referencia conocida.', 'Distingue precisión de exactitud. Una serie muy concentrada puede estar sesgada respecto de la referencia.'),
    _MarketTopic('Validación cruzada', 'La validación cruzada evalúa un procedimiento usando particiones separadas de los datos. En series temporales se debe respetar el orden cronológico para evitar que información futura contamine la evaluación.', 'Identifica qué datos se usaron para ajustar y cuáles para evaluar. Documenta cómo se construyeron las particiones.'),
    _MarketTopic('Sobreajuste y generalización', 'Un modelo sobreajustado aprende particularidades de la muestra que no se reproducen necesariamente en datos nuevos. Un buen ajuste dentro de la muestra no demuestra capacidad de generalización.', 'Compara el error en datos de ajuste y en datos reservados, teniendo en cuenta el tamaño y la representatividad de ambos conjuntos.'),
    _MarketTopic('Métricas de error descriptivo', 'El error absoluto medio resume el tamaño promedio de los errores absolutos; la raíz del error cuadrático medio da mayor peso a errores grandes. Ambas métricas dependen de la escala de la variable.', 'Compara métricas calculadas sobre el mismo conjunto y las mismas unidades. Examina también los errores individuales y los valores extremos.'),
    _MarketTopic('Sesgo de selección', 'Una muestra puede diferir sistemáticamente de la población que pretende representar. Seleccionar solo periodos tranquilos, por ejemplo, puede subestimar la variabilidad del conjunto.', 'Identifica la población objetivo, el mecanismo de selección y los grupos excluidos antes de generalizar.'),
    _MarketTopic('Paradoja de Simpson', 'Una asociación observada en datos agrupados puede invertirse al separar los datos por una tercera variable. La composición de los grupos puede explicar la diferencia.', 'Compara resultados agregados y por subgrupos; documenta los tamaños de cada grupo y evita atribuir causalidad automáticamente.'),
    _MarketTopic('Correlación parcial', 'La correlación parcial describe la asociación lineal entre dos variables después de controlar linealmente otras variables observadas. No demuestra causalidad ni elimina factores no medidos.', 'Distingue correlación simple y parcial e indica qué variables se controlaron y por qué.'),
    _MarketTopic('Potencia estadística', 'La potencia es la probabilidad de detectar un efecto de un tamaño especificado cuando existe, bajo los supuestos de una prueba. Depende del tamaño muestral, la variabilidad y el umbral elegido.', 'Interpreta un resultado no significativo considerando el tamaño del efecto y la potencia; no lo confundas con prueba de ausencia.'),
    _MarketTopic('Tamaño del efecto', 'El tamaño del efecto cuantifica la magnitud de una diferencia o asociación. Su importancia práctica depende del contexto y no equivale a significación estadística.', 'Describe la magnitud en unidades originales o estandarizadas junto con su incertidumbre y contexto.'),
    _MarketTopic('Intervalos de predicción', 'Un intervalo de predicción expresa un rango estimado para una observación futura bajo un modelo. Suele ser más amplio que un intervalo de confianza para la media porque incorpora variabilidad individual.', 'Distingue la incertidumbre sobre la media de la variabilidad de una observación. Revisa los supuestos del modelo y la cobertura observada.'),
    _MarketTopic('Heterocedasticidad', 'La heterocedasticidad aparece cuando la dispersión de los errores cambia según el nivel de una variable o a lo largo de las observaciones. Puede afectar la validez de errores estándar convencionales.', 'Examina los residuos frente a los valores ajustados y compara su dispersión entre grupos. No supongas varianza constante sin comprobarla.'),
    _MarketTopic('Colinealidad entre variables', 'Cuando varios predictores están fuertemente relacionados, resulta difícil separar sus contribuciones individuales en una regresión. Los coeficientes pueden volverse inestables.', 'Revisa relaciones entre predictores y la estabilidad de los coeficientes. Una buena predicción no garantiza una interpretación individual fiable.'),
    _MarketTopic('Intervalos de confianza simultáneos', 'Un conjunto de intervalos simultáneos busca cubrir conjuntamente varios parámetros con una probabilidad especificada bajo los supuestos del método. No equivale a interpretar cada intervalo aislado como garantía conjunta.', 'Define la familia de parámetros antes del análisis y comprueba si el método controla la cobertura conjunta.'),
    _MarketTopic('Sensibilidad a supuestos', 'Un análisis de sensibilidad examina cómo cambian los resultados al modificar supuestos razonables del análisis. Permite identificar conclusiones frágiles sin convertirlas en certezas.', 'Documenta los supuestos alternativos, compara resultados y señala cuáles conclusiones dependen de ellos.'),
    _MarketTopic('Funciones de autocorrelación parcial', 'La autocorrelación parcial mide la relación lineal entre una serie y su rezago después de controlar los rezagos intermedios. Ayuda a describir dependencia temporal, sin demostrar causalidad.', 'Compara la función parcial con la autocorrelación ordinaria y considera la incertidumbre muestral.'),
    _MarketTopic('Pruebas de permutación', 'Una prueba de permutación construye una distribución de referencia reorganizando etiquetas bajo una hipótesis de intercambiabilidad. En series dependientes, permutar libremente puede invalidar el procedimiento.', 'Identifica qué unidades son intercambiables y verifica si el diseño permite la reorganización.'),
    _MarketTopic('Estimación de densidad', 'Una estimación de densidad describe la distribución continua de observaciones. El ancho de banda controla el suavizado: valores distintos pueden ocultar o crear detalles aparentes.', 'Compara varios anchos de banda y contrasta la curva con los datos originales.'),
    _MarketTopic('Sesgo de supervivencia', 'Analizar únicamente entidades que permanecen observables puede excluir las que desaparecieron. Esto distorsiona la descripción histórica de la población original.', 'Busca registros de entidades desaparecidas y documenta los criterios de inclusión.'),
    _MarketTopic('Datos censurados', 'Una observación censurada informa que un valor está por encima o por debajo de un límite, sin revelar su valor exacto. Tratar el límite como dato exacto puede sesgar el análisis.', 'Identifica el límite y el mecanismo de censura; conserva el indicador de censura.'),
    _MarketTopic('Agregación y composición de grupos', 'Al combinar grupos, el resultado total depende tanto de los valores observados como del tamaño y la composición de cada grupo. Una comparación agregada puede ocultar patrones distintos dentro de los subgrupos.', 'Conserva los resultados por grupo, sus tamaños y el método de ponderación. Comprueba si la conclusión cambia al comparar grupos equivalentes.'),
    _MarketTopic('Denominadores y tasas comparables', 'Un conteo aislado no describe la frecuencia relativa si los grupos tienen tamaños diferentes. Una tasa relaciona eventos con una población o exposición definida, pero solo es comparable si numerador, denominador y periodo usan criterios compatibles.', 'Expresa qué cuenta el numerador, quién integra el denominador y cuál es el periodo. No compares tasas construidas con definiciones distintas.'),
    _MarketTopic('Estimadores robustos y sensibilidad a valores extremos', 'La media puede cambiar mucho ante observaciones extremas, mientras que la mediana y otros estimadores robustos pueden ser menos sensibles. Ninguna medida es universalmente correcta: depende de la pregunta y de la distribución.', 'Compara varias medidas y documenta los valores extremos. No elimines observaciones solo porque alteran el resultado; investiga primero su origen.'),
    _MarketTopic('Versiones históricas y datos revisados', 'Algunos proveedores actualizan observaciones pasadas cuando reciben correcciones o información tardía. Dos análisis pueden diferir porque utilizaron versiones disponibles en fechas distintas, no necesariamente porque uno esté equivocado.', 'Registra fecha de descarga, versión, fuente y transformaciones. Mantén la posibilidad de reconstruir el conjunto utilizado en cada análisis.'),
    _MarketTopic('Ventanas de eventos y atribución', 'Una ventana de evento delimita el periodo observado alrededor de una noticia o cambio. Si coincide con otros anuncios, cambios de calendario o factores externos, la variación no puede atribuirse automáticamente a un único acontecimiento.', 'Define la ventana antes de interpretar, enumera eventos simultáneos y separa asociación temporal de causalidad. Expón qué factores no pudieron controlarse.'),
    _MarketTopic('Fuga de información entre conjuntos', 'La fuga de información ocurre cuando datos que no deberían estar disponibles durante el ajuste o la evaluación influyen en el resultado. Puede surgir por columnas derivadas del futuro, transformaciones calculadas sobre toda la muestra o separación incorrecta de registros relacionados.', 'Revisa cuándo se generó cada variable y separa los datos antes de calcular transformaciones que aprendan de la muestra. Documenta qué información estaba disponible en el momento de cada evaluación.'),
    _MarketTopic('Sesgo de anticipación y disponibilidad temporal', 'El sesgo de anticipación aparece cuando un análisis utiliza información que todavía no se había publicado o conocido en la fecha que pretende estudiar. La fecha del fenómeno y la fecha de publicación de un dato pueden ser diferentes.', 'Registra fecha del evento, fecha de publicación y momento de disponibilidad. Reconstruye el conjunto informativo de cada periodo y no atribuyas conocimiento retrospectivo a quienes observaban entonces.'),
    _MarketTopic('Frecuencia de muestreo y reglas de agregación', 'Cambiar de frecuencia —por ejemplo, de observaciones diarias a semanales— requiere una regla explícita como promedio, suma, máximo o último valor. La elección altera la interpretación y puede ocultar variaciones dentro del intervalo.', 'Declara la frecuencia, la zona horaria, el calendario y la regla de agregación. Comprueba cómo cambia el resumen bajo reglas alternativas razonables y conserva los datos originales.'),
    _MarketTopic('Valores nominales, reales e inflación', 'Un valor nominal está expresado en unidades monetarias del momento observado. Un valor real ajusta los cambios de precios mediante un índice y un periodo base definidos. El ajuste depende de la cesta, la fuente y la metodología del índice.', 'Distingue importes nominales de reales, indica el índice y el año base y evita comparar poder adquisitivo sin ajuste documentado. Un índice general puede no representar los precios relevantes para cada situación.'),
    _MarketTopic('Unidades, porcentajes y puntos porcentuales', 'Una variación relativa porcentual no es lo mismo que una diferencia en puntos porcentuales. También deben distinguirse fracciones, porcentajes, unidades monetarias y escalas de medición antes de combinar o comparar cifras.', 'Anota la unidad junto a cada variable, convierte de forma explícita y verifica las dimensiones de las operaciones. Explica si comunicas un cambio relativo o una diferencia absoluta.'),
    _MarketTopic('Sesgo de medición diferencial y no diferencial', 'El error de medición es diferencial cuando su magnitud o patrón cambia entre grupos o condiciones; es no diferencial cuando el proceso de error no depende de esa clasificación. Ambos pueden distorsionar asociaciones y comparaciones, pero sus efectos dependen del diseño y de las variables.', 'Compara cómo se obtuvo cada medición en los grupos. Revisa instrumentos, preguntas, criterios y cambios de procedimiento antes de interpretar diferencias.'),
    _MarketTopic('Redondeo y precisión numérica', 'El redondeo reduce la cantidad de dígitos mostrados, mientras que la precisión numérica depende de la resolución y del método de medición o cálculo. Mostrar más decimales no crea información adicional y redondear en etapas intermedias puede acumular diferencias.', 'Conserva la precisión original durante los cálculos y redondea al presentar resultados. Declara la regla usada y evita interpretar decimales como certeza.'),
    _MarketTopic('Propagación de incertidumbre', 'Cuando un resultado se calcula a partir de varias mediciones, la incertidumbre de cada entrada puede afectar el resultado final. La propagación depende de la fórmula y de la relación entre errores; no basta con sumar márgenes sin justificarlo.', 'Identifica entradas inciertas, unidades, supuestos de independencia y método de propagación. Informa el resultado junto con una incertidumbre coherente.'),
    _MarketTopic('Falacia ecológica y datos agregados', 'La falacia ecológica consiste en atribuir a individuos una relación observada en grupos agregados. Un promedio regional o institucional no describe necesariamente a cada integrante, y la asociación grupal puede diferir de la individual.', 'Separa las conclusiones sobre grupos de las conclusiones individuales. Busca datos al nivel adecuado y evita inferir características personales desde promedios colectivos.'),
    _MarketTopic('Privacidad estadística y divulgación de datos', 'Un conjunto puede revelar información sensible incluso después de retirar nombres, especialmente cuando combina variables poco frecuentes o puede cruzarse con otras fuentes. La divulgación estadística busca compartir resultados útiles reduciendo el riesgo de identificar personas.', 'Revisa granularidad, variables raras y posibilidad de vinculación con fuentes externas. Comparte agregados apropiados y limita datos individuales que no sean necesarios.'),
    _MarketTopic('Rendimiento simple y periodo de referencia', 'El rendimiento simple compara el cambio entre un valor inicial y uno final respecto de la base inicial. Su interpretación depende del periodo, la unidad y la forma de tratar distribuciones, aportaciones o retiros. Comparar porcentajes sin alinear periodos puede inducir conclusiones incorrectas.', 'Identifica valor inicial, valor final y duración del intervalo. Comprueba que las series comparadas usan la misma definición y periodo; no conviertas una observación histórica en expectativa futura.'),
    _MarketTopic('Rendimientos compuestos y secuencia temporal', 'Los rendimientos de varios periodos se componen multiplicando los factores de cada intervalo; no se obtiene el resultado acumulado sumando porcentajes sin más. La secuencia y la magnitud de los cambios afectan el resultado compuesto.', 'Construye un ejemplo con pocos periodos ficticios y compara la composición con la suma simple. Explica por qué ambos cálculos responden preguntas diferentes.'),
    _MarketTopic('Drawdown histórico y recuperación', 'El drawdown describe una caída desde un máximo previo hasta un mínimo posterior dentro de una serie. La duración de la recuperación y el periodo elegido influyen en la medida. Es una descripción histórica, no una predicción ni una recomendación.', 'Localiza el máximo previo, el mínimo posterior y el punto de recuperación en una serie ficticia. Declara el intervalo observado y evita comparar medidas calculadas con ventanas distintas.'),
    _MarketTopic('Ejes truncados y escalas engañosas', 'Un gráfico cuyo eje comienza lejos de cero puede exagerar visualmente diferencias pequeñas; una escala logarítmica, por su parte, representa cambios relativos y requiere una explicación clara. La elección del eje cambia la percepción sin cambiar los datos.', 'Lee las etiquetas, el origen y los intervalos del eje antes de interpretar la magnitud visual. Compara la misma serie con escalas declaradas y explica qué perspectiva aporta cada una.'),
    _MarketTopic('Histogramas y elección de intervalos', 'Un histograma agrupa observaciones en intervalos. El ancho y los límites de esos intervalos pueden cambiar la forma aparente de la distribución, por lo que una única configuración no debe tratarse como verdad definitiva.', 'Compara histogramas del mismo conjunto ficticio con distintos anchos de intervalo. Comprueba qué rasgos permanecen y cuáles dependen de la agrupación.'),
    _MarketTopic('Selección de referencias comparables', 'Una referencia o benchmark solo resulta útil si comparte propósito, periodo, unidad y características relevantes con el conjunto que se analiza. Elegir una referencia conveniente después de ver los resultados puede distorsionar la evaluación.', 'Compara el objetivo, la composición, la cobertura temporal y la metodología de dos referencias ficticias. Explica cuál responde mejor a la pregunta y qué diferencias impiden una comparación directa.'),
    _MarketTopic('Cambios en la población de referencia', 'Una métrica puede variar porque cambió la población incluida, aunque el comportamiento de cada grupo se mantenga. La entrada, salida o reclasificación de participantes modifica la composición y puede alterar promedios y proporciones.', 'Compara dos periodos ficticios y revisa qué grupos entraron, salieron o cambiaron de categoría. Separa el cambio dentro de cada grupo del cambio producido por la composición total.'),
    _MarketTopic('Pruebas de estrés y pronósticos', 'Una prueba de estrés explora qué ocurriría bajo supuestos exigentes o hipotéticos; un pronóstico intenta estimar resultados futuros bajo un modelo y supuestos determinados. Un escenario de estrés no es una predicción ni una probabilidad garantizada.', 'Clasifica escenarios ficticios según su propósito, identifica los supuestos impuestos y explica por qué un resultado condicional no debe presentarse como pronóstico.'),
    _MarketTopic('Reproducibilidad y semillas aleatorias', 'Los procedimientos que incorporan aleatoriedad pueden producir resultados distintos entre ejecuciones. Registrar datos, código, parámetros, versiones y semilla aleatoria permite repetir una ejecución y explicar diferencias.', 'Compara dos ejecuciones ficticias de un mismo procedimiento. Comprueba si se conservaron los datos, la versión, los parámetros y la semilla; distingue reproducibilidad de validez del método.'),
    _MarketTopic('Linaje de datos y registro de transformaciones', 'El linaje documenta el recorrido de los datos desde su origen hasta el resultado: filtros, conversiones, uniones, exclusiones y cálculos aplicados. Permite localizar dónde pudo introducirse un cambio y reconstruir el conjunto utilizado.', 'Sigue un conjunto ficticio desde su fuente hasta una tabla final. Enumera transformaciones, reglas de exclusión y conversiones; identifica qué paso no está documentado.'),
    _MarketTopic('Matriz de confusión', 'Una matriz de confusión organiza las clasificaciones de un modelo frente a las etiquetas de referencia. Permite distinguir aciertos y errores por categoría; su lectura depende de cómo se definieron las clases y de la calidad de las etiquetas.', 'Identifica filas y columnas, confirma cuál representa la referencia y revisa cada tipo de error. No resumas el desempeño con una sola cifra si las clases están desequilibradas.'),
    _MarketTopic('Precisión positiva y exhaustividad', 'La precisión positiva indica qué proporción de las predicciones positivas fue correcta; la exhaustividad indica qué proporción de los positivos reales fue detectada. Responden preguntas distintas y dependen de la población evaluada.', 'Calcula cada métrica con el mismo conjunto de evaluación y explica sus denominadores. No compares resultados si las definiciones de positivo o las poblaciones difieren.'),
    _MarketTopic('Falsos positivos y falsos negativos', 'Un falso positivo marca como presente una condición que no aparece en la referencia; un falso negativo no detecta una condición presente. Ambos errores pueden tener consecuencias distintas según el contexto.', 'Separa los dos tipos de error y describe sus consecuencias en el caso ficticio. Evita afirmar que uno siempre es peor: depende del objetivo y del contexto.'),
    _MarketTopic('Calibración de probabilidades', 'Un modelo está calibrado cuando, entre casos a los que asigna una probabilidad similar, la frecuencia observada se aproxima a esa probabilidad. La calibración no es lo mismo que acertar el orden relativo de los casos.', 'Agrupa predicciones en intervalos y compara probabilidad media con frecuencia observada. Revisa tamaño de muestra e incertidumbre antes de interpretar diferencias.'),
    _MarketTopic('Deriva de etiquetas y criterios de clasificación', 'Las etiquetas de referencia pueden cambiar cuando cambian las definiciones, los procesos de anotación o la población. Un modelo evaluado con criterios distintos puede parecer mejor o peor sin que su comportamiento haya cambiado.', 'Compara definiciones, fechas y procedimientos de etiquetado entre conjuntos. Documenta cualquier cambio y evita atribuir automáticamente la diferencia al modelo.'),
    _MarketTopic('Cambio de prevalencia entre conjuntos', 'El cambio de prevalencia ocurre cuando la proporción de casos positivos cambia entre poblaciones o periodos. Incluso si el comportamiento condicional del sistema se mantiene, algunas métricas agregadas pueden variar porque cambia la frecuencia de la clase positiva.', 'Compara la proporción de cada clase en los conjuntos y documenta la población de origen. No atribuyas automáticamente la variación de una métrica a un cambio del modelo.'),
    _MarketTopic('Cambio de distribución de variables', 'La distribución de las variables de entrada puede cambiar entre el conjunto de evaluación y la población observada posteriormente. Ese desplazamiento puede reducir la representatividad de una evaluación anterior.', 'Compara distribuciones, unidades, periodos y reglas de recopilación. Distingue un cambio real de población de una modificación en la captura o procesamiento.'),
    _MarketTopic('Promedios macro y micro en clasificación', 'El promedio macro calcula primero una métrica por clase y luego promedia las clases con el mismo peso. El promedio micro agrega los conteos antes de calcular la métrica, por lo que las clases con más observaciones influyen más.', 'Identifica si el informe usa promedio macro o micro y revisa el tamaño de cada clase. No compares cifras sin comprobar la fórmula y la distribución de etiquetas.'),
    _MarketTopic('Métricas dependientes del umbral', 'Algunas métricas de clasificación cambian cuando se modifica el umbral que convierte una probabilidad en una etiqueta. Otras resumen el comportamiento a través de varios umbrales. La elección del umbral cambia el balance entre tipos de error.', 'Separa la evaluación de un umbral concreto de las métricas que resumen múltiples umbrales. Usa ejemplos ficticios y explica que ninguna cifra aislada representa todos los contextos.'),
    _MarketTopic('Línea base y clasificador de referencia', 'Una línea base sencilla ofrece un punto de comparación para saber si un modelo complejo aporta información adicional. En clases desbalanceadas, una regla trivial puede obtener una exactitud aparentemente alta sin identificar bien la clase minoritaria.', 'Compara el modelo con una referencia simple y revisa métricas por clase, prevalencia y objetivo de evaluación. No interpretes una mejora aislada como prueba suficiente de utilidad.'),
    _MarketTopic('Validación cruzada agrupada', 'Cuando varias observaciones pertenecen a una misma persona, dispositivo, institución o grupo, repartirlas al azar entre entrenamiento y evaluación puede filtrar información relacionada. La validación agrupada mantiene cada grupo completo dentro de una sola partición.', 'Identifica la unidad que genera dependencia y separa por grupos antes de evaluar. Usa identificadores ficticios y comprueba que ningún grupo aparezca en ambos conjuntos.'),
    _MarketTopic('Validación cruzada anidada', 'La validación cruzada anidada separa la selección de configuraciones de la estimación final del desempeño. El ciclo interno compara configuraciones; el externo evalúa el procedimiento completo con datos que no participaron en esa selección.', 'Distingue el ciclo interno del externo y explica por qué reutilizar los mismos resultados para elegir y evaluar puede producir una estimación demasiado optimista.'),
    _MarketTopic('Acuerdo entre evaluadores y kappa', 'Cuando varias personas asignan etiquetas a los mismos casos, el porcentaje de coincidencia no distingue el acuerdo observado del que podría ocurrir por azar. El coeficiente kappa ajusta el acuerdo observado según un acuerdo esperado bajo un modelo de referencia.', 'Compara coincidencias y desacuerdos en etiquetas ficticias. Declara las categorías, el número de evaluadores y las limitaciones de kappa; no lo interpretes sin revisar la distribución de clases.'),
    _MarketTopic('Ruido y errores en las etiquetas', 'Las etiquetas de referencia pueden contener errores por ambigüedad, captura defectuosa o criterios aplicados de forma inconsistente. Ese ruido limita la evaluación porque el sistema se compara con referencias que no siempre representan correctamente cada caso.', 'Inspecciona una muestra ficticia de desacuerdos y documenta cómo se revisan. No cambies etiquetas solo para mejorar una métrica; conserva criterios y versiones verificables.'),
    _MarketTopic('Evaluación desglosada por subgrupos sintéticos', 'Una métrica global puede ocultar diferencias entre subgrupos. Desglosar resultados permite observar variaciones, pero los grupos pequeños generan estimaciones inestables y las categorías elegidas pueden no representar todas las diferencias relevantes.', 'Usa únicamente categorías ficticias y no sensibles. Compara tamaños de muestra, métricas e incertidumbre por grupo; evita convertir una diferencia descriptiva en una explicación causal.')

  ];

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      viewedTopics.addAll(prefs.getStringList('lab_topics_viewed_v2')?.map(int.parse) ?? []);
      loading = false;
    });
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('lab_topics_viewed_v2', viewedTopics.map((v) => v.toString()).toList());
  }

  void _selectTopic(int index) {
    setState(() {
      selectedTopic = index;
      viewedTopics.add(index);
      autoHintVisible = true;
      autoHintIsScenario = false;
      autoHintTitle = 'Nuevo tema: ${topics[index].title}';
      autoHintMessage = 'Antes de interpretar, revisa qué describe este tema y cuáles son sus límites. La ayuda contextual puede explicarlo sin interrumpir el gráfico.';
    });
    _saveProgress();
  }

  void _togglePlayback() {
    if (playing) {
      _timer?.cancel();
      setState(() => playing = false);
      return;
    }
    setState(() => playing = true);
    _timer = Timer.periodic(const Duration(milliseconds: 850), (_) {
      if (!mounted) return;
      setState(() => candleOffset++);
    });
  }

  void _advance() => setState(() => candleOffset++);

  void _showTopicHelp(_MarketTopic topic) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Row(children: [
          const Icon(Icons.lightbulb_outline, color: Color(0xFFE4BD72)),
          const SizedBox(width: 9),
          Expanded(child: Text('Ayuda: ${topic.title}')),
        ]),
        content: SingleChildScrollView(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('QUÉ ESTÁS OBSERVANDO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 11)),
            const SizedBox(height: 6),
            Text(topic.explanation),
            const SizedBox(height: 14),
            const Text('CÓMO COMPRENDERLO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 11)),
            const SizedBox(height: 6),
            Text(topic.practice),
          ],
        )),
        actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Entendido'))],
      ),
    );
  }

  void _showScenarioHelp(_PracticeScenario scenario) {
    final relatedTopic = topics[scenario.topicIndex];
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Row(children: [
          Icon(Icons.lightbulb_outline, color: Color(0xFFE4BD72)),
          SizedBox(width: 9),
          Expanded(child: Text('Pista para este ejercicio')),
        ]),
        content: SingleChildScrollView(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(scenario.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Tema relacionado: ${relatedTopic.title}', style: const TextStyle(color: teal, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(relatedTopic.practice),
            const SizedBox(height: 10),
            const Text('Antes de responder, identifica qué información sí aparece, qué dato falta y qué conclusión sería demasiado segura. Esta pista no revela la respuesta.', style: TextStyle(height: 1.4)),
          ],
        )),
        actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Volver al ejercicio'))],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator(color: teal));
    final topic = topics[selectedTopic];
    final scenario = practiceScenarios[practiceScenarioIndex];
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 28),
      children: [
        const Text('LABORATORIO DE MERCADO', style: TextStyle(color: teal, letterSpacing: 1.8, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        const Text('Terminal de práctica', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        const Text('Explora un mercado completamente ficticio. El profesor explica los patrones sobre el propio gráfico.', style: TextStyle(color: muted)),
        if (autoHintVisible) ...[
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFF332A20),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline, color: Color(0xFFE4BD72)),
                  const SizedBox(width: 9),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(autoHintTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(autoHintMessage, style: const TextStyle(color: muted, height: 1.35)),
                      TextButton(
                        onPressed: () {
                          setState(() => autoHintVisible = false);
                          if (autoHintIsScenario) {
                            _showScenarioHelp(scenario);
                          } else {
                            _showTopicHelp(topic);
                          }
                        },
                        child: const Text('Entender'),
                      ),
                    ],
                  )),
                  IconButton(
                    tooltip: 'Cerrar ayuda automática',
                    visualDensity: VisualDensity.compact,
                    onPressed: () => setState(() => autoHintVisible = false),
                    icon: const Icon(Icons.close, color: muted),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        Card(color: panel, child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const CircleAvatar(radius: 17, backgroundColor: Color(0x2621C7B7), child: Icon(Icons.show_chart, color: teal)),
              const SizedBox(width: 9),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('PAR DE DIVISAS DE EJEMPLO', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                Text('Serie sintética · sin cotización real', style: TextStyle(color: muted, fontSize: 11)),
              ])),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5), decoration: BoxDecoration(color: const Color(0x2633C78A), borderRadius: BorderRadius.circular(20)), child: const Text('DEMO', style: TextStyle(color: Color(0xFF54D6A0), fontWeight: FontWeight.bold, fontSize: 11))),
            ]),
            const SizedBox(height: 15),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(_marketCandles(candleOffset).last.close.toStringAsFixed(4), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, fontFeatures: [FontFeature.tabularFigures()])),
              const SizedBox(width: 9),
              const Padding(padding: EdgeInsets.only(bottom: 5), child: Text('valor ilustrativo', style: TextStyle(color: muted, fontSize: 11))),
              const Spacer(),
              Text('Vela ${candleOffset + 1}', style: const TextStyle(color: teal, fontSize: 12)),
            ]),
            const SizedBox(height: 10),
            SizedBox(height: 225, child: CustomPaint(
              painter: _MarketChartPainter(offset: candleOffset, topicIndex: selectedTopic),
              child: const SizedBox.expand(),
            )),
            const SizedBox(height: 8),
            Wrap(spacing: 7, runSpacing: 7, children: [
              _legend(const Color(0xFF35C99A), 'Cierre superior'),
              _legend(const Color(0xFFE46F78), 'Cierre inferior'),
              _legend(const Color(0xFFDBB86A), 'Zona histórica'),
            ]),
            const SizedBox(height: 13),
            Row(children: [
              Expanded(child: OutlinedButton.icon(onPressed: _togglePlayback, icon: Icon(playing ? Icons.pause : Icons.play_arrow), label: Text(playing ? 'Pausar' : 'Reproducir'))),
              const SizedBox(width: 8),
              Expanded(child: FilledButton.icon(onPressed: _advance, icon: const Icon(Icons.skip_next), label: const Text('Avanzar vela'))),
            ]),
            const SizedBox(height: 5),
            const Text('La reproducción solo anima datos ficticios generados dentro de la app.', style: TextStyle(color: muted, fontSize: 10)),
          ]),
        )),
        const SizedBox(height: 13),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(
              builder: (_) => DemoTradingSimulatorPage(
                topics: _ConceptsPageState.topics,
                scenarios: _ConceptsPageState.practiceScenarios,
              ),
            )),
            icon: const Icon(Icons.screen_rotation_alt),
            label: const Text('ABRIR SIMULADOR HORIZONTAL'),
            style: FilledButton.styleFrom(
              backgroundColor: teal,
              foregroundColor: navy,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text('ELIGE QUÉ QUIERES APRENDER', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
        const SizedBox(height: 8),
        Wrap(spacing: 7, runSpacing: 7, children: topics.asMap().entries.map((entry) => ChoiceChip(
          label: Text(entry.value.title),
          selected: selectedTopic == entry.key,
          onSelected: (_) => _selectTopic(entry.key),
          selectedColor: const Color(0xFF21483F),
          labelStyle: TextStyle(color: selectedTopic == entry.key ? Colors.white : muted, fontSize: 12),
        )).toList()),
        const SizedBox(height: 12),
        Card(color: panel, child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.school_outlined, color: teal),
              const SizedBox(width: 8),
              const Expanded(child: Text('PROFESOR EN EL GRÁFICO', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: .8))),
              IconButton(
                tooltip: 'Ayuda sobre ${topic.title}',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.lightbulb_outline, color: Color(0xFFE4BD72)),
                onPressed: () => _showTopicHelp(topic),
              ),
              const Spacer(),
              Text('${viewedTopics.length}/${topics.length}', style: const TextStyle(color: muted, fontSize: 11)),
            ]),
            const SizedBox(height: 10),
            Text(topic.title, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(topic.explanation, style: const TextStyle(height: 1.5)),
            const SizedBox(height: 12),
            Container(width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('CÓMO LEER ESTA SITUACIÓN', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: .8)),
              const SizedBox(height: 6),
              Text(topic.practice, style: const TextStyle(height: 1.45)),
            ])),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: viewedTopics.length / topics.length, color: teal, backgroundColor: navy),
            const SizedBox(height: 5),
            Text('${viewedTopics.length} de ${topics.length} temas explorados · progreso guardado en este dispositivo', style: const TextStyle(color: muted, fontSize: 11)),
          ]),
        )),
        const SizedBox(height: 14),
        Card(
          color: panel,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Icon(Icons.psychology_alt_outlined, color: teal),
                const SizedBox(width: 8),
                const Expanded(child: Text('PRÁCTICA GUIADA', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: .9))),
                Text('${practiceCompleted}/${practiceScenarios.length}', style: const TextStyle(color: muted, fontSize: 11)),
              ]),
              const SizedBox(height: 8),
              const Text('Observa el gráfico, interpreta los datos y comprueba tu razonamiento.', style: TextStyle(color: muted)),
              const SizedBox(height: 12),
              Text('EJERCICIO ${practiceScenarioIndex + 1} · ${scenario.title.toUpperCase()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(height: 8),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Text(scenario.prompt, style: const TextStyle(fontSize: 16, height: 1.4))),
                IconButton(
                  tooltip: 'Pista para ${scenario.title}',
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.lightbulb_outline, color: Color(0xFFE4BD72)),
                  onPressed: () => _showScenarioHelp(scenario),
                ),
              ]),
              const SizedBox(height: 10),
              ...scenario.options.asMap().entries.map((entry) {
                final isSelected = practiceAnswer == entry.key;
                final isCorrect = scenario.correct == entry.key;
                final showResult = practiceAnswered;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 7),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      alignment: Alignment.centerLeft,
                      minimumSize: const Size.fromHeight(46),
                      side: BorderSide(color: showResult && isCorrect ? teal : isSelected ? const Color(0xFFE4BD72) : const Color(0xFF39485C)),
                      backgroundColor: showResult && isCorrect ? const Color(0x2633C78A) : Colors.transparent,
                    ),
                    onPressed: practiceAnswered ? null : () {
                      setState(() {
                        practiceAnswer = entry.key;
                        practiceAnswered = true;
                        practiceCompleted++;
                        if (entry.key == scenario.correct) practiceScore++;
                      });
                    },
                    child: Row(children: [
                      Expanded(child: Text(entry.value, style: TextStyle(color: showResult && isCorrect ? teal : null))),
                      if (showResult && isCorrect) const Icon(Icons.check_circle, color: teal, size: 18),
                      if (showResult && isSelected && !isCorrect) const Icon(Icons.info_outline, color: Color(0xFFE4BD72), size: 18),
                    ]),
                  ),
                );
              }),
              if (practiceAnswered) ...[
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(10)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(practiceAnswer == scenario.correct ? 'INTERPRETACIÓN CORRECTA' : 'REVISEMOS EL RAZONAMIENTO', style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 11)),
                    const SizedBox(height: 5),
                    Text(scenario.explanation, style: const TextStyle(height: 1.45)),
                  ]),
                ),
                const SizedBox(height: 10),
                Row(children: [
                  Expanded(child: OutlinedButton(
                    onPressed: () => setState(() {
                      if (practiceAnswer == scenario.correct) practiceScore--;
                      practiceCompleted--;
                      practiceAnswer = null;
                      practiceAnswered = false;
                    }),
                    child: const Text('Intentar de nuevo'),
                  )),
                  const SizedBox(width: 8),
                  Expanded(child: FilledButton(
                    onPressed: () => setState(() {
                      practiceScenarioIndex = (practiceScenarioIndex + 1) % practiceScenarios.length;
                      selectedTopic = practiceScenarios[practiceScenarioIndex].topicIndex;
                      autoHintVisible = true;
                      autoHintIsScenario = true;
                      autoHintTitle = 'Nueva situación: ${practiceScenarios[practiceScenarioIndex].title}';
                      autoHintMessage = 'Antes de responder, identifica la evidencia disponible y evita completar con suposiciones los datos que no aparecen.';
                      candleOffset += 3;
                      practiceAnswer = null;
                      practiceAnswered = false;
                    }),
                    child: Text(practiceScenarioIndex == practiceScenarios.length - 1 ? 'Repetir práctica' : 'Siguiente caso'),
                  )),
                ]),
              ],
              const SizedBox(height: 8),
              Text('Resultado de esta sesión: $practiceScore aciertos de $practiceCompleted ejercicios respondidos.', style: const TextStyle(color: muted, fontSize: 11)),
              TextButton(
                onPressed: () => setState(() {
                  practiceScenarioIndex = 0;
                  practiceAnswer = null;
                  practiceAnswered = false;
                  practiceScore = 0;
                  practiceCompleted = 0;
                  selectedTopic = practiceScenarios.first.topicIndex;
                  candleOffset = 0;
                }),
                child: const Text('Reiniciar práctica'),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 10),
        Card(color: const Color(0xFF332A20), child: const Padding(
          padding: EdgeInsets.all(13),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.info_outline, color: Color(0xFFE4BD72)),
            SizedBox(width: 9),
            Expanded(child: Text('Este laboratorio enseña lectura de gráficos y riesgos con datos sintéticos. No contiene órdenes de compra o venta, señales operativas ni conexión con mercados.', style: TextStyle(height: 1.4))),
          ]),
        )),
      ],
    );
  }

  Widget _legend(Color color, String label) => Row(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    const SizedBox(width: 4),
    Text(label, style: const TextStyle(color: muted, fontSize: 10)),
  ]);
}

class _MarketTopic {
  const _MarketTopic(this.title, this.explanation, this.practice);
  final String title, explanation, practice;
}

class _PracticeScenario {
  const _PracticeScenario({
    required this.title,
    required this.prompt,
    required this.options,
    required this.correct,
    required this.topicIndex,
    required this.explanation,
  });
  final String title;
  final String prompt;
  final List<String> options;
  final int correct;
  final int topicIndex;
  final String explanation;
}

class _Candle {
  const _Candle(this.open, this.high, this.low, this.close);
  final double open, high, low, close;
}

List<_Candle> _marketCandles(int offset) {
  const visibleCandles = 32;
  final lastIndex = offset + visibleCandles - 1;
  final all = <_Candle>[];
  var previousClose = 1.0800;

  // Cada índice tiene una semilla propia: el historial permanece estable,
  // pero cada nueva vela incorpora una variación sintética distinta.
  for (var index = 0; index <= lastIndex; index++) {
    final random = math.Random(7411 + index * 7919);
    final regime = math.sin(index / 13.0) * 0.000055;
    final volatility = 0.00022 + (0.00020 * (0.5 + 0.5 * math.sin(index / 7.0)));
    final open = previousClose;
    final shock = random.nextDouble() < 0.045
        ? (random.nextDouble() - 0.5) * volatility * 3.8
        : 0.0;
    final movement = regime +
        (random.nextDouble() - 0.5) * volatility * 2.8 +
        shock;
    final close = (open + movement).clamp(0.5, 2.0).toDouble();
    final upperWick = random.nextDouble() * volatility * 0.9;
    final lowerWick = random.nextDouble() * volatility * 0.9;
    final high = (open > close ? open : close) + upperWick;
    final low = (open < close ? open : close) - lowerWick;
    all.add(_Candle(open, high, low, close));
    previousClose = close;
  }

  return all.sublist(all.length - visibleCandles);
}

class _MarketChartPainter extends CustomPainter {
  const _MarketChartPainter({required this.offset, required this.topicIndex});
  final int offset;
  final int topicIndex;

  @override
  void paint(Canvas canvas, Size size) {
    const left = 8.0, right = 8.0, top = 12.0, bottom = 20.0;
    final chart = Rect.fromLTWH(left, top, size.width - left - right, size.height - top - bottom);
    if (chart.width <= 0 || chart.height <= 0) return;

    final candles = _marketCandles(offset);
    final dataMin = candles.map((c) => c.low).reduce((a, b) => a < b ? a : b);
    final dataMax = candles.map((c) => c.high).reduce((a, b) => a > b ? a : b);
    final padding = math.max((dataMax - dataMin) * 0.12, 0.00008).toDouble();
    final minV = dataMin - padding;
    final maxV = dataMax + padding;
    final range = maxV - minV;

    final gridPaint = Paint()
      ..color = const Color(0xFF2B394B)
      ..strokeWidth = 1;
    const textStyle = TextStyle(color: Color(0xFF8FA0B4), fontSize: 9);

    for (var i = 0; i < 5; i++) {
      final fraction = i / 4;
      final y = chart.top + chart.height * fraction;
      canvas.drawLine(Offset(chart.left, y), Offset(chart.right, y), gridPaint);
      final value = maxV - range * fraction;
      final tp = TextPainter(
        text: TextSpan(text: value.toStringAsFixed(4), style: textStyle),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: chart.width);
      tp.paint(canvas, Offset(chart.right - tp.width - 2, y + 2));
    }

    double yFor(double value) =>
        chart.bottom - ((value - minV) / range) * chart.height;

    // La zona de observación se calcula desde el rango realmente visible;
    // nunca se dibuja una referencia fija fuera de la escala del gráfico.
    if (topicIndex >= 2 && topicIndex <= 5) {
      final zoneValue = dataMin + (dataMax - dataMin) * 0.62;
      final zoneY = yFor(zoneValue);
      final zone = Rect.fromLTWH(chart.left, zoneY - 8, chart.width, 16);
      canvas.drawRect(zone, Paint()..color = const Color(0x33DBB86A));
      canvas.drawLine(
        Offset(chart.left, zoneY),
        Offset(chart.right, zoneY),
        Paint()
          ..color = const Color(0xFFDBB86A)
          ..strokeWidth = 1.2,
      );
    }

    final step = chart.width / candles.length;
    for (var i = 0; i < candles.length; i++) {
      final candle = candles[i];
      final x = chart.left + step * (i + 0.5);
      final up = candle.close >= candle.open;
      final color = up ? const Color(0xFF35C99A) : const Color(0xFFE46F78);
      final paint = Paint()
        ..color = color
        ..strokeWidth = 1.3;

      canvas.drawLine(
        Offset(x, yFor(candle.high)),
        Offset(x, yFor(candle.low)),
        paint,
      );
      final openY = yFor(candle.open);
      final closeY = yFor(candle.close);
      final bodyTop = math.min(openY, closeY).toDouble();
      final bodyBottom = math.max(openY, closeY).toDouble();
      canvas.drawRect(
        Rect.fromLTRB(
          x - step * 0.28,
          bodyTop,
          x + step * 0.28,
          bodyBottom < bodyTop + 1 ? bodyTop + 1 : bodyBottom,
        ),
        Paint()..color = color,
      );
    }

    final last = candles.last;
    final lastY = yFor(last.close);
    canvas.drawLine(
      Offset(chart.left, lastY),
      Offset(chart.right, lastY),
      Paint()
        ..color = const Color(0xFF21C7B7)
        ..strokeWidth = 1,
    );
    final label = TextPainter(
      text: TextSpan(
        text: last.close.toStringAsFixed(4),
        style: const TextStyle(
          color: Color(0xFF21C7B7),
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    label.paint(
      canvas,
      Offset(
        chart.right - label.width - 2,
        (lastY - 13).clamp(chart.top, chart.bottom - 12).toDouble(),
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _MarketChartPainter oldDelegate) =>
      oldDelegate.offset != offset || oldDelegate.topicIndex != topicIndex;
}

class SafetyPage extends StatefulWidget {
  const SafetyPage({super.key});

  @override
  State<SafetyPage> createState() => _SafetyPageState();
}

class _SafetyPageState extends State<SafetyPage> {
  final Set<int> verifiedChecks = {};
  static const warnings = [
    ('Ganancias garantizadas', 'Ninguna inversión legítima puede asegurar ganancias. Las promesas de beneficios fijos o sin riesgo son una alerta.'),
    ('Presión para actuar rápido', 'Los mensajes que exigen actuar inmediatamente buscan impedir que verifiques la información.'),
    ('Solicitudes de claves', 'No compartas contraseñas, códigos de verificación ni claves privadas.'),
    ('Suplantación', 'Comprueba la identidad y la dirección de cualquier comunicación antes de confiar en ella.'),
    ('Préstamos y apalancamiento', 'Pedir dinero prestado para exponerse a activos volátiles puede amplificar las pérdidas.'),
    ('Información falsa', 'Contrasta las afirmaciones con fuentes independientes y revisa fechas, autores y evidencias.'),
  ];
  static const platformChecks = [
    ('Autorización y país', 'Comprueba en fuentes oficiales si la entidad está autorizada para ofrecer ese servicio en Nicaragua. Una licencia de otro país no significa automáticamente que pueda operar legalmente en todos los lugares.'),
    ('Protección de la cuenta', 'Revisa si ofrece autenticación multifactor, alertas de acceso, controles de sesión y procedimientos claros para recuperar una cuenta.'),
    ('Custodia y fondos', 'Investiga quién custodia los activos, cómo se protegen y qué riesgos existen si la empresa suspende operaciones o sufre un incidente.'),
    ('Comisiones y retiros', 'Lee las tarifas completas, límites, plazos, condiciones de retiro y posibles cargos adicionales antes de confiar en una publicidad.'),
    ('Transparencia y soporte', 'Busca identidad legal verificable, dirección, canales de soporte y explicaciones claras de sus condiciones y riesgos.'),
    ('Google Play y opiniones', 'Revisa el nombre del desarrollador, la fecha de actualización, permisos solicitados y reseñas recientes. Lee también las críticas: una nota alta o muchas descargas no demuestran que una app sea segura.'),
  ];

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('SEGURIDAD DIGITAL', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    const Text('Protege tu información', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
    const Text('Conocer los riesgos es más importante que perseguir promesas de beneficios.', style: TextStyle(color: muted)),
    const SizedBox(height: 12),
    ...warnings.map((item) => Card(color: panel, child: ListTile(
      leading: const Icon(Icons.warning_amber_rounded, color: Color(0xFFFFC66D)),
      title: Text(item.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(item.$2),
    ))),
    const SizedBox(height: 18),
    const Text('CÓMO EVALUAR UNA PLATAFORMA', style: TextStyle(color: teal, letterSpacing: 1.5, fontWeight: FontWeight.bold)),
    const SizedBox(height: 6),
    const Text('No existe una aplicación universalmente más segura. La disponibilidad, regulación y protección cambian según el país y pueden cambiar con el tiempo.', style: TextStyle(color: muted)),
    Card(
      color: const Color(0xFF302A1C),
      child: const Padding(
        padding: EdgeInsets.all(14),
        child: Text('No confundas popularidad con seguridad. Las calificaciones de Google Play son opiniones, pueden ser manipuladas y no sustituyen una verificación regulatoria o técnica.', style: TextStyle(color: Color(0xFFE8D7A8))),
      ),
    ),
    ...platformChecks.map((item) => Card(
      color: panel,
      child: ListTile(
        leading: const Icon(Icons.verified_user_outlined, color: teal),
        title: Text(item.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(item.$2),
      ),
    )),
    const SizedBox(height: 12),
    const Text('LISTA DE COMPROBACIÓN EDUCATIVA', style: TextStyle(color: teal, letterSpacing: 1.2, fontWeight: FontWeight.bold)),
    const Text('Marca un criterio únicamente cuando lo hayas comprobado en una fuente fiable. Si no puedes verificarlo, déjalo sin marcar.', style: TextStyle(color: muted)),
    Card(
      color: panel,
      child: Column(children: [
        ...[
          'Encontré el nombre legal de la entidad y verifiqué su autorización en una fuente oficial.',
          'Confirmé que la autorización cubre el servicio y el país correspondiente.',
          'Revisé qué empresa custodia los fondos y qué ocurre ante una interrupción.',
          'Leí las comisiones, límites y condiciones de retiro completas.',
          'Verifiqué el desarrollador, los permisos y la política de privacidad de la aplicación.',
          'Contrasté reseñas recientes y busqué quejas repetidas sin basarme solo en la puntuación.',
        ].asMap().entries.map((item) => CheckboxListTile(
          value: verifiedChecks.contains(item.key),
          onChanged: (value) => setState(() {
            if (value ?? false) {
              verifiedChecks.add(item.key);
            } else {
              verifiedChecks.remove(item.key);
            }
          }),
          activeColor: teal,
          title: Text(item.value, style: const TextStyle(fontSize: 13)),
          controlAffinity: ListTileControlAffinity.leading,
        )),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${verifiedChecks.length} de 6 criterios revisados', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: verifiedChecks.length / 6, color: teal, backgroundColor: navy),
            const SizedBox(height: 8),
            const Text('Este avance solo registra lo que has revisado. No es una puntuación de seguridad, no certifica una plataforma y no garantiza que una entidad sea legítima.', style: TextStyle(color: muted, fontSize: 12)),
          ]),
        ),
      ]),
    ),
    const _Notice(text: 'Esta guía es educativa y no clasifica ni recomienda aplicaciones para operar. No contiene una lista en tiempo real: verifica siempre la información en fuentes oficiales antes de confiar en una entidad.'),
    const SizedBox(height: 12),
    const Text('DICCIONARIO', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
    ...glossary.entries.map((item) => Card(color: panel, child: ListTile(title: Text(item.key), subtitle: Text(item.value)))),
  ]);
}

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key, required this.completed, required this.onReset});
  final Set<String> completed;
  final VoidCallback onReset;
  @override
  Widget build(BuildContext context) {
    final total = modules.fold<int>(0, (sum, module) => sum + module.lessons.length);
    return ListView(padding: const EdgeInsets.all(18), children: [
      const Text('MI PROGRESO', style: TextStyle(color: teal, letterSpacing: 2, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Tu avance académico', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      Card(color: panel, child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(completed.length.toString() + ' / ' + total.toString() + ' lecciones', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        LinearProgressIndicator(value: total == 0 ? 0 : completed.length / total, color: teal, backgroundColor: navy),
        const SizedBox(height: 8),
        const Text('El progreso se guarda localmente.', style: TextStyle(color: muted)),
      ]))),
      ...modules.asMap().entries.map((item) {
        final count = item.value.lessons.asMap().keys.where((i) => completed.contains(item.key.toString() + '_' + i.toString())).length;
        return Card(color: panel, child: ListTile(title: Text(item.value.title), subtitle: Text(count.toString() + ' de ' + item.value.lessons.length.toString() + ' temas completados')));
      }),
      TextButton.icon(onPressed: onReset, icon: const Icon(Icons.restart_alt), label: const Text('Reiniciar progreso')),
      const _Notice(text: 'Marcar un tema indica que lo estudiaste; no sustituye una evaluación de comprensión.'),
    ]);
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int questionIndex = 0;
  int score = 0;
  int? selected;
  bool answered = false;
  bool finished = false;

  void _answer(int index) {
    if (answered) return;
    setState(() {
      selected = index;
      answered = true;
      if (index == quizQuestions[questionIndex].correct) score++;
    });
  }

  void _next() {
    if (questionIndex == quizQuestions.length - 1) {
      setState(() => finished = true);
    } else {
      setState(() {
        questionIndex++;
        selected = null;
        answered = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      final passed = score >= (quizQuestions.length * 0.7).ceil();
      return Scaffold(
        appBar: AppBar(title: const Text('Resultado de evaluación')),
        body: Center(child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(passed ? Icons.verified_outlined : Icons.menu_book_outlined, color: teal, size: 58),
            const SizedBox(height: 14),
            Text(score.toString() + ' / ' + quizQuestions.length.toString(), style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(passed ? 'Buen trabajo: comprendiste los conceptos principales.' : 'Repasa los temas y vuelve a intentarlo.', textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: () => setState(() {
              questionIndex = 0; score = 0; selected = null; answered = false; finished = false;
            }), child: const Text('Repetir evaluación')),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Volver a la academia')),
          ]),
        )),
      );
    }

    final question = quizQuestions[questionIndex];
    return Scaffold(
      appBar: AppBar(title: const Text('Evaluación de conocimientos')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text('Pregunta ' + (questionIndex + 1).toString() + ' de ' + quizQuestions.length.toString(), style: const TextStyle(color: teal, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        LinearProgressIndicator(value: (questionIndex + 1) / quizQuestions.length, color: teal, backgroundColor: panel),
        const SizedBox(height: 22),
        Text(question.prompt, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ...question.options.asMap().entries.map((option) {
          final isCorrect = option.key == question.correct;
          final isSelected = option.key == selected;
          return Card(
            color: answered && isCorrect ? const Color(0xFF173C35) : panel,
            child: ListTile(
              onTap: answered ? null : () => _answer(option.key),
              leading: Icon(
                answered && isCorrect ? Icons.check_circle : isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: answered && isCorrect ? teal : muted,
              ),
              title: Text(option.value),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 10),
          Card(color: panel, child: Padding(padding: const EdgeInsets.all(14), child: Text(
            (selected == question.correct ? 'Respuesta correcta. ' : 'Respuesta incorrecta. ') + question.explanation,
          ))),
          const SizedBox(height: 12),
          FilledButton(onPressed: _next, child: Text(questionIndex == quizQuestions.length - 1 ? 'Ver resultado' : 'Siguiente pregunta')),
        ],
      ]),
    );
  }
}


class DemoTradingSimulatorPage extends StatefulWidget {
  const DemoTradingSimulatorPage({
    super.key,
    required this.topics,
    required this.scenarios,
  });

  final List<_MarketTopic> topics;
  final List<_PracticeScenario> scenarios;

  @override
  State<DemoTradingSimulatorPage> createState() => _DemoTradingSimulatorPageState();
}

class _DemoTradingSimulatorPageState extends State<DemoTradingSimulatorPage> {
  static const double _initialBalance = 1000000.0;
  static const int _visibleCount = 72;
  final List<_Candle> _candles = [];
  final TextEditingController _reasonController = TextEditingController();
  Timer? _timer;
  bool _playing = false;
  int _candleNumber = 0;
  int _quantity = 1000;
  double _cash = _initialBalance;
  double _openUnits = 0;
  double _averageEntry = 0;
  String _feedback = 'Observa el gráfico y registra tu hipótesis antes de realizar una operación ficticia.';
  String _feedbackTitle = 'Evaluador pedagógico';
  String _lastAction = 'Sin operaciones todavía';
  final List<String> _history = [];

  double get _price => _candles.isEmpty ? 1.0800 : _candles.last.close;
  double get _equity => _cash + _openUnits * _price;

  @override
  void initState() {
    super.initState();
    var previous = 1.0800;
    for (var i = 0; i < _visibleCount; i++) {
      final candle = _nextCandle(previous, i);
      _candles.add(candle);
      previous = candle.close;
    }
    _candleNumber = _visibleCount;
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  _Candle _nextCandle(double previousClose, int index) {
    final random = math.Random(7411 + index * 7919);
    final cycle = math.sin(index / 17.0) * 0.00011;
    final volatility = 0.00016 + 0.00028 * (0.5 + 0.5 * math.sin(index / 8.0));
    final open = previousClose;
    final impulse = random.nextDouble() < 0.065
        ? (random.nextDouble() - 0.5) * volatility * 4.5
        : 0.0;
    final movement = cycle + (random.nextDouble() - 0.5) * volatility * 2.6 + impulse;
    final close = (open + movement).clamp(0.5, 2.0).toDouble();
    final high = (math.max(open, close) + random.nextDouble() * volatility).toDouble();
    final low = (math.min(open, close) - random.nextDouble() * volatility).toDouble();
    return _Candle(open, high, low, close);
  }

  void _appendCandle() {
    final next = _nextCandle(_candles.last.close, _candleNumber);
    setState(() {
      _candles.add(next);
      _candleNumber++;
      if (_candles.length > _visibleCount) _candles.removeAt(0);
    });
  }

  void _togglePlayback() {
    if (_playing) {
      _timer?.cancel();
      setState(() => _playing = false);
      return;
    }
    setState(() => _playing = true);
    _timer = Timer.periodic(const Duration(milliseconds: 700), (_) {
      if (mounted) _appendCandle();
    });
  }

  String _formatMoney(double value) {
    final negative = value < 0;
    final parts = value.abs().toStringAsFixed(2).split('.');
    final whole = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
    return '${negative ? '-' : ''}$whole.${parts[1]} USD';
  }

  String _evaluate(String action, double price, double quantity) {
    final reason = _reasonController.text.trim();
    final recent = _candles.length >= 12
        ? _candles.sublist(_candles.length - 12)
        : _candles;
    final first = recent.first.open;
    final delta = price - first;
    final hasDirection = delta.abs() > 0.00001;
    final direction = !hasDirection
        ? 'El tramo reciente no presenta un cambio neto suficiente para describir una dirección.'
        : delta > 0
            ? 'El tramo reciente terminó por encima de su apertura.'
            : 'El tramo reciente terminó por debajo de su apertura.';
    final alignment = !hasDirection
        ? 'No hay una dirección neta clara con la cual comparar esta acción ficticia.'
        : action == 'Compra'
            ? 'La acción ficticia se realizó después de un tramo con cambio neto positivo; esa coincidencia no demuestra que sea adecuada ni que el movimiento continúe.'
            : 'La acción ficticia se realizó después de un tramo con cambio neto negativo; esa coincidencia no demuestra que sea adecuada ni que el movimiento continúe.';
    final highs = recent.map((c) => c.high).reduce((a, b) => a > b ? a : b);
    final lows = recent.map((c) => c.low).reduce((a, b) => a < b ? a : b);
    final range = highs - lows;
    final relativePosition = range <= 0.0000001
        ? 0.5
        : ((price - lows) / range).clamp(0.0, 1.0);
    final location = relativePosition <= 0.30
        ? 'La ubicación está en la parte baja del rango de 12 velas.'
        : relativePosition >= 0.70
            ? 'La ubicación está en la parte alta del rango de 12 velas.'
            : 'La ubicación está en la zona intermedia del rango de 12 velas.';
    final locationCaveat = action == 'Compra' && relativePosition >= 0.70
        ? 'Pregunta de revisión: ¿qué evidencia evita confundir una ubicación alta con una continuación garantizada?'
        : action == 'Venta' && relativePosition <= 0.30
            ? 'Pregunta de revisión: ¿qué evidencia evita confundir una ubicación baja con una caída garantizada?'
            : 'Comprueba si la ubicación aporta contexto o si solo describes dónde quedó el último precio.';
    if (reason.isEmpty) {
      return '$action ficticia de $quantity unidades a ${price.toStringAsFixed(5)}. $direction $location $locationCaveat El rango observado fue ${range.toStringAsFixed(5)}. No escribiste una hipótesis: sin una razón verificable no se puede evaluar su fundamento. Registra qué observaste, qué contradice tu lectura y qué dato podría invalidarla.';
    }
    final normalized = reason.toLowerCase();
    final evidenceTerms = [
      'máximo', 'mínimo', 'rango', 'vela', 'apertura', 'cierre',
      'soporte', 'resistencia', 'rechazo', 'ruptura', 'volumen'
    ];
    final counterEvidenceTerms = [
      'contrad', 'invalid', 'falsa', 'si rompe',
      'si pierde', 'si supera', 'no confirma', 'en contra'
    ];
    final riskTerms = [
      'riesgo', 'pérdida', 'perdida', 'volatilidad',
      'incertidumbre', 'limitación', 'limitacion'
    ];
    bool hasUnnegatedTerm(List<String> terms) {
      for (final term in terms) {
        var index = normalized.indexOf(term);
        while (index >= 0) {
          final start = math.max(0, index - 28).toInt();
          final prefix = normalized.substring(start, index);
          final negated = RegExp(
            r'\b(no|nunca|tampoco|sin|falta|carece de)\s+(?:hay|existe|es|se observa|se aprecia|presenta|demuestra|indica|sugiere)?\s*
    final evidenceReview = !hasEvidence
        ? 'Tu motivo no identifica una observación concreta: menciona máximos, mínimos, cierres, rango o volumen y el intervalo observado.'
        : considersCounterEvidence
            ? 'Incluiste una posible contradicción; comprueba qué observación invalidaría tu hipótesis.'
            : 'Identificaste elementos del gráfico, pero falta explicar qué dato podría contradecir o invalidar tu hipótesis.';
    final riskReview = considersRisk
        ? 'También reconociste una fuente de riesgo o incertidumbre.'
        : 'Añade una limitación o fuente de incertidumbre; reconocerla forma parte del análisis.';
    return '$action ficticia de $quantity unidades a ${price.toStringAsFixed(5)}. $direction $location $alignment $locationCaveat El rango de las últimas 12 velas fue ${range.toStringAsFixed(5)}. $evidenceReview $riskReview Ninguna coincidencia con datos pasados demuestra que la decisión sea correcta ni predice el siguiente movimiento.';
  }

  Widget _buildZoneAnalysis() {
    final sample = _candles.length > 20
        ? _candles.sublist(_candles.length - 20)
        : _candles;
    final highest = sample.map((c) => c.high).reduce((a, b) => a > b ? a : b);
    final lowest = sample.map((c) => c.low).reduce((a, b) => a < b ? a : b);
    final span = math.max(highest - lowest, 0.0000001);
    final relativePosition = ((_price - lowest) / span).clamp(0.0, 1.0);
    final String zone;
    final String explanation;
    if (relativePosition <= 0.30) {
      zone = 'PARTE BAJA DEL RANGO OBSERVADO';
      explanation = 'El último valor está cerca del mínimo de estas 20 velas. Es una ubicación relativa, no una señal de compra: podría existir soporte, pero también una ruptura o datos insuficientes. Estudia si hubo varios rechazos, cuánto duraron y qué observaciones contradicen esa hipótesis.';
    } else if (relativePosition >= 0.70) {
      zone = 'PARTE ALTA DEL RANGO OBSERVADO';
      explanation = 'El último valor está cerca del máximo de estas 20 velas. Eso no demuestra resistencia ni constituye una señal de venta: podría haber continuidad, una falsa ruptura o un cambio de contexto. Compara máximos, cierres y retrocesos antes de formular una explicación.';
    } else {
      zone = 'ZONA INTERMEDIA DEL RANGO';
      explanation = 'El último valor está dentro de la parte central del rango reciente. No hay una referencia extrema clara en esta muestra. El ejercicio consiste en reconocer que puede faltar evidencia y que esperar para observar más datos es una conclusión válida.';
    }
    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('LECTURA DEL CONTEXTO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9)),
            const SizedBox(height: 4),
            Text(zone, style: const TextStyle(color: Color(0xFFE4BD72), fontWeight: FontWeight.bold, fontSize: 10)),
            const SizedBox(height: 4),
            Text(explanation, style: const TextStyle(color: muted, fontSize: 9, height: 1.35)),
            const SizedBox(height: 4),
            const Text('Solo describe datos ficticios de la muestra; no recomienda comprar ni vender.', style: TextStyle(color: muted, fontSize: 8, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }

  Widget _buildChartConsistency() {
    final reason = _reasonController.text.trim().toLowerCase();
    final recent = _candles.length > 5
        ? _candles.sublist(_candles.length - 5)
        : _candles;
    final first = recent.first.open;
    final last = recent.last.close;
    final delta = last - first;
    final bullish = ['alcista', 'al alza', 'sube', 'subiendo', 'aumenta'];
    final bearish = ['bajista', 'a la baja', 'cae', 'baja', 'bajando', 'disminuye'];
    final saysBullish = bullish.any(reason.contains) &&
        !reason.contains('no es alcista') &&
        !reason.contains('no sube');
    final saysBearish = bearish.any(reason.contains) &&
        !reason.contains('no es bajista') &&
        !reason.contains('no baja');
    String status;
    String detail;
    Color statusColor;
    if (reason.isEmpty || (!saysBullish && !saysBearish)) {
      status = 'SIN AFIRMACIÓN DIRECCIONAL COMPROBABLE';
      detail = 'No se detectó una afirmación direccional concreta. Esto no resta puntos: también es válido describir datos sin concluir.';
      statusColor = muted;
    } else if (saysBullish && saysBearish) {
      status = 'AFIRMACIÓN AMBIGUA';
      detail = 'El texto contiene afirmaciones alcistas y bajistas. Aclara qué tramo estás describiendo.';
      statusColor = const Color(0xFFE4BD72);
    } else if (delta.abs() <= 0.00001) {
      status = 'NO SE PUEDE COMPROBAR';
      detail = 'El cambio neto de las últimas cinco velas es demasiado pequeño para clasificarlo.';
      statusColor = const Color(0xFFE4BD72);
    } else {
      final chartIsBullish = delta > 0;
      final agrees = chartIsBullish == saysBullish;
      status = agrees
          ? 'COINCIDE CON EL TRAMO OBSERVADO'
          : 'CONTRADICE EL TRAMO OBSERVADO';
      detail = 'Comparación de cambio neto: apertura inicial '
          '${first.toStringAsFixed(5)}, cierre final '
          '${last.toStringAsFixed(5)}, diferencia '
          '${delta.toStringAsFixed(5)}. Tu texto describe el tramo como '
          '${saysBullish ? 'alcista.' : 'bajista.'} Esta comprobación no verifica el color de cada vela individual.';
      statusColor = agrees ? teal : const Color(0xFFE46F78);
    }
    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('COHERENCIA CON EL GRÁFICO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9)),
            const SizedBox(height: 4),
            Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 10)),
            const SizedBox(height: 4),
            Text(detail, style: const TextStyle(color: muted, fontSize: 10, height: 1.35)),
            const SizedBox(height: 4),
            const Text('Comprobación educativa con datos ficticios; no es una señal ni una predicción.', style: TextStyle(color: muted, fontSize: 8)),
          ],
        ),
      ),
    );
  }

  Widget _buildReasoningRubric() {
    final reason = _reasonController.text.trim().toLowerCase();

    bool hasUnnegatedTerm(List<String> terms) {
      for (final term in terms) {
        var index = reason.indexOf(term);
        while (index >= 0) {
          final start = math.max(0, index - 28).toInt();
          final prefix = reason.substring(start, index);
          final negated = RegExp(
            r'\b(no|nunca|tampoco|sin|falta|carece de)\s+(?:hay|existe|es|se observa|se aprecia|presenta|demuestra|indica|sugiere)?\s*,
          ).hasMatch(prefix);
          if (!negated) return true;
          index = reason.indexOf(term, index + term.length);
        }
      }
      return false;
    }

    bool containsAny(List<String> terms) => terms.any(reason.contains);
    final hasObservation = hasUnnegatedTerm([
      'máximo', 'mínimo', 'rango', 'vela', 'apertura', 'cierre',
      'soporte', 'resistencia', 'volumen',
    ]);
    final hasInterpretation = hasUnnegatedTerm([
      'porque', 'por qué', 'debido', 'indica', 'sugiere',
      'muestra que', 'compar', 'contexto', 'dirección', 'direccional',
    ]);
    final hasCounterEvidence = hasUnnegatedTerm([
      'contrad', 'invalid', 'si rompe', 'si pierde', 'si supera',
      'falsa', 'en contra',
    ]) || containsAny([
      'no confirma', 'no se sostiene', 'no hay evidencia',
      'no se puede confirmar',
    ]);
    final hasRisk = hasUnnegatedTerm([
      'riesgo', 'pérdida', 'perdida', 'volatilidad', 'incertidumbre',
      'limitación', 'limitacion', 'puede fallar',
    ]);
    final hasPrudence = hasUnnegatedTerm([
      'esperar', 'no actuar', 'confirmación', 'confirmacion',
      'podría invalidarse', 'podria invalidarse',
    ]) || containsAny([
      'no hay datos', 'falta evidencia', 'no se puede concluir',
      'no se puede comprobar', 'datos insuficientes',
    ]);

    final criteria = <Map<String, Object>>[
      {
        'title': 'Evidencia observable',
        'score': hasObservation ? 2 : 0,
        'detail': hasObservation
            ? 'Mencionaste elementos que pueden comprobarse en el gráfico.'
            : 'Describe un dato concreto: máximo, mínimo, cierre, rango o volumen.',
      },
      {
        'title': 'Interpretación razonada',
        'score': hasInterpretation ? 2 : 0,
        'detail': hasInterpretation
            ? 'Relacionaste la observación con una explicación.'
            : 'Explica qué significa el dato y por qué importa; no basta con decir que sube o baja.',
      },
      {
        'title': 'Contradicción e invalidación',
        'score': hasCounterEvidence ? 2 : 0,
        'detail': hasCounterEvidence
            ? 'Incluiste una condición que podría contradecir tu hipótesis.'
            : 'Añade qué observación demostraría que tu hipótesis no se sostiene.',
      },
      {
        'title': 'Riesgo e incertidumbre',
        'score': hasRisk ? 2 : 0,
        'detail': hasRisk
            ? 'Reconociste que el escenario tiene límites o puede salir distinto.'
            : 'Identifica al menos un riesgo, una limitación o una fuente de incertidumbre.',
      },
      {
        'title': 'Conclusión prudente',
        'score': hasPrudence ? 2 : 0,
        'detail': hasPrudence
            ? 'Reconociste que esperar o pedir más evidencia también es válido.'
            : 'Indica qué confirmación falta o cuándo sería mejor no concluir todavía.',
      },
    ];
    final total = criteria.fold<int>(
      0,
      (sum, item) => sum + (item['score'] as int),
    );

    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'RÚBRICA DE RAZONAMIENTO',
                    style: TextStyle(
                      color: teal,
                      fontWeight: FontWeight.bold,
                      fontSize: 9,
                    ),
                  ),
                ),
                Text(
                  '${total}/10 puntos',
                  style: const TextStyle(
                    color: Color(0xFFE4BD72),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: total / 10,
                minHeight: 5,
                backgroundColor: navy,
                valueColor: const AlwaysStoppedAnimation<Color>(teal),
              ),
            ),
            const SizedBox(height: 7),
            for (final item in criteria) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    (item['score'] as int) > 0
                        ? Icons.check_circle_outline
                        : Icons.radio_button_unchecked,
                    color: (item['score'] as int) > 0 ? teal : muted,
                    size: 13,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item['title']} · ${item['score']}/2',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 9,
                          ),
                        ),
                        Text(
                          item['detail'] as String,
                          style: const TextStyle(
                            color: muted,
                            fontSize: 8,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
            ],
            const Text(
              'La puntuación mide la calidad de tu explicación, no si acertaste el movimiento posterior. Todos los datos son ficticios.',
              style: TextStyle(
                color: muted,
                fontSize: 8,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'La detección usa palabras clave como pistas: comprueba siempre que tu explicación realmente justifique cada criterio.',
              style: TextStyle(color: muted, fontSize: 8),
            ),
          ],
        ),
      ),
    );
  }

  void _buy() {
    final cost = _quantity * _price;
    if (cost > _cash) {
      setState(() {
        _feedbackTitle = 'Operación no realizada';
        _feedback = 'El importe ficticio supera el saldo disponible de la cuenta demo. Reduce la cantidad para que el ejercicio respete el límite del balance.';
      });
      return;
    }
    final oldUnits = _openUnits;
    final totalUnits = oldUnits + _quantity;
    final entry = oldUnits == 0
        ? _price
        : ((_averageEntry * oldUnits) + (_price * _quantity)) / totalUnits;
    final explanation = _evaluate('Compra', _price, _quantity.toDouble());
    setState(() {
      _cash -= cost;
      _averageEntry = entry;
      _openUnits = totalUnits;
      _lastAction = 'Compra simulada · $_quantity unidades';
      _history.add(_lastAction + ' · ' + _price.toStringAsFixed(5));
      _feedbackTitle = 'Evaluación de la compra';
      _feedback = explanation;
    });
  }

  void _sell() {
    if (_openUnits <= 0) return;
    final quantity = math.min(_quantity.toDouble(), _openUnits).toDouble();
    final proceeds = quantity * _price;
    final explanation = _evaluate('Venta', _price, quantity);
    setState(() {
      _cash += proceeds;
      _openUnits -= quantity;
      if (_openUnits <= 0.0000001) {
        _openUnits = 0;
        _averageEntry = 0;
      }
      _lastAction = 'Venta simulada · ${quantity.toStringAsFixed(0)} unidades';
      _history.add(_lastAction + ' · ' + _price.toStringAsFixed(5));
      _feedbackTitle = 'Evaluación de la venta';
      _feedback = explanation;
    });
  }

  void _resetAccount() {
    setState(() {
      _cash = _initialBalance;
      _openUnits = 0;
      _averageEntry = 0;
      _quantity = 1000;
      _lastAction = 'Cuenta demo reiniciada';
      _history.clear();
      _feedbackTitle = 'Cuenta restablecida';
      _feedback = 'El saldo ficticio volvió a 1,000,000 USD y se cerró la posición de práctica. El historial de esta sesión se reinició.';
      _reasonController.clear();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _reasonController.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = _price;
    return Scaffold(
      backgroundColor: navy,
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 8, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      IconButton(
                        tooltip: 'Salir del simulador',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const Expanded(child: Text('EDUTRADING · SIMULADOR DEMO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1.0))),
                      TextButton.icon(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (_) => _SimulatorGuideDialog(
                            topics: widget.topics,
                            scenarios: widget.scenarios,
                          ),
                        ),
                        icon: const Icon(Icons.school_outlined, size: 16),
                        label: const Text('TUTORIAL COMPLETO', style: TextStyle(fontSize: 10)),
                      ),
                    ]),
                    Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(current.toStringAsFixed(5), style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
                      const SizedBox(width: 10),
                      Text('Vela #$_candleNumber', style: const TextStyle(color: teal, fontSize: 11)),
                      const Spacer(),
                      Text(_playing ? 'EN MOVIMIENTO' : 'EN PAUSA', style: TextStyle(color: _playing ? teal : muted, fontSize: 10, fontWeight: FontWeight.bold)),
                    ]),
                    const SizedBox(height: 4),
                    const Text('OHLC sintético · cada vela representa un intervalo ficticio', style: TextStyle(color: muted, fontSize: 10)),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.all(6),
                        child: CustomPaint(
                          painter: _DemoChartPainter(List<_Candle>.unmodifiable(_candles)),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      Expanded(child: OutlinedButton.icon(
                        onPressed: _togglePlayback,
                        icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
                        label: Text(_playing ? 'Pausar' : 'Iniciar movimiento'),
                      )),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(onPressed: _appendCandle, icon: const Icon(Icons.skip_next), label: const Text('Siguiente vela')),
                    ]),
                  ],
                ),
              ),
            ),
            Container(width: 1, color: const Color(0xFF334155)),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 12, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Expanded(child: Text('CUENTA DEMO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1))),
                      IconButton(
                        tooltip: 'Reiniciar cuenta demo',
                        onPressed: _resetAccount,
                        icon: const Icon(Icons.restart_alt, color: muted, size: 20),
                      ),
                    ]),
                    Text(_formatMoney(_cash), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
                    const Text('Saldo disponible', style: TextStyle(color: muted, fontSize: 10)),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(child: _accountMetric('Patrimonio', _formatMoney(_equity))),
                      const SizedBox(width: 8),
                      Expanded(child: _accountMetric('P/L total', _formatMoney(_equity - _initialBalance))),
                    ]),
                    const SizedBox(height: 8),
                    Row(children: [
                      const Text('Cantidad', style: TextStyle(color: muted, fontSize: 11)),
                      const Spacer(),
                      DropdownButton<int>(
                        value: _quantity,
                        dropdownColor: panel,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                        items: const [1000, 2500, 5000, 10000].map((v) => DropdownMenuItem(value: v, child: Text('$v'))).toList(),
                        onChanged: (v) => setState(() => _quantity = v ?? 1000),
                      ),
                    ]),
                    Row(children: [
                      Expanded(child: FilledButton(
                        onPressed: _buy,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF168C69), padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: const Text('COMPRAR'),
                      )),
                      const SizedBox(width: 8),
                      Expanded(child: FilledButton(
                        onPressed: _openUnits > 0 ? _sell : null,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFFB84C59), padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: const Text('VENDER'),
                      )),
                    ]),
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          Text('Posición abierta: ${_openUnits.toStringAsFixed(0)} unidades', style: const TextStyle(color: muted, fontSize: 10)),
                          const SizedBox(height: 4),
                          Text(_lastAction, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10)),
                          if (_history.isNotEmpty) Text('HISTORIAL · ${_history.reversed.take(2).join(' | ')}', maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 8)),
                          const SizedBox(height: 5),
                          const Text('¿POR QUÉ REALIZAS ESTA OPERACIÓN?', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9)),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _reasonController,
                            maxLines: 2,
                            minLines: 2,
                            style: const TextStyle(fontSize: 11, color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Describe qué dato del gráfico observaste...',
                              hintStyle: const TextStyle(color: muted, fontSize: 10),
                              filled: true,
                              fillColor: panel,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.all(7),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(_feedbackTitle, style: const TextStyle(color: Color(0xFFE4BD72), fontWeight: FontWeight.bold, fontSize: 10)),
                          const SizedBox(height: 3),
                          Text(_feedback, style: const TextStyle(color: muted, fontSize: 10, height: 1.3)),
                          _buildZoneAnalysis(),
                          _buildChartConsistency(),
                          _buildReasoningRubric(),
                          const SizedBox(height: 6),
                          const Text('Datos ficticios. Modelo simplificado: no incluye volumen, diferencial, comisiones ni deslizamiento. Sin conexión a mercados o brokers.', style: TextStyle(color: muted, fontSize: 8)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _accountMetric(String label, String value) => Container(
    padding: const EdgeInsets.all(7),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(8)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: muted, fontSize: 9)),
      const SizedBox(height: 3),
      Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
    ]),
  );
}



class _SimulatorGuideDialog extends StatelessWidget {
  const _SimulatorGuideDialog({
    required this.topics,
    required this.scenarios,
  });

  final List<_MarketTopic> topics;
  final List<_PracticeScenario> scenarios;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return Dialog(
      backgroundColor: navy,
      insetPadding: const EdgeInsets.all(14),
      child: SizedBox(
        width: screen.width * 0.96,
        height: screen.height * 0.92,
        child: DefaultTabController(
          length: 4,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 8, 4),
                child: Row(children: [
                  const Icon(Icons.school_outlined, color: teal),
                  const SizedBox(width: 9),
                  const Expanded(child: Text('CENTRO DE APRENDIZAJE DEL SIMULADOR', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 13))),
                  IconButton(
                    tooltip: 'Cerrar tutorial',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ]),
              ),
              TabBar(
                isScrollable: true,
                tabs: [
                  const Tab(text: 'Cómo funciona'),
                  Tab(text: 'Temas del laboratorio · ${topics.length}'),
                  Tab(text: 'Escenarios prácticos · ${scenarios.length}'),
                  const Tab(text: 'Zonas y razonamiento'),
                ],
              ),
              Expanded(
                child: TabBarView(children: [
                  _buildOverview(),
                  _buildTopics(),
                  _buildScenarios(),
                  _buildZoneLessons(),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverview() => ListView(
    padding: const EdgeInsets.all(14),
    children: const [
      Text('Aprende usando el mismo entorno donde practicas', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('Este recorrido explica cada zona del terminal. Los valores, precios y resultados son inventados para practicar lectura de datos y razonamiento; no representan un mercado real.', style: TextStyle(color: muted, height: 1.4)),
      SizedBox(height: 12),
      _GuideCard(title: '1. Gráfico de velas', body: 'Cada vela representa un intervalo ficticio. El cuerpo une apertura y cierre; la mecha superior marca el máximo y la inferior el mínimo. Una vela verde cierra por encima de su apertura; una roja, por debajo. El color no predice la vela siguiente.'),
      _GuideCard(title: '2. Precio y escala', body: 'El número grande muestra el último cierre generado. La escala vertical permite comparar niveles y la secuencia horizontal conserva las velas recientes. La ventana avanza continuamente y mantiene visibles las últimas 72 velas.'),
      _GuideCard(title: '3. Movimiento del mercado simulado', body: 'Iniciar movimiento agrega velas automáticamente; Pausar detiene el reloj y Siguiente vela avanza una sola vez. La serie sintética alterna variaciones, rangos y cambios de volatilidad. No descarga cotizaciones externas.'),
      _GuideCard(title: '4. Cuenta demo', body: 'Comienzas con 1,000,000 USD ficticios. Saldo disponible es el efectivo restante; patrimonio suma el efectivo y el valor actual de la posición abierta. P/L total compara el patrimonio con el capital inicial.'),
      _GuideCard(title: '5. Cantidad', body: 'El selector define cuántas unidades ficticias se usan en cada acción. El simulador comprueba que el importe no supere el saldo disponible. La cantidad es una variable del ejercicio, no una recomendación de tamaño.'),
      _GuideCard(title: '6. Comprar y vender', body: 'COMPRAR abre o aumenta una posición larga de práctica al último precio sintético. VENDER reduce o cierra esa posición; no permite abrir posiciones cortas. El efectivo y el patrimonio se actualizan con el movimiento simulado.'),
      _GuideCard(title: '7. Posición e historial', body: 'La posición abierta indica las unidades que continúan en el ejercicio. El historial registra las últimas acciones y el precio simulado asociado. Reiniciar cuenta restablece el capital y elimina la posición e historial de esta sesión.'),
      _GuideCard(title: '8. Evaluador pedagógico', body: 'Antes de actuar, escribe qué observaste y por qué. El evaluador contrasta tu explicación con el tramo reciente, identifica si coincide con la dirección observada y señala cuando faltan evidencias. Coincidir con el movimiento reciente no significa que una decisión sea correcta ni garantiza continuidad.'),
      _GuideCard(title: '9. Práctica y revisión', body: 'Usa los temas y escenarios de las otras pestañas para aprender conceptos, responder preguntas y revisar explicaciones. Describe datos, periodo, límites de la muestra y qué evidencia podría contradecir tu interpretación.'),
      _GuideCard(title: '10. Límites del entorno', body: 'No hay conexión con brokers, cuentas bancarias, órdenes reales, apalancamiento ni cotizaciones en vivo. El modelo tampoco calcula volumen, diferencial entre cotizaciones, comisiones, deslizamiento ni profundidad. El patrimonio y el P/L son resultados de un ejercicio simplificado, no una representación completa de ejecución o rendimientos reales.'),
    ],
  );

  Widget _buildZoneLessons() => ListView(
    padding: const EdgeInsets.all(14),
    children: const [
      Text('No existen puntos universales de compra o venta', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('Esta guía enseña a interpretar escenarios ficticios, no a seguir señales. Una zona solo aporta contexto; nunca garantiza lo que ocurrirá después.', style: TextStyle(color: muted, height: 1.4)),
      SizedBox(height: 12),
      _GuideCard(title: '1. Parte baja: qué investigar', body: 'Compara mínimos anteriores, posibles rechazos y cierres posteriores. Se estudia porque permite describir dónde el precio encontró oposición en el pasado. No basta para concluir que sea una oportunidad: el nivel puede romperse y la muestra puede ser insuficiente.'),
      _GuideCard(title: '2. Parte alta: qué investigar', body: 'Compara máximos anteriores, retrocesos y cierres posteriores. Se estudia porque muestra dónde el avance encontró oposición en el pasado. No basta para concluir que el precio vaya a caer: puede superar el nivel o continuar moviéndose.'),
      _GuideCard(title: '3. Zona intermedia: por qué esperar', body: 'Cuando el valor está en medio de un rango, puede no existir una referencia clara. El estudiante debe explicar qué información falta y por qué una conclusión prudente puede ser no realizar ninguna acción ficticia.'),
      _GuideCard(title: '4. Confirmación y contradicción', body: 'Una hipótesis mejora cuando puede indicar qué observaciones la apoyarían y cuáles la invalidarían. Compara varios intervalos, revisa la calidad de los datos y evita seleccionar solo las velas que confirman una idea.'),
      _GuideCard(title: '5. Riesgo de falsas rupturas', body: 'Una salida breve de un rango seguida de un regreso puede parecer una ruptura y luego fallar. Analiza duración, cierres, continuidad y datos faltantes. Ningún criterio aislado elimina la incertidumbre.'),
      _GuideCard(title: '6. Por qué no comprar ni vender', body: 'No concluyas cuando el gráfico sea confuso, la volatilidad cambie bruscamente, falten datos, los costos hipotéticos no estén incluidos o la explicación dependa de una sola vela. Reconocer la falta de evidencia es una habilidad central.'),
      _GuideCard(title: '7. Explica siempre el porqué', body: 'En cada ejercicio registra: qué observaste, en qué intervalo, qué interpretación propones, qué evidencia la contradice y qué dato adicional necesitarías. El resultado posterior no convierte automáticamente una hipótesis en un buen razonamiento.'),
    ],
  );

  Widget _buildTopics() => ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: topics.length,
    itemBuilder: (context, index) {
      final topic = topics[index];
      return Card(
        color: panel,
        child: ExpansionTile(
          leading: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFF21483F),
            child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
          ),
          title: Text(topic.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          subtitle: Text(topic.explanation, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            Align(alignment: Alignment.centerLeft, child: Text(topic.explanation, style: const TextStyle(fontSize: 11, height: 1.4))),
            const SizedBox(height: 8),
            const Align(alignment: Alignment.centerLeft, child: Text('CÓMO ESTUDIARLO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9))),
            const SizedBox(height: 4),
            Align(alignment: Alignment.centerLeft, child: Text(topic.practice, style: const TextStyle(color: muted, fontSize: 11, height: 1.4))),
          ],
        ),
      );
    },
  );

  Widget _buildScenarios() => ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: scenarios.length,
    itemBuilder: (context, index) {
      final scenario = scenarios[index];
      return Card(
        color: panel,
        child: ExpansionTile(
          leading: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFF21483F),
            child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
          ),
          title: Text(scenario.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          subtitle: Text(scenario.prompt, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            Align(alignment: Alignment.centerLeft, child: Text(scenario.prompt, style: const TextStyle(fontSize: 11, height: 1.4))),
            const SizedBox(height: 7),
            ...List.generate(scenario.options.length, (optionIndex) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(
                  optionIndex == scenario.correct ? Icons.check_circle_outline : Icons.circle_outlined,
                  size: 14,
                  color: optionIndex == scenario.correct ? teal : muted,
                ),
                const SizedBox(width: 7),
                Expanded(child: Text(scenario.options[optionIndex], style: const TextStyle(fontSize: 10))),
              ]),
            )),
            const SizedBox(height: 5),
            Align(alignment: Alignment.centerLeft, child: Text('EXPLICACIÓN', style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9))),
            const SizedBox(height: 3),
            Align(alignment: Alignment.centerLeft, child: Text(scenario.explanation, style: const TextStyle(color: muted, fontSize: 11, height: 1.4))),
          ],
        ),
      );
    },
  );
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Card(
    color: panel,
    margin: const EdgeInsets.only(bottom: 8),
    child: Padding(
      padding: const EdgeInsets.all(11),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 5),
        Text(body, style: const TextStyle(fontSize: 11, height: 1.4)),
      ]),
    ),
  );
}

class _DemoChartPainter extends CustomPainter {
  const _DemoChartPainter(this.candles);
  final List<_Candle> candles;

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty || size.width < 20 || size.height < 20) return;
    const pad = 8.0;
    final minValue = candles.map((c) => c.low).reduce(math.min).toDouble();
    final maxValue = candles.map((c) => c.high).reduce(math.max).toDouble();
    final range = math.max(maxValue - minValue, 0.00001).toDouble();
    final scalePad = range * 0.12;
    final minY = minValue - scalePad;
    final maxY = maxValue + scalePad;
    final chart = Rect.fromLTWH(pad, pad, size.width - pad * 2, size.height - pad * 2);
    final grid = Paint()..color = const Color(0xFF304055)..strokeWidth = 0.7;
    for (var i = 0; i <= 4; i++) {
      final y = chart.top + chart.height * i / 4;
      canvas.drawLine(Offset(chart.left, y), Offset(chart.right, y), grid);
    }
    double yFor(double value) => chart.bottom - ((value - minY) / (maxY - minY)) * chart.height;
    final step = chart.width / candles.length;
    for (var i = 0; i < candles.length; i++) {
      final c = candles[i];
      final x = chart.left + step * (i + 0.5);
      final color = c.close >= c.open ? const Color(0xFF35C99A) : const Color(0xFFE46F78);
      final paint = Paint()..color = color..strokeWidth = 1.1;
      canvas.drawLine(Offset(x, yFor(c.high)), Offset(x, yFor(c.low)), paint);
      final top = math.min(yFor(c.open), yFor(c.close)).toDouble();
      final bottom = math.max(yFor(c.open), yFor(c.close)).toDouble();
      canvas.drawRect(Rect.fromLTRB(x - step * 0.3, top, x + step * 0.3, math.max(bottom, top + 1.2).toDouble()), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DemoChartPainter oldDelegate) => oldDelegate.candles != candles;
}

class _Notice extends StatelessWidget {
  const _Notice({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: const Color(0xFF302A1C), borderRadius: BorderRadius.circular(12)),
    child: Text(text, style: const TextStyle(color: Color(0xFFE8D7A8), fontSize: 12)),
  );
}
,
          ).hasMatch(prefix);
          if (!negated) return true;
          index = reason.indexOf(term, index + term.length);
        }
      }
      return false;
    }

    bool containsAny(List<String> terms) => terms.any(reason.contains);
    final hasObservation = hasUnnegatedTerm([
      'máximo', 'mínimo', 'rango', 'vela', 'apertura', 'cierre',
      'soporte', 'resistencia', 'volumen',
    ]);
    final hasInterpretation = hasUnnegatedTerm([
      'porque', 'por qué', 'debido', 'indica', 'sugiere',
      'muestra que', 'compar', 'contexto', 'dirección', 'direccional',
    ]);
    final hasCounterEvidence = hasUnnegatedTerm([
      'contrad', 'invalid', 'si rompe', 'si pierde', 'si supera',
      'falsa', 'en contra',
    ]) || containsAny([
      'no confirma', 'no se sostiene', 'no hay evidencia',
      'no se puede confirmar',
    ]);
    final hasRisk = hasUnnegatedTerm([
      'riesgo', 'pérdida', 'perdida', 'volatilidad', 'incertidumbre',
      'limitación', 'limitacion', 'puede fallar',
    ]);
    final hasPrudence = hasUnnegatedTerm([
      'esperar', 'no actuar', 'confirmación', 'confirmacion',
      'podría invalidarse', 'podria invalidarse',
    ]) || containsAny([
      'no hay datos', 'falta evidencia', 'no se puede concluir',
      'no se puede comprobar', 'datos insuficientes',
    ]);

    final criteria = <Map<String, Object>>[
      {
        'title': 'Evidencia observable',
        'score': hasObservation ? 2 : 0,
        'detail': hasObservation
            ? 'Mencionaste elementos que pueden comprobarse en el gráfico.'
            : 'Describe un dato concreto: máximo, mínimo, cierre, rango o volumen.',
      },
      {
        'title': 'Interpretación razonada',
        'score': hasInterpretation ? 2 : 0,
        'detail': hasInterpretation
            ? 'Relacionaste la observación con una explicación.'
            : 'Explica qué significa el dato y por qué importa; no basta con decir que sube o baja.',
      },
      {
        'title': 'Contradicción e invalidación',
        'score': hasCounterEvidence ? 2 : 0,
        'detail': hasCounterEvidence
            ? 'Incluiste una condición que podría contradecir tu hipótesis.'
            : 'Añade qué observación demostraría que tu hipótesis no se sostiene.',
      },
      {
        'title': 'Riesgo e incertidumbre',
        'score': hasRisk ? 2 : 0,
        'detail': hasRisk
            ? 'Reconociste que el escenario tiene límites o puede salir distinto.'
            : 'Identifica al menos un riesgo, una limitación o una fuente de incertidumbre.',
      },
      {
        'title': 'Conclusión prudente',
        'score': hasPrudence ? 2 : 0,
        'detail': hasPrudence
            ? 'Reconociste que esperar o pedir más evidencia también es válido.'
            : 'Indica qué confirmación falta o cuándo sería mejor no concluir todavía.',
      },
    ];
    final total = criteria.fold<int>(
      0,
      (sum, item) => sum + (item['score'] as int),
    );

    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'RÚBRICA DE RAZONAMIENTO',
                    style: TextStyle(
                      color: teal,
                      fontWeight: FontWeight.bold,
                      fontSize: 9,
                    ),
                  ),
                ),
                Text(
                  '${total}/10 puntos',
                  style: const TextStyle(
                    color: Color(0xFFE4BD72),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: total / 10,
                minHeight: 5,
                backgroundColor: navy,
                valueColor: const AlwaysStoppedAnimation<Color>(teal),
              ),
            ),
            const SizedBox(height: 7),
            for (final item in criteria) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    (item['score'] as int) > 0
                        ? Icons.check_circle_outline
                        : Icons.radio_button_unchecked,
                    color: (item['score'] as int) > 0 ? teal : muted,
                    size: 13,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item['title']} · ${item['score']}/2',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 9,
                          ),
                        ),
                        Text(
                          item['detail'] as String,
                          style: const TextStyle(
                            color: muted,
                            fontSize: 8,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
            ],
            const Text(
              'La puntuación mide la calidad de tu explicación, no si acertaste el movimiento posterior. Todos los datos son ficticios.',
              style: TextStyle(
                color: muted,
                fontSize: 8,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'La detección usa palabras clave como pistas: comprueba siempre que tu explicación realmente justifique cada criterio.',
              style: TextStyle(color: muted, fontSize: 8),
            ),
          ],
        ),
      ),
    );
  }

  void _buy() {
    final cost = _quantity * _price;
    if (cost > _cash) {
      setState(() {
        _feedbackTitle = 'Operación no realizada';
        _feedback = 'El importe ficticio supera el saldo disponible de la cuenta demo. Reduce la cantidad para que el ejercicio respete el límite del balance.';
      });
      return;
    }
    final oldUnits = _openUnits;
    final totalUnits = oldUnits + _quantity;
    final entry = oldUnits == 0
        ? _price
        : ((_averageEntry * oldUnits) + (_price * _quantity)) / totalUnits;
    final explanation = _evaluate('Compra', _price, _quantity.toDouble());
    setState(() {
      _cash -= cost;
      _averageEntry = entry;
      _openUnits = totalUnits;
      _lastAction = 'Compra simulada · $_quantity unidades';
      _history.add(_lastAction + ' · ' + _price.toStringAsFixed(5));
      _feedbackTitle = 'Evaluación de la compra';
      _feedback = explanation;
    });
  }

  void _sell() {
    if (_openUnits <= 0) return;
    final quantity = math.min(_quantity.toDouble(), _openUnits).toDouble();
    final proceeds = quantity * _price;
    final explanation = _evaluate('Venta', _price, quantity);
    setState(() {
      _cash += proceeds;
      _openUnits -= quantity;
      if (_openUnits <= 0.0000001) {
        _openUnits = 0;
        _averageEntry = 0;
      }
      _lastAction = 'Venta simulada · ${quantity.toStringAsFixed(0)} unidades';
      _history.add(_lastAction + ' · ' + _price.toStringAsFixed(5));
      _feedbackTitle = 'Evaluación de la venta';
      _feedback = explanation;
    });
  }

  void _resetAccount() {
    setState(() {
      _cash = _initialBalance;
      _openUnits = 0;
      _averageEntry = 0;
      _quantity = 1000;
      _lastAction = 'Cuenta demo reiniciada';
      _history.clear();
      _feedbackTitle = 'Cuenta restablecida';
      _feedback = 'El saldo ficticio volvió a 1,000,000 USD y se cerró la posición de práctica. El historial de esta sesión se reinició.';
      _reasonController.clear();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _reasonController.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = _price;
    return Scaffold(
      backgroundColor: navy,
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 8, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      IconButton(
                        tooltip: 'Salir del simulador',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const Expanded(child: Text('EDUTRADING · SIMULADOR DEMO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1.0))),
                      TextButton.icon(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (_) => _SimulatorGuideDialog(
                            topics: widget.topics,
                            scenarios: widget.scenarios,
                          ),
                        ),
                        icon: const Icon(Icons.school_outlined, size: 16),
                        label: const Text('TUTORIAL COMPLETO', style: TextStyle(fontSize: 10)),
                      ),
                    ]),
                    Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(current.toStringAsFixed(5), style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
                      const SizedBox(width: 10),
                      Text('Vela #$_candleNumber', style: const TextStyle(color: teal, fontSize: 11)),
                      const Spacer(),
                      Text(_playing ? 'EN MOVIMIENTO' : 'EN PAUSA', style: TextStyle(color: _playing ? teal : muted, fontSize: 10, fontWeight: FontWeight.bold)),
                    ]),
                    const SizedBox(height: 4),
                    const Text('OHLC sintético · cada vela representa un intervalo ficticio', style: TextStyle(color: muted, fontSize: 10)),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.all(6),
                        child: CustomPaint(
                          painter: _DemoChartPainter(List<_Candle>.unmodifiable(_candles)),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      Expanded(child: OutlinedButton.icon(
                        onPressed: _togglePlayback,
                        icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
                        label: Text(_playing ? 'Pausar' : 'Iniciar movimiento'),
                      )),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(onPressed: _appendCandle, icon: const Icon(Icons.skip_next), label: const Text('Siguiente vela')),
                    ]),
                  ],
                ),
              ),
            ),
            Container(width: 1, color: const Color(0xFF334155)),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 12, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Expanded(child: Text('CUENTA DEMO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1))),
                      IconButton(
                        tooltip: 'Reiniciar cuenta demo',
                        onPressed: _resetAccount,
                        icon: const Icon(Icons.restart_alt, color: muted, size: 20),
                      ),
                    ]),
                    Text(_formatMoney(_cash), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
                    const Text('Saldo disponible', style: TextStyle(color: muted, fontSize: 10)),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(child: _accountMetric('Patrimonio', _formatMoney(_equity))),
                      const SizedBox(width: 8),
                      Expanded(child: _accountMetric('P/L total', _formatMoney(_equity - _initialBalance))),
                    ]),
                    const SizedBox(height: 8),
                    Row(children: [
                      const Text('Cantidad', style: TextStyle(color: muted, fontSize: 11)),
                      const Spacer(),
                      DropdownButton<int>(
                        value: _quantity,
                        dropdownColor: panel,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                        items: const [1000, 2500, 5000, 10000].map((v) => DropdownMenuItem(value: v, child: Text('$v'))).toList(),
                        onChanged: (v) => setState(() => _quantity = v ?? 1000),
                      ),
                    ]),
                    Row(children: [
                      Expanded(child: FilledButton(
                        onPressed: _buy,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF168C69), padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: const Text('COMPRAR'),
                      )),
                      const SizedBox(width: 8),
                      Expanded(child: FilledButton(
                        onPressed: _openUnits > 0 ? _sell : null,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFFB84C59), padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: const Text('VENDER'),
                      )),
                    ]),
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          Text('Posición abierta: ${_openUnits.toStringAsFixed(0)} unidades', style: const TextStyle(color: muted, fontSize: 10)),
                          const SizedBox(height: 4),
                          Text(_lastAction, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10)),
                          if (_history.isNotEmpty) Text('HISTORIAL · ${_history.reversed.take(2).join(' | ')}', maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 8)),
                          const SizedBox(height: 5),
                          const Text('¿POR QUÉ REALIZAS ESTA OPERACIÓN?', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9)),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _reasonController,
                            maxLines: 2,
                            minLines: 2,
                            style: const TextStyle(fontSize: 11, color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Describe qué dato del gráfico observaste...',
                              hintStyle: const TextStyle(color: muted, fontSize: 10),
                              filled: true,
                              fillColor: panel,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.all(7),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(_feedbackTitle, style: const TextStyle(color: Color(0xFFE4BD72), fontWeight: FontWeight.bold, fontSize: 10)),
                          const SizedBox(height: 3),
                          Text(_feedback, style: const TextStyle(color: muted, fontSize: 10, height: 1.3)),
                          _buildZoneAnalysis(),
                          _buildChartConsistency(),
                          _buildReasoningRubric(),
                          const SizedBox(height: 6),
                          const Text('Datos ficticios. Modelo simplificado: no incluye volumen, diferencial, comisiones ni deslizamiento. Sin conexión a mercados o brokers.', style: TextStyle(color: muted, fontSize: 8)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _accountMetric(String label, String value) => Container(
    padding: const EdgeInsets.all(7),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(8)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: muted, fontSize: 9)),
      const SizedBox(height: 3),
      Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
    ]),
  );
}



class _SimulatorGuideDialog extends StatelessWidget {
  const _SimulatorGuideDialog({
    required this.topics,
    required this.scenarios,
  });

  final List<_MarketTopic> topics;
  final List<_PracticeScenario> scenarios;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return Dialog(
      backgroundColor: navy,
      insetPadding: const EdgeInsets.all(14),
      child: SizedBox(
        width: screen.width * 0.96,
        height: screen.height * 0.92,
        child: DefaultTabController(
          length: 4,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 8, 4),
                child: Row(children: [
                  const Icon(Icons.school_outlined, color: teal),
                  const SizedBox(width: 9),
                  const Expanded(child: Text('CENTRO DE APRENDIZAJE DEL SIMULADOR', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 13))),
                  IconButton(
                    tooltip: 'Cerrar tutorial',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ]),
              ),
              TabBar(
                isScrollable: true,
                tabs: [
                  const Tab(text: 'Cómo funciona'),
                  Tab(text: 'Temas del laboratorio · ${topics.length}'),
                  Tab(text: 'Escenarios prácticos · ${scenarios.length}'),
                  const Tab(text: 'Zonas y razonamiento'),
                ],
              ),
              Expanded(
                child: TabBarView(children: [
                  _buildOverview(),
                  _buildTopics(),
                  _buildScenarios(),
                  _buildZoneLessons(),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverview() => ListView(
    padding: const EdgeInsets.all(14),
    children: const [
      Text('Aprende usando el mismo entorno donde practicas', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('Este recorrido explica cada zona del terminal. Los valores, precios y resultados son inventados para practicar lectura de datos y razonamiento; no representan un mercado real.', style: TextStyle(color: muted, height: 1.4)),
      SizedBox(height: 12),
      _GuideCard(title: '1. Gráfico de velas', body: 'Cada vela representa un intervalo ficticio. El cuerpo une apertura y cierre; la mecha superior marca el máximo y la inferior el mínimo. Una vela verde cierra por encima de su apertura; una roja, por debajo. El color no predice la vela siguiente.'),
      _GuideCard(title: '2. Precio y escala', body: 'El número grande muestra el último cierre generado. La escala vertical permite comparar niveles y la secuencia horizontal conserva las velas recientes. La ventana avanza continuamente y mantiene visibles las últimas 72 velas.'),
      _GuideCard(title: '3. Movimiento del mercado simulado', body: 'Iniciar movimiento agrega velas automáticamente; Pausar detiene el reloj y Siguiente vela avanza una sola vez. La serie sintética alterna variaciones, rangos y cambios de volatilidad. No descarga cotizaciones externas.'),
      _GuideCard(title: '4. Cuenta demo', body: 'Comienzas con 1,000,000 USD ficticios. Saldo disponible es el efectivo restante; patrimonio suma el efectivo y el valor actual de la posición abierta. P/L total compara el patrimonio con el capital inicial.'),
      _GuideCard(title: '5. Cantidad', body: 'El selector define cuántas unidades ficticias se usan en cada acción. El simulador comprueba que el importe no supere el saldo disponible. La cantidad es una variable del ejercicio, no una recomendación de tamaño.'),
      _GuideCard(title: '6. Comprar y vender', body: 'COMPRAR abre o aumenta una posición larga de práctica al último precio sintético. VENDER reduce o cierra esa posición; no permite abrir posiciones cortas. El efectivo y el patrimonio se actualizan con el movimiento simulado.'),
      _GuideCard(title: '7. Posición e historial', body: 'La posición abierta indica las unidades que continúan en el ejercicio. El historial registra las últimas acciones y el precio simulado asociado. Reiniciar cuenta restablece el capital y elimina la posición e historial de esta sesión.'),
      _GuideCard(title: '8. Evaluador pedagógico', body: 'Antes de actuar, escribe qué observaste y por qué. El evaluador contrasta tu explicación con el tramo reciente, identifica si coincide con la dirección observada y señala cuando faltan evidencias. Coincidir con el movimiento reciente no significa que una decisión sea correcta ni garantiza continuidad.'),
      _GuideCard(title: '9. Práctica y revisión', body: 'Usa los temas y escenarios de las otras pestañas para aprender conceptos, responder preguntas y revisar explicaciones. Describe datos, periodo, límites de la muestra y qué evidencia podría contradecir tu interpretación.'),
      _GuideCard(title: '10. Límites del entorno', body: 'No hay conexión con brokers, cuentas bancarias, órdenes reales, apalancamiento ni cotizaciones en vivo. El modelo tampoco calcula volumen, diferencial entre cotizaciones, comisiones, deslizamiento ni profundidad. El patrimonio y el P/L son resultados de un ejercicio simplificado, no una representación completa de ejecución o rendimientos reales.'),
    ],
  );

  Widget _buildZoneLessons() => ListView(
    padding: const EdgeInsets.all(14),
    children: const [
      Text('No existen puntos universales de compra o venta', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('Esta guía enseña a interpretar escenarios ficticios, no a seguir señales. Una zona solo aporta contexto; nunca garantiza lo que ocurrirá después.', style: TextStyle(color: muted, height: 1.4)),
      SizedBox(height: 12),
      _GuideCard(title: '1. Parte baja: qué investigar', body: 'Compara mínimos anteriores, posibles rechazos y cierres posteriores. Se estudia porque permite describir dónde el precio encontró oposición en el pasado. No basta para concluir que sea una oportunidad: el nivel puede romperse y la muestra puede ser insuficiente.'),
      _GuideCard(title: '2. Parte alta: qué investigar', body: 'Compara máximos anteriores, retrocesos y cierres posteriores. Se estudia porque muestra dónde el avance encontró oposición en el pasado. No basta para concluir que el precio vaya a caer: puede superar el nivel o continuar moviéndose.'),
      _GuideCard(title: '3. Zona intermedia: por qué esperar', body: 'Cuando el valor está en medio de un rango, puede no existir una referencia clara. El estudiante debe explicar qué información falta y por qué una conclusión prudente puede ser no realizar ninguna acción ficticia.'),
      _GuideCard(title: '4. Confirmación y contradicción', body: 'Una hipótesis mejora cuando puede indicar qué observaciones la apoyarían y cuáles la invalidarían. Compara varios intervalos, revisa la calidad de los datos y evita seleccionar solo las velas que confirman una idea.'),
      _GuideCard(title: '5. Riesgo de falsas rupturas', body: 'Una salida breve de un rango seguida de un regreso puede parecer una ruptura y luego fallar. Analiza duración, cierres, continuidad y datos faltantes. Ningún criterio aislado elimina la incertidumbre.'),
      _GuideCard(title: '6. Por qué no comprar ni vender', body: 'No concluyas cuando el gráfico sea confuso, la volatilidad cambie bruscamente, falten datos, los costos hipotéticos no estén incluidos o la explicación dependa de una sola vela. Reconocer la falta de evidencia es una habilidad central.'),
      _GuideCard(title: '7. Explica siempre el porqué', body: 'En cada ejercicio registra: qué observaste, en qué intervalo, qué interpretación propones, qué evidencia la contradice y qué dato adicional necesitarías. El resultado posterior no convierte automáticamente una hipótesis en un buen razonamiento.'),
    ],
  );

  Widget _buildTopics() => ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: topics.length,
    itemBuilder: (context, index) {
      final topic = topics[index];
      return Card(
        color: panel,
        child: ExpansionTile(
          leading: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFF21483F),
            child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
          ),
          title: Text(topic.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          subtitle: Text(topic.explanation, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            Align(alignment: Alignment.centerLeft, child: Text(topic.explanation, style: const TextStyle(fontSize: 11, height: 1.4))),
            const SizedBox(height: 8),
            const Align(alignment: Alignment.centerLeft, child: Text('CÓMO ESTUDIARLO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9))),
            const SizedBox(height: 4),
            Align(alignment: Alignment.centerLeft, child: Text(topic.practice, style: const TextStyle(color: muted, fontSize: 11, height: 1.4))),
          ],
        ),
      );
    },
  );

  Widget _buildScenarios() => ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: scenarios.length,
    itemBuilder: (context, index) {
      final scenario = scenarios[index];
      return Card(
        color: panel,
        child: ExpansionTile(
          leading: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFF21483F),
            child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
          ),
          title: Text(scenario.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          subtitle: Text(scenario.prompt, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            Align(alignment: Alignment.centerLeft, child: Text(scenario.prompt, style: const TextStyle(fontSize: 11, height: 1.4))),
            const SizedBox(height: 7),
            ...List.generate(scenario.options.length, (optionIndex) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(
                  optionIndex == scenario.correct ? Icons.check_circle_outline : Icons.circle_outlined,
                  size: 14,
                  color: optionIndex == scenario.correct ? teal : muted,
                ),
                const SizedBox(width: 7),
                Expanded(child: Text(scenario.options[optionIndex], style: const TextStyle(fontSize: 10))),
              ]),
            )),
            const SizedBox(height: 5),
            Align(alignment: Alignment.centerLeft, child: Text('EXPLICACIÓN', style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9))),
            const SizedBox(height: 3),
            Align(alignment: Alignment.centerLeft, child: Text(scenario.explanation, style: const TextStyle(color: muted, fontSize: 11, height: 1.4))),
          ],
        ),
      );
    },
  );
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Card(
    color: panel,
    margin: const EdgeInsets.only(bottom: 8),
    child: Padding(
      padding: const EdgeInsets.all(11),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 5),
        Text(body, style: const TextStyle(fontSize: 11, height: 1.4)),
      ]),
    ),
  );
}

class _DemoChartPainter extends CustomPainter {
  const _DemoChartPainter(this.candles);
  final List<_Candle> candles;

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty || size.width < 20 || size.height < 20) return;
    const pad = 8.0;
    final minValue = candles.map((c) => c.low).reduce(math.min).toDouble();
    final maxValue = candles.map((c) => c.high).reduce(math.max).toDouble();
    final range = math.max(maxValue - minValue, 0.00001).toDouble();
    final scalePad = range * 0.12;
    final minY = minValue - scalePad;
    final maxY = maxValue + scalePad;
    final chart = Rect.fromLTWH(pad, pad, size.width - pad * 2, size.height - pad * 2);
    final grid = Paint()..color = const Color(0xFF304055)..strokeWidth = 0.7;
    for (var i = 0; i <= 4; i++) {
      final y = chart.top + chart.height * i / 4;
      canvas.drawLine(Offset(chart.left, y), Offset(chart.right, y), grid);
    }
    double yFor(double value) => chart.bottom - ((value - minY) / (maxY - minY)) * chart.height;
    final step = chart.width / candles.length;
    for (var i = 0; i < candles.length; i++) {
      final c = candles[i];
      final x = chart.left + step * (i + 0.5);
      final color = c.close >= c.open ? const Color(0xFF35C99A) : const Color(0xFFE46F78);
      final paint = Paint()..color = color..strokeWidth = 1.1;
      canvas.drawLine(Offset(x, yFor(c.high)), Offset(x, yFor(c.low)), paint);
      final top = math.min(yFor(c.open), yFor(c.close)).toDouble();
      final bottom = math.max(yFor(c.open), yFor(c.close)).toDouble();
      canvas.drawRect(Rect.fromLTRB(x - step * 0.3, top, x + step * 0.3, math.max(bottom, top + 1.2).toDouble()), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DemoChartPainter oldDelegate) => oldDelegate.candles != candles;
}

class _Notice extends StatelessWidget {
  const _Notice({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: const Color(0xFF302A1C), borderRadius: BorderRadius.circular(12)),
    child: Text(text, style: const TextStyle(color: Color(0xFFE8D7A8), fontSize: 12)),
  );
}
,
          ).hasMatch(prefix);
          if (!negated) return true;
          index = normalized.indexOf(term, index + term.length);
        }
      }
      return false;
    }
    final hasEvidence = hasUnnegatedTerm(evidenceTerms);
    final considersCounterEvidence = hasUnnegatedTerm(counterEvidenceTerms);
    final considersRisk = hasUnnegatedTerm(riskTerms);
    final evidenceReview = !hasEvidence
        ? 'Tu motivo no identifica una observación concreta: menciona máximos, mínimos, cierres, rango o volumen y el intervalo observado.'
        : considersCounterEvidence
            ? 'Incluiste una posible contradicción; comprueba qué observación invalidaría tu hipótesis.'
            : 'Identificaste elementos del gráfico, pero falta explicar qué dato podría contradecir o invalidar tu hipótesis.';
    final riskReview = considersRisk
        ? 'También reconociste una fuente de riesgo o incertidumbre.'
        : 'Añade una limitación o fuente de incertidumbre; reconocerla forma parte del análisis.';
    return '$action ficticia de $quantity unidades a ${price.toStringAsFixed(5)}. $direction $location $alignment $locationCaveat El rango de las últimas 12 velas fue ${range.toStringAsFixed(5)}. $evidenceReview $riskReview Ninguna coincidencia con datos pasados demuestra que la decisión sea correcta ni predice el siguiente movimiento.';
  }

  Widget _buildZoneAnalysis() {
    final sample = _candles.length > 20
        ? _candles.sublist(_candles.length - 20)
        : _candles;
    final highest = sample.map((c) => c.high).reduce((a, b) => a > b ? a : b);
    final lowest = sample.map((c) => c.low).reduce((a, b) => a < b ? a : b);
    final span = math.max(highest - lowest, 0.0000001);
    final relativePosition = ((_price - lowest) / span).clamp(0.0, 1.0);
    final String zone;
    final String explanation;
    if (relativePosition <= 0.30) {
      zone = 'PARTE BAJA DEL RANGO OBSERVADO';
      explanation = 'El último valor está cerca del mínimo de estas 20 velas. Es una ubicación relativa, no una señal de compra: podría existir soporte, pero también una ruptura o datos insuficientes. Estudia si hubo varios rechazos, cuánto duraron y qué observaciones contradicen esa hipótesis.';
    } else if (relativePosition >= 0.70) {
      zone = 'PARTE ALTA DEL RANGO OBSERVADO';
      explanation = 'El último valor está cerca del máximo de estas 20 velas. Eso no demuestra resistencia ni constituye una señal de venta: podría haber continuidad, una falsa ruptura o un cambio de contexto. Compara máximos, cierres y retrocesos antes de formular una explicación.';
    } else {
      zone = 'ZONA INTERMEDIA DEL RANGO';
      explanation = 'El último valor está dentro de la parte central del rango reciente. No hay una referencia extrema clara en esta muestra. El ejercicio consiste en reconocer que puede faltar evidencia y que esperar para observar más datos es una conclusión válida.';
    }
    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('LECTURA DEL CONTEXTO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9)),
            const SizedBox(height: 4),
            Text(zone, style: const TextStyle(color: Color(0xFFE4BD72), fontWeight: FontWeight.bold, fontSize: 10)),
            const SizedBox(height: 4),
            Text(explanation, style: const TextStyle(color: muted, fontSize: 9, height: 1.35)),
            const SizedBox(height: 4),
            const Text('Solo describe datos ficticios de la muestra; no recomienda comprar ni vender.', style: TextStyle(color: muted, fontSize: 8, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }

  Widget _buildChartConsistency() {
    final reason = _reasonController.text.trim().toLowerCase();
    final recent = _candles.length > 5
        ? _candles.sublist(_candles.length - 5)
        : _candles;
    final first = recent.first.open;
    final last = recent.last.close;
    final delta = last - first;
    final bullish = ['alcista', 'al alza', 'sube', 'subiendo', 'aumenta'];
    final bearish = ['bajista', 'a la baja', 'cae', 'baja', 'bajando', 'disminuye'];
    final saysBullish = bullish.any(reason.contains) &&
        !reason.contains('no es alcista') &&
        !reason.contains('no sube');
    final saysBearish = bearish.any(reason.contains) &&
        !reason.contains('no es bajista') &&
        !reason.contains('no baja');
    String status;
    String detail;
    Color statusColor;
    if (reason.isEmpty || (!saysBullish && !saysBearish)) {
      status = 'SIN AFIRMACIÓN DIRECCIONAL COMPROBABLE';
      detail = 'No se detectó una afirmación direccional concreta. Esto no resta puntos: también es válido describir datos sin concluir.';
      statusColor = muted;
    } else if (saysBullish && saysBearish) {
      status = 'AFIRMACIÓN AMBIGUA';
      detail = 'El texto contiene afirmaciones alcistas y bajistas. Aclara qué tramo estás describiendo.';
      statusColor = const Color(0xFFE4BD72);
    } else if (delta.abs() <= 0.00001) {
      status = 'NO SE PUEDE COMPROBAR';
      detail = 'El cambio neto de las últimas cinco velas es demasiado pequeño para clasificarlo.';
      statusColor = const Color(0xFFE4BD72);
    } else {
      final chartIsBullish = delta > 0;
      final agrees = chartIsBullish == saysBullish;
      status = agrees
          ? 'COINCIDE CON EL TRAMO OBSERVADO'
          : 'CONTRADICE EL TRAMO OBSERVADO';
      detail = 'Comparación de cambio neto: apertura inicial '
          '${first.toStringAsFixed(5)}, cierre final '
          '${last.toStringAsFixed(5)}, diferencia '
          '${delta.toStringAsFixed(5)}. Tu texto describe el tramo como '
          '${saysBullish ? 'alcista.' : 'bajista.'} Esta comprobación no verifica el color de cada vela individual.';
      statusColor = agrees ? teal : const Color(0xFFE46F78);
    }
    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('COHERENCIA CON EL GRÁFICO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9)),
            const SizedBox(height: 4),
            Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 10)),
            const SizedBox(height: 4),
            Text(detail, style: const TextStyle(color: muted, fontSize: 10, height: 1.35)),
            const SizedBox(height: 4),
            const Text('Comprobación educativa con datos ficticios; no es una señal ni una predicción.', style: TextStyle(color: muted, fontSize: 8)),
          ],
        ),
      ),
    );
  }

  Widget _buildReasoningRubric() {
    final reason = _reasonController.text.trim().toLowerCase();

    bool hasUnnegatedTerm(List<String> terms) {
      for (final term in terms) {
        var index = reason.indexOf(term);
        while (index >= 0) {
          final start = math.max(0, index - 28).toInt();
          final prefix = reason.substring(start, index);
          final negated = RegExp(
            r'\b(no|nunca|tampoco|sin|falta|carece de)\s+(?:hay|existe|es|se observa|se aprecia|presenta|demuestra|indica|sugiere)?\s*,
          ).hasMatch(prefix);
          if (!negated) return true;
          index = reason.indexOf(term, index + term.length);
        }
      }
      return false;
    }

    bool containsAny(List<String> terms) => terms.any(reason.contains);
    final hasObservation = hasUnnegatedTerm([
      'máximo', 'mínimo', 'rango', 'vela', 'apertura', 'cierre',
      'soporte', 'resistencia', 'volumen',
    ]);
    final hasInterpretation = hasUnnegatedTerm([
      'porque', 'por qué', 'debido', 'indica', 'sugiere',
      'muestra que', 'compar', 'contexto', 'dirección', 'direccional',
    ]);
    final hasCounterEvidence = hasUnnegatedTerm([
      'contrad', 'invalid', 'si rompe', 'si pierde', 'si supera',
      'falsa', 'en contra',
    ]) || containsAny([
      'no confirma', 'no se sostiene', 'no hay evidencia',
      'no se puede confirmar',
    ]);
    final hasRisk = hasUnnegatedTerm([
      'riesgo', 'pérdida', 'perdida', 'volatilidad', 'incertidumbre',
      'limitación', 'limitacion', 'puede fallar',
    ]);
    final hasPrudence = hasUnnegatedTerm([
      'esperar', 'no actuar', 'confirmación', 'confirmacion',
      'podría invalidarse', 'podria invalidarse',
    ]) || containsAny([
      'no hay datos', 'falta evidencia', 'no se puede concluir',
      'no se puede comprobar', 'datos insuficientes',
    ]);

    final criteria = <Map<String, Object>>[
      {
        'title': 'Evidencia observable',
        'score': hasObservation ? 2 : 0,
        'detail': hasObservation
            ? 'Mencionaste elementos que pueden comprobarse en el gráfico.'
            : 'Describe un dato concreto: máximo, mínimo, cierre, rango o volumen.',
      },
      {
        'title': 'Interpretación razonada',
        'score': hasInterpretation ? 2 : 0,
        'detail': hasInterpretation
            ? 'Relacionaste la observación con una explicación.'
            : 'Explica qué significa el dato y por qué importa; no basta con decir que sube o baja.',
      },
      {
        'title': 'Contradicción e invalidación',
        'score': hasCounterEvidence ? 2 : 0,
        'detail': hasCounterEvidence
            ? 'Incluiste una condición que podría contradecir tu hipótesis.'
            : 'Añade qué observación demostraría que tu hipótesis no se sostiene.',
      },
      {
        'title': 'Riesgo e incertidumbre',
        'score': hasRisk ? 2 : 0,
        'detail': hasRisk
            ? 'Reconociste que el escenario tiene límites o puede salir distinto.'
            : 'Identifica al menos un riesgo, una limitación o una fuente de incertidumbre.',
      },
      {
        'title': 'Conclusión prudente',
        'score': hasPrudence ? 2 : 0,
        'detail': hasPrudence
            ? 'Reconociste que esperar o pedir más evidencia también es válido.'
            : 'Indica qué confirmación falta o cuándo sería mejor no concluir todavía.',
      },
    ];
    final total = criteria.fold<int>(
      0,
      (sum, item) => sum + (item['score'] as int),
    );

    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'RÚBRICA DE RAZONAMIENTO',
                    style: TextStyle(
                      color: teal,
                      fontWeight: FontWeight.bold,
                      fontSize: 9,
                    ),
                  ),
                ),
                Text(
                  '${total}/10 puntos',
                  style: const TextStyle(
                    color: Color(0xFFE4BD72),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: total / 10,
                minHeight: 5,
                backgroundColor: navy,
                valueColor: const AlwaysStoppedAnimation<Color>(teal),
              ),
            ),
            const SizedBox(height: 7),
            for (final item in criteria) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    (item['score'] as int) > 0
                        ? Icons.check_circle_outline
                        : Icons.radio_button_unchecked,
                    color: (item['score'] as int) > 0 ? teal : muted,
                    size: 13,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item['title']} · ${item['score']}/2',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 9,
                          ),
                        ),
                        Text(
                          item['detail'] as String,
                          style: const TextStyle(
                            color: muted,
                            fontSize: 8,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
            ],
            const Text(
              'La puntuación mide la calidad de tu explicación, no si acertaste el movimiento posterior. Todos los datos son ficticios.',
              style: TextStyle(
                color: muted,
                fontSize: 8,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'La detección usa palabras clave como pistas: comprueba siempre que tu explicación realmente justifique cada criterio.',
              style: TextStyle(color: muted, fontSize: 8),
            ),
          ],
        ),
      ),
    );
  }

  void _buy() {
    final cost = _quantity * _price;
    if (cost > _cash) {
      setState(() {
        _feedbackTitle = 'Operación no realizada';
        _feedback = 'El importe ficticio supera el saldo disponible de la cuenta demo. Reduce la cantidad para que el ejercicio respete el límite del balance.';
      });
      return;
    }
    final oldUnits = _openUnits;
    final totalUnits = oldUnits + _quantity;
    final entry = oldUnits == 0
        ? _price
        : ((_averageEntry * oldUnits) + (_price * _quantity)) / totalUnits;
    final explanation = _evaluate('Compra', _price, _quantity.toDouble());
    setState(() {
      _cash -= cost;
      _averageEntry = entry;
      _openUnits = totalUnits;
      _lastAction = 'Compra simulada · $_quantity unidades';
      _history.add(_lastAction + ' · ' + _price.toStringAsFixed(5));
      _feedbackTitle = 'Evaluación de la compra';
      _feedback = explanation;
    });
  }

  void _sell() {
    if (_openUnits <= 0) return;
    final quantity = math.min(_quantity.toDouble(), _openUnits).toDouble();
    final proceeds = quantity * _price;
    final explanation = _evaluate('Venta', _price, quantity);
    setState(() {
      _cash += proceeds;
      _openUnits -= quantity;
      if (_openUnits <= 0.0000001) {
        _openUnits = 0;
        _averageEntry = 0;
      }
      _lastAction = 'Venta simulada · ${quantity.toStringAsFixed(0)} unidades';
      _history.add(_lastAction + ' · ' + _price.toStringAsFixed(5));
      _feedbackTitle = 'Evaluación de la venta';
      _feedback = explanation;
    });
  }

  void _resetAccount() {
    setState(() {
      _cash = _initialBalance;
      _openUnits = 0;
      _averageEntry = 0;
      _quantity = 1000;
      _lastAction = 'Cuenta demo reiniciada';
      _history.clear();
      _feedbackTitle = 'Cuenta restablecida';
      _feedback = 'El saldo ficticio volvió a 1,000,000 USD y se cerró la posición de práctica. El historial de esta sesión se reinició.';
      _reasonController.clear();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _reasonController.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = _price;
    return Scaffold(
      backgroundColor: navy,
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 8, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      IconButton(
                        tooltip: 'Salir del simulador',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const Expanded(child: Text('EDUTRADING · SIMULADOR DEMO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1.0))),
                      TextButton.icon(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (_) => _SimulatorGuideDialog(
                            topics: widget.topics,
                            scenarios: widget.scenarios,
                          ),
                        ),
                        icon: const Icon(Icons.school_outlined, size: 16),
                        label: const Text('TUTORIAL COMPLETO', style: TextStyle(fontSize: 10)),
                      ),
                    ]),
                    Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(current.toStringAsFixed(5), style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
                      const SizedBox(width: 10),
                      Text('Vela #$_candleNumber', style: const TextStyle(color: teal, fontSize: 11)),
                      const Spacer(),
                      Text(_playing ? 'EN MOVIMIENTO' : 'EN PAUSA', style: TextStyle(color: _playing ? teal : muted, fontSize: 10, fontWeight: FontWeight.bold)),
                    ]),
                    const SizedBox(height: 4),
                    const Text('OHLC sintético · cada vela representa un intervalo ficticio', style: TextStyle(color: muted, fontSize: 10)),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.all(6),
                        child: CustomPaint(
                          painter: _DemoChartPainter(List<_Candle>.unmodifiable(_candles)),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      Expanded(child: OutlinedButton.icon(
                        onPressed: _togglePlayback,
                        icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
                        label: Text(_playing ? 'Pausar' : 'Iniciar movimiento'),
                      )),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(onPressed: _appendCandle, icon: const Icon(Icons.skip_next), label: const Text('Siguiente vela')),
                    ]),
                  ],
                ),
              ),
            ),
            Container(width: 1, color: const Color(0xFF334155)),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 12, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Expanded(child: Text('CUENTA DEMO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1))),
                      IconButton(
                        tooltip: 'Reiniciar cuenta demo',
                        onPressed: _resetAccount,
                        icon: const Icon(Icons.restart_alt, color: muted, size: 20),
                      ),
                    ]),
                    Text(_formatMoney(_cash), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
                    const Text('Saldo disponible', style: TextStyle(color: muted, fontSize: 10)),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(child: _accountMetric('Patrimonio', _formatMoney(_equity))),
                      const SizedBox(width: 8),
                      Expanded(child: _accountMetric('P/L total', _formatMoney(_equity - _initialBalance))),
                    ]),
                    const SizedBox(height: 8),
                    Row(children: [
                      const Text('Cantidad', style: TextStyle(color: muted, fontSize: 11)),
                      const Spacer(),
                      DropdownButton<int>(
                        value: _quantity,
                        dropdownColor: panel,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                        items: const [1000, 2500, 5000, 10000].map((v) => DropdownMenuItem(value: v, child: Text('$v'))).toList(),
                        onChanged: (v) => setState(() => _quantity = v ?? 1000),
                      ),
                    ]),
                    Row(children: [
                      Expanded(child: FilledButton(
                        onPressed: _buy,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF168C69), padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: const Text('COMPRAR'),
                      )),
                      const SizedBox(width: 8),
                      Expanded(child: FilledButton(
                        onPressed: _openUnits > 0 ? _sell : null,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFFB84C59), padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: const Text('VENDER'),
                      )),
                    ]),
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          Text('Posición abierta: ${_openUnits.toStringAsFixed(0)} unidades', style: const TextStyle(color: muted, fontSize: 10)),
                          const SizedBox(height: 4),
                          Text(_lastAction, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10)),
                          if (_history.isNotEmpty) Text('HISTORIAL · ${_history.reversed.take(2).join(' | ')}', maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 8)),
                          const SizedBox(height: 5),
                          const Text('¿POR QUÉ REALIZAS ESTA OPERACIÓN?', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9)),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _reasonController,
                            maxLines: 2,
                            minLines: 2,
                            style: const TextStyle(fontSize: 11, color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Describe qué dato del gráfico observaste...',
                              hintStyle: const TextStyle(color: muted, fontSize: 10),
                              filled: true,
                              fillColor: panel,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.all(7),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(_feedbackTitle, style: const TextStyle(color: Color(0xFFE4BD72), fontWeight: FontWeight.bold, fontSize: 10)),
                          const SizedBox(height: 3),
                          Text(_feedback, style: const TextStyle(color: muted, fontSize: 10, height: 1.3)),
                          _buildZoneAnalysis(),
                          _buildChartConsistency(),
                          _buildReasoningRubric(),
                          const SizedBox(height: 6),
                          const Text('Datos ficticios. Modelo simplificado: no incluye volumen, diferencial, comisiones ni deslizamiento. Sin conexión a mercados o brokers.', style: TextStyle(color: muted, fontSize: 8)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _accountMetric(String label, String value) => Container(
    padding: const EdgeInsets.all(7),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(8)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: muted, fontSize: 9)),
      const SizedBox(height: 3),
      Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
    ]),
  );
}



class _SimulatorGuideDialog extends StatelessWidget {
  const _SimulatorGuideDialog({
    required this.topics,
    required this.scenarios,
  });

  final List<_MarketTopic> topics;
  final List<_PracticeScenario> scenarios;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return Dialog(
      backgroundColor: navy,
      insetPadding: const EdgeInsets.all(14),
      child: SizedBox(
        width: screen.width * 0.96,
        height: screen.height * 0.92,
        child: DefaultTabController(
          length: 4,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 8, 4),
                child: Row(children: [
                  const Icon(Icons.school_outlined, color: teal),
                  const SizedBox(width: 9),
                  const Expanded(child: Text('CENTRO DE APRENDIZAJE DEL SIMULADOR', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 13))),
                  IconButton(
                    tooltip: 'Cerrar tutorial',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ]),
              ),
              TabBar(
                isScrollable: true,
                tabs: [
                  const Tab(text: 'Cómo funciona'),
                  Tab(text: 'Temas del laboratorio · ${topics.length}'),
                  Tab(text: 'Escenarios prácticos · ${scenarios.length}'),
                  const Tab(text: 'Zonas y razonamiento'),
                ],
              ),
              Expanded(
                child: TabBarView(children: [
                  _buildOverview(),
                  _buildTopics(),
                  _buildScenarios(),
                  _buildZoneLessons(),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverview() => ListView(
    padding: const EdgeInsets.all(14),
    children: const [
      Text('Aprende usando el mismo entorno donde practicas', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('Este recorrido explica cada zona del terminal. Los valores, precios y resultados son inventados para practicar lectura de datos y razonamiento; no representan un mercado real.', style: TextStyle(color: muted, height: 1.4)),
      SizedBox(height: 12),
      _GuideCard(title: '1. Gráfico de velas', body: 'Cada vela representa un intervalo ficticio. El cuerpo une apertura y cierre; la mecha superior marca el máximo y la inferior el mínimo. Una vela verde cierra por encima de su apertura; una roja, por debajo. El color no predice la vela siguiente.'),
      _GuideCard(title: '2. Precio y escala', body: 'El número grande muestra el último cierre generado. La escala vertical permite comparar niveles y la secuencia horizontal conserva las velas recientes. La ventana avanza continuamente y mantiene visibles las últimas 72 velas.'),
      _GuideCard(title: '3. Movimiento del mercado simulado', body: 'Iniciar movimiento agrega velas automáticamente; Pausar detiene el reloj y Siguiente vela avanza una sola vez. La serie sintética alterna variaciones, rangos y cambios de volatilidad. No descarga cotizaciones externas.'),
      _GuideCard(title: '4. Cuenta demo', body: 'Comienzas con 1,000,000 USD ficticios. Saldo disponible es el efectivo restante; patrimonio suma el efectivo y el valor actual de la posición abierta. P/L total compara el patrimonio con el capital inicial.'),
      _GuideCard(title: '5. Cantidad', body: 'El selector define cuántas unidades ficticias se usan en cada acción. El simulador comprueba que el importe no supere el saldo disponible. La cantidad es una variable del ejercicio, no una recomendación de tamaño.'),
      _GuideCard(title: '6. Comprar y vender', body: 'COMPRAR abre o aumenta una posición larga de práctica al último precio sintético. VENDER reduce o cierra esa posición; no permite abrir posiciones cortas. El efectivo y el patrimonio se actualizan con el movimiento simulado.'),
      _GuideCard(title: '7. Posición e historial', body: 'La posición abierta indica las unidades que continúan en el ejercicio. El historial registra las últimas acciones y el precio simulado asociado. Reiniciar cuenta restablece el capital y elimina la posición e historial de esta sesión.'),
      _GuideCard(title: '8. Evaluador pedagógico', body: 'Antes de actuar, escribe qué observaste y por qué. El evaluador contrasta tu explicación con el tramo reciente, identifica si coincide con la dirección observada y señala cuando faltan evidencias. Coincidir con el movimiento reciente no significa que una decisión sea correcta ni garantiza continuidad.'),
      _GuideCard(title: '9. Práctica y revisión', body: 'Usa los temas y escenarios de las otras pestañas para aprender conceptos, responder preguntas y revisar explicaciones. Describe datos, periodo, límites de la muestra y qué evidencia podría contradecir tu interpretación.'),
      _GuideCard(title: '10. Límites del entorno', body: 'No hay conexión con brokers, cuentas bancarias, órdenes reales, apalancamiento ni cotizaciones en vivo. El modelo tampoco calcula volumen, diferencial entre cotizaciones, comisiones, deslizamiento ni profundidad. El patrimonio y el P/L son resultados de un ejercicio simplificado, no una representación completa de ejecución o rendimientos reales.'),
    ],
  );

  Widget _buildZoneLessons() => ListView(
    padding: const EdgeInsets.all(14),
    children: const [
      Text('No existen puntos universales de compra o venta', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('Esta guía enseña a interpretar escenarios ficticios, no a seguir señales. Una zona solo aporta contexto; nunca garantiza lo que ocurrirá después.', style: TextStyle(color: muted, height: 1.4)),
      SizedBox(height: 12),
      _GuideCard(title: '1. Parte baja: qué investigar', body: 'Compara mínimos anteriores, posibles rechazos y cierres posteriores. Se estudia porque permite describir dónde el precio encontró oposición en el pasado. No basta para concluir que sea una oportunidad: el nivel puede romperse y la muestra puede ser insuficiente.'),
      _GuideCard(title: '2. Parte alta: qué investigar', body: 'Compara máximos anteriores, retrocesos y cierres posteriores. Se estudia porque muestra dónde el avance encontró oposición en el pasado. No basta para concluir que el precio vaya a caer: puede superar el nivel o continuar moviéndose.'),
      _GuideCard(title: '3. Zona intermedia: por qué esperar', body: 'Cuando el valor está en medio de un rango, puede no existir una referencia clara. El estudiante debe explicar qué información falta y por qué una conclusión prudente puede ser no realizar ninguna acción ficticia.'),
      _GuideCard(title: '4. Confirmación y contradicción', body: 'Una hipótesis mejora cuando puede indicar qué observaciones la apoyarían y cuáles la invalidarían. Compara varios intervalos, revisa la calidad de los datos y evita seleccionar solo las velas que confirman una idea.'),
      _GuideCard(title: '5. Riesgo de falsas rupturas', body: 'Una salida breve de un rango seguida de un regreso puede parecer una ruptura y luego fallar. Analiza duración, cierres, continuidad y datos faltantes. Ningún criterio aislado elimina la incertidumbre.'),
      _GuideCard(title: '6. Por qué no comprar ni vender', body: 'No concluyas cuando el gráfico sea confuso, la volatilidad cambie bruscamente, falten datos, los costos hipotéticos no estén incluidos o la explicación dependa de una sola vela. Reconocer la falta de evidencia es una habilidad central.'),
      _GuideCard(title: '7. Explica siempre el porqué', body: 'En cada ejercicio registra: qué observaste, en qué intervalo, qué interpretación propones, qué evidencia la contradice y qué dato adicional necesitarías. El resultado posterior no convierte automáticamente una hipótesis en un buen razonamiento.'),
    ],
  );

  Widget _buildTopics() => ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: topics.length,
    itemBuilder: (context, index) {
      final topic = topics[index];
      return Card(
        color: panel,
        child: ExpansionTile(
          leading: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFF21483F),
            child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
          ),
          title: Text(topic.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          subtitle: Text(topic.explanation, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            Align(alignment: Alignment.centerLeft, child: Text(topic.explanation, style: const TextStyle(fontSize: 11, height: 1.4))),
            const SizedBox(height: 8),
            const Align(alignment: Alignment.centerLeft, child: Text('CÓMO ESTUDIARLO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9))),
            const SizedBox(height: 4),
            Align(alignment: Alignment.centerLeft, child: Text(topic.practice, style: const TextStyle(color: muted, fontSize: 11, height: 1.4))),
          ],
        ),
      );
    },
  );

  Widget _buildScenarios() => ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: scenarios.length,
    itemBuilder: (context, index) {
      final scenario = scenarios[index];
      return Card(
        color: panel,
        child: ExpansionTile(
          leading: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFF21483F),
            child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
          ),
          title: Text(scenario.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          subtitle: Text(scenario.prompt, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            Align(alignment: Alignment.centerLeft, child: Text(scenario.prompt, style: const TextStyle(fontSize: 11, height: 1.4))),
            const SizedBox(height: 7),
            ...List.generate(scenario.options.length, (optionIndex) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(
                  optionIndex == scenario.correct ? Icons.check_circle_outline : Icons.circle_outlined,
                  size: 14,
                  color: optionIndex == scenario.correct ? teal : muted,
                ),
                const SizedBox(width: 7),
                Expanded(child: Text(scenario.options[optionIndex], style: const TextStyle(fontSize: 10))),
              ]),
            )),
            const SizedBox(height: 5),
            Align(alignment: Alignment.centerLeft, child: Text('EXPLICACIÓN', style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9))),
            const SizedBox(height: 3),
            Align(alignment: Alignment.centerLeft, child: Text(scenario.explanation, style: const TextStyle(color: muted, fontSize: 11, height: 1.4))),
          ],
        ),
      );
    },
  );
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Card(
    color: panel,
    margin: const EdgeInsets.only(bottom: 8),
    child: Padding(
      padding: const EdgeInsets.all(11),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 5),
        Text(body, style: const TextStyle(fontSize: 11, height: 1.4)),
      ]),
    ),
  );
}

class _DemoChartPainter extends CustomPainter {
  const _DemoChartPainter(this.candles);
  final List<_Candle> candles;

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty || size.width < 20 || size.height < 20) return;
    const pad = 8.0;
    final minValue = candles.map((c) => c.low).reduce(math.min).toDouble();
    final maxValue = candles.map((c) => c.high).reduce(math.max).toDouble();
    final range = math.max(maxValue - minValue, 0.00001).toDouble();
    final scalePad = range * 0.12;
    final minY = minValue - scalePad;
    final maxY = maxValue + scalePad;
    final chart = Rect.fromLTWH(pad, pad, size.width - pad * 2, size.height - pad * 2);
    final grid = Paint()..color = const Color(0xFF304055)..strokeWidth = 0.7;
    for (var i = 0; i <= 4; i++) {
      final y = chart.top + chart.height * i / 4;
      canvas.drawLine(Offset(chart.left, y), Offset(chart.right, y), grid);
    }
    double yFor(double value) => chart.bottom - ((value - minY) / (maxY - minY)) * chart.height;
    final step = chart.width / candles.length;
    for (var i = 0; i < candles.length; i++) {
      final c = candles[i];
      final x = chart.left + step * (i + 0.5);
      final color = c.close >= c.open ? const Color(0xFF35C99A) : const Color(0xFFE46F78);
      final paint = Paint()..color = color..strokeWidth = 1.1;
      canvas.drawLine(Offset(x, yFor(c.high)), Offset(x, yFor(c.low)), paint);
      final top = math.min(yFor(c.open), yFor(c.close)).toDouble();
      final bottom = math.max(yFor(c.open), yFor(c.close)).toDouble();
      canvas.drawRect(Rect.fromLTRB(x - step * 0.3, top, x + step * 0.3, math.max(bottom, top + 1.2).toDouble()), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DemoChartPainter oldDelegate) => oldDelegate.candles != candles;
}

class _Notice extends StatelessWidget {
  const _Notice({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: const Color(0xFF302A1C), borderRadius: BorderRadius.circular(12)),
    child: Text(text, style: const TextStyle(color: Color(0xFFE8D7A8), fontSize: 12)),
  );
}
,
          ).hasMatch(prefix);
          if (!negated) return true;
          index = reason.indexOf(term, index + term.length);
        }
      }
      return false;
    }

    bool containsAny(List<String> terms) => terms.any(reason.contains);
    final hasObservation = hasUnnegatedTerm([
      'máximo', 'mínimo', 'rango', 'vela', 'apertura', 'cierre',
      'soporte', 'resistencia', 'volumen',
    ]);
    final hasInterpretation = hasUnnegatedTerm([
      'porque', 'por qué', 'debido', 'indica', 'sugiere',
      'muestra que', 'compar', 'contexto', 'dirección', 'direccional',
    ]);
    final hasCounterEvidence = hasUnnegatedTerm([
      'contrad', 'invalid', 'si rompe', 'si pierde', 'si supera',
      'falsa', 'en contra',
    ]) || containsAny([
      'no confirma', 'no se sostiene', 'no hay evidencia',
      'no se puede confirmar',
    ]);
    final hasRisk = hasUnnegatedTerm([
      'riesgo', 'pérdida', 'perdida', 'volatilidad', 'incertidumbre',
      'limitación', 'limitacion', 'puede fallar',
    ]);
    final hasPrudence = hasUnnegatedTerm([
      'esperar', 'no actuar', 'confirmación', 'confirmacion',
      'podría invalidarse', 'podria invalidarse',
    ]) || containsAny([
      'no hay datos', 'falta evidencia', 'no se puede concluir',
      'no se puede comprobar', 'datos insuficientes',
    ]);

    final criteria = <Map<String, Object>>[
      {
        'title': 'Evidencia observable',
        'score': hasObservation ? 2 : 0,
        'detail': hasObservation
            ? 'Mencionaste elementos que pueden comprobarse en el gráfico.'
            : 'Describe un dato concreto: máximo, mínimo, cierre, rango o volumen.',
      },
      {
        'title': 'Interpretación razonada',
        'score': hasInterpretation ? 2 : 0,
        'detail': hasInterpretation
            ? 'Relacionaste la observación con una explicación.'
            : 'Explica qué significa el dato y por qué importa; no basta con decir que sube o baja.',
      },
      {
        'title': 'Contradicción e invalidación',
        'score': hasCounterEvidence ? 2 : 0,
        'detail': hasCounterEvidence
            ? 'Incluiste una condición que podría contradecir tu hipótesis.'
            : 'Añade qué observación demostraría que tu hipótesis no se sostiene.',
      },
      {
        'title': 'Riesgo e incertidumbre',
        'score': hasRisk ? 2 : 0,
        'detail': hasRisk
            ? 'Reconociste que el escenario tiene límites o puede salir distinto.'
            : 'Identifica al menos un riesgo, una limitación o una fuente de incertidumbre.',
      },
      {
        'title': 'Conclusión prudente',
        'score': hasPrudence ? 2 : 0,
        'detail': hasPrudence
            ? 'Reconociste que esperar o pedir más evidencia también es válido.'
            : 'Indica qué confirmación falta o cuándo sería mejor no concluir todavía.',
      },
    ];
    final total = criteria.fold<int>(
      0,
      (sum, item) => sum + (item['score'] as int),
    );

    return Card(
      color: panel,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'RÚBRICA DE RAZONAMIENTO',
                    style: TextStyle(
                      color: teal,
                      fontWeight: FontWeight.bold,
                      fontSize: 9,
                    ),
                  ),
                ),
                Text(
                  '${total}/10 puntos',
                  style: const TextStyle(
                    color: Color(0xFFE4BD72),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: total / 10,
                minHeight: 5,
                backgroundColor: navy,
                valueColor: const AlwaysStoppedAnimation<Color>(teal),
              ),
            ),
            const SizedBox(height: 7),
            for (final item in criteria) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    (item['score'] as int) > 0
                        ? Icons.check_circle_outline
                        : Icons.radio_button_unchecked,
                    color: (item['score'] as int) > 0 ? teal : muted,
                    size: 13,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item['title']} · ${item['score']}/2',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 9,
                          ),
                        ),
                        Text(
                          item['detail'] as String,
                          style: const TextStyle(
                            color: muted,
                            fontSize: 8,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
            ],
            const Text(
              'La puntuación mide la calidad de tu explicación, no si acertaste el movimiento posterior. Todos los datos son ficticios.',
              style: TextStyle(
                color: muted,
                fontSize: 8,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'La detección usa palabras clave como pistas: comprueba siempre que tu explicación realmente justifique cada criterio.',
              style: TextStyle(color: muted, fontSize: 8),
            ),
          ],
        ),
      ),
    );
  }

  void _buy() {
    final cost = _quantity * _price;
    if (cost > _cash) {
      setState(() {
        _feedbackTitle = 'Operación no realizada';
        _feedback = 'El importe ficticio supera el saldo disponible de la cuenta demo. Reduce la cantidad para que el ejercicio respete el límite del balance.';
      });
      return;
    }
    final oldUnits = _openUnits;
    final totalUnits = oldUnits + _quantity;
    final entry = oldUnits == 0
        ? _price
        : ((_averageEntry * oldUnits) + (_price * _quantity)) / totalUnits;
    final explanation = _evaluate('Compra', _price, _quantity.toDouble());
    setState(() {
      _cash -= cost;
      _averageEntry = entry;
      _openUnits = totalUnits;
      _lastAction = 'Compra simulada · $_quantity unidades';
      _history.add(_lastAction + ' · ' + _price.toStringAsFixed(5));
      _feedbackTitle = 'Evaluación de la compra';
      _feedback = explanation;
    });
  }

  void _sell() {
    if (_openUnits <= 0) return;
    final quantity = math.min(_quantity.toDouble(), _openUnits).toDouble();
    final proceeds = quantity * _price;
    final explanation = _evaluate('Venta', _price, quantity);
    setState(() {
      _cash += proceeds;
      _openUnits -= quantity;
      if (_openUnits <= 0.0000001) {
        _openUnits = 0;
        _averageEntry = 0;
      }
      _lastAction = 'Venta simulada · ${quantity.toStringAsFixed(0)} unidades';
      _history.add(_lastAction + ' · ' + _price.toStringAsFixed(5));
      _feedbackTitle = 'Evaluación de la venta';
      _feedback = explanation;
    });
  }

  void _resetAccount() {
    setState(() {
      _cash = _initialBalance;
      _openUnits = 0;
      _averageEntry = 0;
      _quantity = 1000;
      _lastAction = 'Cuenta demo reiniciada';
      _history.clear();
      _feedbackTitle = 'Cuenta restablecida';
      _feedback = 'El saldo ficticio volvió a 1,000,000 USD y se cerró la posición de práctica. El historial de esta sesión se reinició.';
      _reasonController.clear();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _reasonController.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = _price;
    return Scaffold(
      backgroundColor: navy,
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 8, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      IconButton(
                        tooltip: 'Salir del simulador',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const Expanded(child: Text('EDUTRADING · SIMULADOR DEMO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1.0))),
                      TextButton.icon(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (_) => _SimulatorGuideDialog(
                            topics: widget.topics,
                            scenarios: widget.scenarios,
                          ),
                        ),
                        icon: const Icon(Icons.school_outlined, size: 16),
                        label: const Text('TUTORIAL COMPLETO', style: TextStyle(fontSize: 10)),
                      ),
                    ]),
                    Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(current.toStringAsFixed(5), style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
                      const SizedBox(width: 10),
                      Text('Vela #$_candleNumber', style: const TextStyle(color: teal, fontSize: 11)),
                      const Spacer(),
                      Text(_playing ? 'EN MOVIMIENTO' : 'EN PAUSA', style: TextStyle(color: _playing ? teal : muted, fontSize: 10, fontWeight: FontWeight.bold)),
                    ]),
                    const SizedBox(height: 4),
                    const Text('OHLC sintético · cada vela representa un intervalo ficticio', style: TextStyle(color: muted, fontSize: 10)),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.all(6),
                        child: CustomPaint(
                          painter: _DemoChartPainter(List<_Candle>.unmodifiable(_candles)),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      Expanded(child: OutlinedButton.icon(
                        onPressed: _togglePlayback,
                        icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
                        label: Text(_playing ? 'Pausar' : 'Iniciar movimiento'),
                      )),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(onPressed: _appendCandle, icon: const Icon(Icons.skip_next), label: const Text('Siguiente vela')),
                    ]),
                  ],
                ),
              ),
            ),
            Container(width: 1, color: const Color(0xFF334155)),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 12, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Expanded(child: Text('CUENTA DEMO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, letterSpacing: 1))),
                      IconButton(
                        tooltip: 'Reiniciar cuenta demo',
                        onPressed: _resetAccount,
                        icon: const Icon(Icons.restart_alt, color: muted, size: 20),
                      ),
                    ]),
                    Text(_formatMoney(_cash), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
                    const Text('Saldo disponible', style: TextStyle(color: muted, fontSize: 10)),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(child: _accountMetric('Patrimonio', _formatMoney(_equity))),
                      const SizedBox(width: 8),
                      Expanded(child: _accountMetric('P/L total', _formatMoney(_equity - _initialBalance))),
                    ]),
                    const SizedBox(height: 8),
                    Row(children: [
                      const Text('Cantidad', style: TextStyle(color: muted, fontSize: 11)),
                      const Spacer(),
                      DropdownButton<int>(
                        value: _quantity,
                        dropdownColor: panel,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                        items: const [1000, 2500, 5000, 10000].map((v) => DropdownMenuItem(value: v, child: Text('$v'))).toList(),
                        onChanged: (v) => setState(() => _quantity = v ?? 1000),
                      ),
                    ]),
                    Row(children: [
                      Expanded(child: FilledButton(
                        onPressed: _buy,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF168C69), padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: const Text('COMPRAR'),
                      )),
                      const SizedBox(width: 8),
                      Expanded(child: FilledButton(
                        onPressed: _openUnits > 0 ? _sell : null,
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFFB84C59), padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: const Text('VENDER'),
                      )),
                    ]),
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          Text('Posición abierta: ${_openUnits.toStringAsFixed(0)} unidades', style: const TextStyle(color: muted, fontSize: 10)),
                          const SizedBox(height: 4),
                          Text(_lastAction, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10)),
                          if (_history.isNotEmpty) Text('HISTORIAL · ${_history.reversed.take(2).join(' | ')}', maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 8)),
                          const SizedBox(height: 5),
                          const Text('¿POR QUÉ REALIZAS ESTA OPERACIÓN?', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9)),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _reasonController,
                            maxLines: 2,
                            minLines: 2,
                            style: const TextStyle(fontSize: 11, color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Describe qué dato del gráfico observaste...',
                              hintStyle: const TextStyle(color: muted, fontSize: 10),
                              filled: true,
                              fillColor: panel,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.all(7),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(_feedbackTitle, style: const TextStyle(color: Color(0xFFE4BD72), fontWeight: FontWeight.bold, fontSize: 10)),
                          const SizedBox(height: 3),
                          Text(_feedback, style: const TextStyle(color: muted, fontSize: 10, height: 1.3)),
                          _buildZoneAnalysis(),
                          _buildChartConsistency(),
                          _buildReasoningRubric(),
                          const SizedBox(height: 6),
                          const Text('Datos ficticios. Modelo simplificado: no incluye volumen, diferencial, comisiones ni deslizamiento. Sin conexión a mercados o brokers.', style: TextStyle(color: muted, fontSize: 8)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _accountMetric(String label, String value) => Container(
    padding: const EdgeInsets.all(7),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(8)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: muted, fontSize: 9)),
      const SizedBox(height: 3),
      Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()])),
    ]),
  );
}



class _SimulatorGuideDialog extends StatelessWidget {
  const _SimulatorGuideDialog({
    required this.topics,
    required this.scenarios,
  });

  final List<_MarketTopic> topics;
  final List<_PracticeScenario> scenarios;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return Dialog(
      backgroundColor: navy,
      insetPadding: const EdgeInsets.all(14),
      child: SizedBox(
        width: screen.width * 0.96,
        height: screen.height * 0.92,
        child: DefaultTabController(
          length: 4,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 8, 4),
                child: Row(children: [
                  const Icon(Icons.school_outlined, color: teal),
                  const SizedBox(width: 9),
                  const Expanded(child: Text('CENTRO DE APRENDIZAJE DEL SIMULADOR', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 13))),
                  IconButton(
                    tooltip: 'Cerrar tutorial',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ]),
              ),
              TabBar(
                isScrollable: true,
                tabs: [
                  const Tab(text: 'Cómo funciona'),
                  Tab(text: 'Temas del laboratorio · ${topics.length}'),
                  Tab(text: 'Escenarios prácticos · ${scenarios.length}'),
                  const Tab(text: 'Zonas y razonamiento'),
                ],
              ),
              Expanded(
                child: TabBarView(children: [
                  _buildOverview(),
                  _buildTopics(),
                  _buildScenarios(),
                  _buildZoneLessons(),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverview() => ListView(
    padding: const EdgeInsets.all(14),
    children: const [
      Text('Aprende usando el mismo entorno donde practicas', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('Este recorrido explica cada zona del terminal. Los valores, precios y resultados son inventados para practicar lectura de datos y razonamiento; no representan un mercado real.', style: TextStyle(color: muted, height: 1.4)),
      SizedBox(height: 12),
      _GuideCard(title: '1. Gráfico de velas', body: 'Cada vela representa un intervalo ficticio. El cuerpo une apertura y cierre; la mecha superior marca el máximo y la inferior el mínimo. Una vela verde cierra por encima de su apertura; una roja, por debajo. El color no predice la vela siguiente.'),
      _GuideCard(title: '2. Precio y escala', body: 'El número grande muestra el último cierre generado. La escala vertical permite comparar niveles y la secuencia horizontal conserva las velas recientes. La ventana avanza continuamente y mantiene visibles las últimas 72 velas.'),
      _GuideCard(title: '3. Movimiento del mercado simulado', body: 'Iniciar movimiento agrega velas automáticamente; Pausar detiene el reloj y Siguiente vela avanza una sola vez. La serie sintética alterna variaciones, rangos y cambios de volatilidad. No descarga cotizaciones externas.'),
      _GuideCard(title: '4. Cuenta demo', body: 'Comienzas con 1,000,000 USD ficticios. Saldo disponible es el efectivo restante; patrimonio suma el efectivo y el valor actual de la posición abierta. P/L total compara el patrimonio con el capital inicial.'),
      _GuideCard(title: '5. Cantidad', body: 'El selector define cuántas unidades ficticias se usan en cada acción. El simulador comprueba que el importe no supere el saldo disponible. La cantidad es una variable del ejercicio, no una recomendación de tamaño.'),
      _GuideCard(title: '6. Comprar y vender', body: 'COMPRAR abre o aumenta una posición larga de práctica al último precio sintético. VENDER reduce o cierra esa posición; no permite abrir posiciones cortas. El efectivo y el patrimonio se actualizan con el movimiento simulado.'),
      _GuideCard(title: '7. Posición e historial', body: 'La posición abierta indica las unidades que continúan en el ejercicio. El historial registra las últimas acciones y el precio simulado asociado. Reiniciar cuenta restablece el capital y elimina la posición e historial de esta sesión.'),
      _GuideCard(title: '8. Evaluador pedagógico', body: 'Antes de actuar, escribe qué observaste y por qué. El evaluador contrasta tu explicación con el tramo reciente, identifica si coincide con la dirección observada y señala cuando faltan evidencias. Coincidir con el movimiento reciente no significa que una decisión sea correcta ni garantiza continuidad.'),
      _GuideCard(title: '9. Práctica y revisión', body: 'Usa los temas y escenarios de las otras pestañas para aprender conceptos, responder preguntas y revisar explicaciones. Describe datos, periodo, límites de la muestra y qué evidencia podría contradecir tu interpretación.'),
      _GuideCard(title: '10. Límites del entorno', body: 'No hay conexión con brokers, cuentas bancarias, órdenes reales, apalancamiento ni cotizaciones en vivo. El modelo tampoco calcula volumen, diferencial entre cotizaciones, comisiones, deslizamiento ni profundidad. El patrimonio y el P/L son resultados de un ejercicio simplificado, no una representación completa de ejecución o rendimientos reales.'),
    ],
  );

  Widget _buildZoneLessons() => ListView(
    padding: const EdgeInsets.all(14),
    children: const [
      Text('No existen puntos universales de compra o venta', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('Esta guía enseña a interpretar escenarios ficticios, no a seguir señales. Una zona solo aporta contexto; nunca garantiza lo que ocurrirá después.', style: TextStyle(color: muted, height: 1.4)),
      SizedBox(height: 12),
      _GuideCard(title: '1. Parte baja: qué investigar', body: 'Compara mínimos anteriores, posibles rechazos y cierres posteriores. Se estudia porque permite describir dónde el precio encontró oposición en el pasado. No basta para concluir que sea una oportunidad: el nivel puede romperse y la muestra puede ser insuficiente.'),
      _GuideCard(title: '2. Parte alta: qué investigar', body: 'Compara máximos anteriores, retrocesos y cierres posteriores. Se estudia porque muestra dónde el avance encontró oposición en el pasado. No basta para concluir que el precio vaya a caer: puede superar el nivel o continuar moviéndose.'),
      _GuideCard(title: '3. Zona intermedia: por qué esperar', body: 'Cuando el valor está en medio de un rango, puede no existir una referencia clara. El estudiante debe explicar qué información falta y por qué una conclusión prudente puede ser no realizar ninguna acción ficticia.'),
      _GuideCard(title: '4. Confirmación y contradicción', body: 'Una hipótesis mejora cuando puede indicar qué observaciones la apoyarían y cuáles la invalidarían. Compara varios intervalos, revisa la calidad de los datos y evita seleccionar solo las velas que confirman una idea.'),
      _GuideCard(title: '5. Riesgo de falsas rupturas', body: 'Una salida breve de un rango seguida de un regreso puede parecer una ruptura y luego fallar. Analiza duración, cierres, continuidad y datos faltantes. Ningún criterio aislado elimina la incertidumbre.'),
      _GuideCard(title: '6. Por qué no comprar ni vender', body: 'No concluyas cuando el gráfico sea confuso, la volatilidad cambie bruscamente, falten datos, los costos hipotéticos no estén incluidos o la explicación dependa de una sola vela. Reconocer la falta de evidencia es una habilidad central.'),
      _GuideCard(title: '7. Explica siempre el porqué', body: 'En cada ejercicio registra: qué observaste, en qué intervalo, qué interpretación propones, qué evidencia la contradice y qué dato adicional necesitarías. El resultado posterior no convierte automáticamente una hipótesis en un buen razonamiento.'),
    ],
  );

  Widget _buildTopics() => ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: topics.length,
    itemBuilder: (context, index) {
      final topic = topics[index];
      return Card(
        color: panel,
        child: ExpansionTile(
          leading: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFF21483F),
            child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
          ),
          title: Text(topic.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          subtitle: Text(topic.explanation, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            Align(alignment: Alignment.centerLeft, child: Text(topic.explanation, style: const TextStyle(fontSize: 11, height: 1.4))),
            const SizedBox(height: 8),
            const Align(alignment: Alignment.centerLeft, child: Text('CÓMO ESTUDIARLO', style: TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9))),
            const SizedBox(height: 4),
            Align(alignment: Alignment.centerLeft, child: Text(topic.practice, style: const TextStyle(color: muted, fontSize: 11, height: 1.4))),
          ],
        ),
      );
    },
  );

  Widget _buildScenarios() => ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: scenarios.length,
    itemBuilder: (context, index) {
      final scenario = scenarios[index];
      return Card(
        color: panel,
        child: ExpansionTile(
          leading: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFF21483F),
            child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
          ),
          title: Text(scenario.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          subtitle: Text(scenario.prompt, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            Align(alignment: Alignment.centerLeft, child: Text(scenario.prompt, style: const TextStyle(fontSize: 11, height: 1.4))),
            const SizedBox(height: 7),
            ...List.generate(scenario.options.length, (optionIndex) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(
                  optionIndex == scenario.correct ? Icons.check_circle_outline : Icons.circle_outlined,
                  size: 14,
                  color: optionIndex == scenario.correct ? teal : muted,
                ),
                const SizedBox(width: 7),
                Expanded(child: Text(scenario.options[optionIndex], style: const TextStyle(fontSize: 10))),
              ]),
            )),
            const SizedBox(height: 5),
            Align(alignment: Alignment.centerLeft, child: Text('EXPLICACIÓN', style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 9))),
            const SizedBox(height: 3),
            Align(alignment: Alignment.centerLeft, child: Text(scenario.explanation, style: const TextStyle(color: muted, fontSize: 11, height: 1.4))),
          ],
        ),
      );
    },
  );
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Card(
    color: panel,
    margin: const EdgeInsets.only(bottom: 8),
    child: Padding(
      padding: const EdgeInsets.all(11),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: teal, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 5),
        Text(body, style: const TextStyle(fontSize: 11, height: 1.4)),
      ]),
    ),
  );
}

class _DemoChartPainter extends CustomPainter {
  const _DemoChartPainter(this.candles);
  final List<_Candle> candles;

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty || size.width < 20 || size.height < 20) return;
    const pad = 8.0;
    final minValue = candles.map((c) => c.low).reduce(math.min).toDouble();
    final maxValue = candles.map((c) => c.high).reduce(math.max).toDouble();
    final range = math.max(maxValue - minValue, 0.00001).toDouble();
    final scalePad = range * 0.12;
    final minY = minValue - scalePad;
    final maxY = maxValue + scalePad;
    final chart = Rect.fromLTWH(pad, pad, size.width - pad * 2, size.height - pad * 2);
    final grid = Paint()..color = const Color(0xFF304055)..strokeWidth = 0.7;
    for (var i = 0; i <= 4; i++) {
      final y = chart.top + chart.height * i / 4;
      canvas.drawLine(Offset(chart.left, y), Offset(chart.right, y), grid);
    }
    double yFor(double value) => chart.bottom - ((value - minY) / (maxY - minY)) * chart.height;
    final step = chart.width / candles.length;
    for (var i = 0; i < candles.length; i++) {
      final c = candles[i];
      final x = chart.left + step * (i + 0.5);
      final color = c.close >= c.open ? const Color(0xFF35C99A) : const Color(0xFFE46F78);
      final paint = Paint()..color = color..strokeWidth = 1.1;
      canvas.drawLine(Offset(x, yFor(c.high)), Offset(x, yFor(c.low)), paint);
      final top = math.min(yFor(c.open), yFor(c.close)).toDouble();
      final bottom = math.max(yFor(c.open), yFor(c.close)).toDouble();
      canvas.drawRect(Rect.fromLTRB(x - step * 0.3, top, x + step * 0.3, math.max(bottom, top + 1.2).toDouble()), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DemoChartPainter oldDelegate) => oldDelegate.candles != candles;
}

class _Notice extends StatelessWidget {
  const _Notice({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: const Color(0xFF302A1C), borderRadius: BorderRadius.circular(12)),
    child: Text(text, style: const TextStyle(color: Color(0xFFE8D7A8), fontSize: 12)),
  );
}
