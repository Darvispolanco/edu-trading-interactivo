class CourseModule {
  const CourseModule({
    required this.title,
    required this.description,
    required this.lessons,
  });

  final String title;
  final String description;
  final List<String> lessons;
}

const courseCatalog = <CourseModule>[
  CourseModule(
    title: 'Fundamentos de criptomonedas',
    description: 'Comprende blockchain, activos digitales y seguridad.',
    lessons: [
      'Qué es una criptomoneda y qué problema intenta resolver',
      'Blockchain: bloques, consenso y registros distribuidos',
      'Bitcoin: oferta, minería y transacciones',
      'Ethereum, contratos inteligentes y tokens',
      'Wallets, claves privadas y seguridad',
      'Stablecoins: utilidad y riesgo de perder la paridad',
    ],
  ),
  CourseModule(
    title: 'Lectura de gráficos',
    description: 'Aprende a describir el precio con datos visibles.',
    lessons: [
      'Apertura, cierre, máximo y mínimo de una vela',
      'Marcos temporales y perspectiva',
      'Tendencias alcistas, bajistas y laterales',
      'Soportes y resistencias como zonas',
      'Volumen y límites de su interpretación',
    ],
  ),
  CourseModule(
    title: 'Análisis técnico',
    description: 'Estructura, indicadores y confirmaciones.',
    lessons: [
      'Máximos y mínimos relevantes',
      'Medias móviles: cálculo y retraso',
      'RSI y momentum',
      'MACD y cruces con contexto',
      'Rupturas, retrocesos y falsas rupturas',
      'Patrones gráficos y límites estadísticos',
    ],
  ),
  CourseModule(
    title: 'Análisis fundamental',
    description: 'Investiga el proyecto y sus fundamentos.',
    lessons: [
      'Equipo, propósito, tecnología y adopción',
      'Tokenomics, emisión y desbloqueos',
      'Liquidez, actividad y métricas on-chain',
      'Noticias y factores macroeconómicos',
      'Fraudes, promesas irreales y manipulación',
    ],
  ),
  CourseModule(
    title: 'Gestión del riesgo y psicología',
    description: 'Comprende exposición, incertidumbre y disciplina.',
    lessons: [
      'Volatilidad y riesgo de pérdida',
      'Tamaño de posición y pérdida hipotética',
      'Relación riesgo/beneficio',
      'Stop loss, deslizamiento y límites',
      'Apalancamiento y liquidación',
      'Sesgos, impulsividad y registro de decisiones',
    ],
  ),
  CourseModule(
    title: 'Práctica avanzada',
    description: 'Evalúa hipótesis en escenarios controlados.',
    lessons: [
      'Replay sin acceso a velas futuras',
      'Prueba de hipótesis y registro',
      'Rachas, tamaño de muestra y probabilidad',
      'Comparación de estrategias con reglas consistentes',
      'Evaluación final de conocimientos',
    ],
  ),
];

const glossary = <String, String>{
  'Activo': 'Recurso digital o financiero que puede tener un valor de mercado.',
  'Blockchain': 'Registro distribuido que agrupa transacciones en bloques enlazados.',
  'Bitcoin (BTC)': 'Criptoactivo y red descentralizada con emisión programada.',
  'Comisión': 'Costo aplicado a una operación; en la demo se simula al 0.10%.',
  'Liquidez': 'Facilidad para intercambiar un activo sin alterar demasiado su precio.',
  'Volatilidad': 'Medida de cuánto fluctúa el precio durante un periodo.',
  'Soporte': 'Zona donde históricamente apareció interés comprador.',
  'Resistencia': 'Zona donde históricamente apareció interés vendedor.',
  'Stop loss': 'Orden hipotética de salida para limitar una pérdida; no garantiza el precio de ejecución.',
  'Tokenomics': 'Diseño económico de un token: oferta, distribución, emisión y utilidad.',
};
