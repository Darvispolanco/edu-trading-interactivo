# EduTrading Interactivo

Aplicación Flutter de educación financiera y alfabetización sobre criptomonedas, blockchain, volatilidad, lectura descriptiva de datos, seguridad digital y prevención de estafas.

## Enfoque de seguridad
- Contenido educativo, no asesoramiento financiero.
- El laboratorio utiliza gráficos y velas de un mercado ficticio para enseñar lectura descriptiva; no ejecuta órdenes ni simula decisiones operativas.
- No se conecta a exchanges, wallets ni cuentas financieras.
- No proporciona señales, puntos de entrada/salida ni recomendaciones operativas.
- Incluye criterios educativos para evaluar la seguridad y transparencia de plataformas, sin declarar una app como universalmente segura ni recomendar dónde operar.
- Las reseñas y puntuaciones de Google Play se tratan como opiniones, no como pruebas de seguridad.
- La guía no es un registro regulatorio en tiempo real: la autorización debe comprobarse en fuentes oficiales del país.
- Los ejemplos de datos son ficticios y sirven únicamente para aprender a describir variaciones.
- El progreso académico se guarda localmente en el dispositivo.

## Requisitos y ejecución
Instala Flutter estable y ejecuta. Para generar también el icono de la aplicación en Android, crea primero la plataforma y aplica el recurso de marca:

```bash
flutter create --platforms=android .
python3 tool/install_android_icon.py
flutter pub get
flutter analyze
flutter test
flutter run
```

## Contenido
1. Fundamentos financieros.
2. Blockchain.
3. Información de mercado y lectura descriptiva.
4. Riesgos y protección.
5. Pensamiento crítico.
6. Evaluación integradora.
7. Guía para evaluar plataformas: autorización local, seguridad de cuenta, custodia, retiros, transparencia y reseñas de Google Play.

## Estado
La aplicación contiene navegación, seis módulos y 126 lecciones con explicaciones ampliadas, diccionario ampliado con 14 conceptos adicionales, laboratorio de mercado ficticio con gráfico de velas japonesas, reproducción controlada de movimientos sintéticos, avance manual de velas, noventa y siete temas de análisis contextual, profesor integrado sobre el gráfico y registro local de temas explorados, evaluación de setenta preguntas y seguimiento local del progreso. El contenido aborda presupuesto y ahorro, blockchain, calidad de datos, riesgos de contraparte, prevención de fraudes y pensamiento crítico, inflación, gobernanza, diferencial de cotizaciones, ingeniería social y conflictos de interés, flujo de caja, mecanismos de consenso, calidad de datos, privacidad digital y pensamiento probabilístico, costo de oportunidad, auditorías de código, profundidad de mercado, autenticación multifactor y sesgos de selección, planificación de metas, oráculos, deslizamiento, seguridad de dispositivos, correlación frente a causalidad, deuda e intereses, puentes entre cadenas, fuentes primarias y secundarias, recuperación de cuentas, representatividad de muestras, investigación de afirmaciones virales, protección del consumidor, gobernanza y concentración de poder, lectura crítica de métricas, permisos de aplicaciones, falacias de autoridad y detección de conflictos de interés, clasificación de gastos fijos y variables, finalidad y reorganizaciones de bloques, calidad de datos faltantes, fraudes de soporte técnico, intervalos de estimación y verificación de identidad de entidades, registros tributarios, privacidad en cadenas públicas, estadística descriptiva, seguridad en dispositivos compartidos, sesgo de autoselección y evaluación de noticias sobre ciberincidentes. La narración accesible podrá incorporarse en una etapa posterior.

**Aviso:** no es una plataforma de inversión ni de operaciones financieras. Los ejemplos no representan precios actuales ni predicen resultados.

Nuevos temas: fondo para imprevistos, estándares de tokens, frecuencia de muestreo, garantías del consumidor, tasas base y clasificación de gastos previstos e imprevistos.

Ampliación: interés simple y compuesto, oferta de tokens, puntos porcentuales, comisiones, ejes truncados y análisis de informes.

Ampliación: inflación nominal y real, correcciones de registros, ajuste estacional, renovación de servicios, exactitud y precisión, y comparación de ingresos y precios. Las lecciones son educativas y no proporcionan instrucciones operativas.

Ampliación: presupuesto anual, identificadores de transacciones, revisiones de datos, reembolsos, intervalos de confianza y análisis de informes provisionales.

Ampliación: depreciación contable, marcas de tiempo, índices con base 100, conservación de comprobantes, definiciones operativas y comparación de indicadores. Total: 108 de 120 lecciones previstas (90 %).

Ampliación: balance personal y patrimonio neto, bifurcaciones de protocolo, zonas horarias en datos de cierre, continuidad de servicios, trazabilidad de evidencia y un caso integrador de balance. Total: 114 de 120 lecciones previstas (95 %), con 55 preguntas de evaluación.


Contenido completado: 126 lecciones únicas en seis módulos y 70 preguntas de evaluación. Los últimos temas incluyen liquidez y solvencia, redes permisionadas, normalización de datos, dependencias de proveedores, hipótesis comprobables y revisión crítica de informes de reservas ficticios. El material es educativo y no ofrece recomendaciones ni instrucciones para operar en mercados.


**Ampliación de evaluación:** se incorporaron 12 preguntas nuevas, sin añadir lecciones duplicadas. Evalúan privacidad en cadenas públicas, comparabilidad de indicadores, planificación de gastos anuales, diferencias entre cancelación y reembolso, alcance de auditorías, marcas de tiempo, datos provisionales, límites de informes de reservas, seguridad en dispositivos compartidos, solvencia, falsabilidad y dependencia de proveedores. Total actualizado: 70 preguntas.


**Ampliación del diccionario:** se incorporaron 14 términos no repetidos: hash criptográfico, nodo, bloque, árbol de Merkle, dirección pública, custodia, prueba de reservas, pasivo, patrimonio neto, valor nominal, valor real, tipo de cambio, riesgo sistémico y diversificación. Sus definiciones explican alcance y límites; no constituyen instrucciones para operar ni recomendaciones financieras.


## Laboratorio de mercado simulado
El antiguo laboratorio de doce preguntas fue sustituido por una terminal didáctica interactiva. Incluye velas japonesas generadas localmente, reproducción y avance manual de una serie ficticia, zonas históricas ilustrativas y ocho explicaciones contextuales: velas, tendencia, soporte, resistencia, rupturas falsas, consolidación, volatilidad y temporalidades/noticias. El profesor explica qué muestra cada patrón, qué información falta y por qué una observación no constituye una certeza. No hay órdenes, señales de compra/venta, activos reales ni conexión con proveedores de mercado.


## Práctica guiada del laboratorio
Se añadió una secuencia interactiva de cinco casos de interpretación visual: rango de una vela, tendencia histórica, consolidación, posible ruptura falsa y datos incompletos. Cada caso vincula la pregunta con el tema correspondiente del gráfico, ofrece cuatro interpretaciones, corrige la respuesta con una explicación contextual y permite reintentar o avanzar. El marcador de sesión distingue aciertos y ejercicios respondidos; no registra operaciones, no crea órdenes ni representa resultados de inversión. Se agregó una prueba de widget para verificar la respuesta, la explicación y el avance al siguiente caso.


**Nueva ampliación curricular:** se añadieron seis lecciones originales sobre concentración financiera, respaldo y riesgo de paridad de stablecoins, brechas en series de datos, dependencia concentrada, sesgo retrospectivo y límites de las simulaciones históricas. También se incorporaron cinco términos al diccionario. Total: 126 lecciones únicas en seis módulos; se mantienen las 70 preguntas de evaluación existentes.


**Ampliación del laboratorio:** se añadieron cinco temas y cinco escenarios inéditos sobre lectura de cuerpo y mechas, marcos temporales, procedencia del volumen, diferencial y costes, y atribución causal de noticias. La práctica guiada pasa de cinco a quince casos. También se corrigió la ubicación de una prueba de widget que había quedado anidada fuera de la función principal de tests.


**Ampliación avanzada del laboratorio:** se añadieron cinco temas y cinco escenarios multivariable no repetidos: comparación normalizada de series con bases distintas, correlación frente a causalidad, sesgo de autoselección, cobertura y profundidad de datos, y discrepancias entre proveedores. Los casos incluyen información incompleta o contradictoria y enseñan cuándo suspender una conclusión y pedir metadatos antes de interpretar. Total del laboratorio: 32 temas y 30 escenarios guiados.

**Ayuda contextual con bombilla:** cada tema del profesor y cada escenario de práctica incorpora un icono de ayuda. En los temas explica qué se observa y cómo analizarlo; en los ejercicios ofrece una pista basada en el tema relacionado sin revelar la respuesta. La ayuda se abre bajo demanda, no interrumpe el simulador y funciona con datos sintéticos.

**Ayuda automática contextual:** al abrir el laboratorio aparece una orientación inicial discreta. Al cambiar de tema o avanzar a un nuevo ejercicio, la tarjeta se actualiza con una observación relevante; permite abrir la explicación completa o cerrarla. No usa ventanas emergentes automáticas, no bloquea el gráfico y no revela respuestas de los ejercicios.

**Ampliación de integridad y lectura avanzada:** se incorporaron cinco temas y cinco ejercicios nuevos sobre marcas de tiempo y zonas horarias, ajustes por eventos corporativos, escalas lineales/logarítmicas, calendarios de sesión y sensibilidad de indicadores derivados. La ampliación incluye validación de referencias temporales, metodologías y transformaciones de datos; no ofrece señales ni instrucciones operativas.

**Ampliación estadística del laboratorio:** se añadieron cinco temas y cinco ejercicios inéditos sobre forma de distribuciones, investigación de valores atípicos, suavizado descriptivo, variabilidad muestral e interpretación de pruebas de hipótesis. Los ejercicios exigen revisar supuestos, contexto y limitaciones; no generan señales ni decisiones operativas. Total histórico antes de la ampliación actual: 37 temas y 35 escenarios guiados.

**Ampliación de medición e inferencia estadística:** se incorporaron cinco temas y cinco ejercicios sobre percentiles y rango intercuartílico, varianza y desviación estándar, modelos de probabilidad, intervalos de confianza y comparaciones múltiples. Se enfatizan supuestos, unidades, cobertura y riesgo de falsos positivos. Total histórico antes de la ampliación actual: 37 temas y 35 escenarios guiados.


**Ampliación de series temporales y regresión descriptiva:** se incorporaron cinco temas y cinco ejercicios originales sobre autocorrelación, estacionalidad, límites de extrapolación, variables omitidas y diagnóstico de residuos. Los casos trabajan con series ficticias y se centran en supuestos, calidad de datos y límites de interpretación; no generan pronósticos operativos ni instrucciones de compra o venta. Total actualizado del laboratorio: 37 temas y 35 escenarios guiados.


**Ampliación de estabilidad temporal y calidad de datos:** se agregaron cinco temas y cinco escenarios sobre estacionariedad, cambios estructurales, mecanismos de datos ausentes, interpolación e imputación documentada y bootstrap. Los ejercicios enseñan a reconocer supuestos, sesgos y límites de los métodos estadísticos. Total actualizado del laboratorio: 47 temas y 45 escenarios guiados.


**Laboratorio: 47 temas y 45 escenarios guiados.** Se añadieron estandarización de variables, error de medición y calibración, validación cruzada, sobreajuste y generalización, y métricas de error descriptivo. Los ejercicios trabajan con interpretación estadística, sin ejecución de operaciones.


**Laboratorio: 52 temas y 50 escenarios guiados.** Se añadieron sesgo de selección, paradoja de Simpson, correlación parcial, potencia estadística y tamaño del efecto. Los ejercicios se centran en interpretación de muestras e inferencia, sin señales ni operaciones reales.


**Laboratorio: 57 temas y 55 escenarios guiados.** Se añadieron intervalos de predicción, heterocedasticidad, colinealidad, cobertura simultánea y sensibilidad a supuestos. Son ejercicios de interpretación estadística, sin señales operativas.


**Laboratorio: 62 temas y 60 escenarios guiados.** Se incorporaron autocorrelación parcial, pruebas de permutación, estimación de densidad, sesgo de supervivencia y datos censurados. Los ejercicios son descriptivos y no generan señales operativas.


**Ampliación estadística del laboratorio:** se añadieron cinco temas y cinco prácticas guiadas originales sobre agregación y composición de grupos, denominadores y tasas comparables, estimadores robustos, versiones históricas de datos y ventanas de eventos. Cada escenario exige revisar método, contexto y límites de atribución. Total actualizado: 67 temas y 65 escenarios guiados; todos utilizan datos ficticios y no generan señales ni instrucciones operativas.


**Ampliación y corrección del laboratorio:** se corrigieron dos separadores Dart que impedían el análisis estático. Se añadieron cinco temas y cinco escenarios inéditos sobre fuga de información, sesgo de anticipación, frecuencia y agregación, valores nominales y reales, y consistencia de unidades. Total: 72 temas y 70 escenarios guiados. El material mantiene un enfoque de análisis de datos ficticios, sin operaciones reales ni señales.


**Ampliación de medición y calidad estadística:** se incorporaron cinco temas y cinco escenarios inéditos sobre sesgo de medición diferencial, redondeo y precisión numérica, propagación de incertidumbre, falacia ecológica y privacidad estadística. Se añadió ayuda contextual para cada tema y una prueba de widgets que verifica la presencia del contenido. Total del laboratorio: **77 temas y 76 escenarios guiados**. Se corrigieron separadores Dart defectuosos detectados por CI; todos los ejercicios siguen siendo simulaciones educativas con datos ficticios, sin operaciones reales ni señales de compra o venta.


**Ampliación del laboratorio sobre series históricas y lectura de gráficos:** se agregaron cinco temas y cinco escenarios originales: rendimiento simple y periodo de referencia, rendimientos compuestos, drawdown histórico, ejes truncados y elección de intervalos en histogramas. Cada tema incorpora explicación y ayuda contextual; los escenarios usan datos ficticios y evalúan interpretación, no decisiones operativas. Total actualizado: **82 temas y 81 escenarios guiados**.


**Ampliación de evaluación metodológica:** se añadieron cinco temas y cinco escenarios inéditos sobre selección de referencias comparables, cambios en la población de referencia, pruebas de estrés frente a pronósticos, reproducibilidad con semillas aleatorias y linaje de transformaciones de datos. Cada tema incorpora explicación y ayuda contextual. Total actualizado del laboratorio: **87 temas y 86 escenarios guiados**. Los casos usan datos ficticios y evalúan comprensión metodológica; no incluyen operaciones reales, señales ni recomendaciones.


**Ampliación de evaluación de clasificadores:** se incorporaron cinco temas y cinco escenarios originales sobre matrices de confusión, precisión positiva y exhaustividad, falsos positivos y negativos, calibración de probabilidades y cambios en las etiquetas de referencia. Cada tema incluye explicación y ayuda contextual; los ejemplos son ficticios y evalúan métricas, no decisiones operativas. Total actualizado: **92 temas y 91 escenarios guiados**.


**Ampliación de evaluación de clasificación:** se añadieron cinco temas y cinco escenarios originales sobre cambio de prevalencia, desplazamiento de variables, promedios macro y micro, métricas dependientes del umbral y líneas base. Se incorporó ayuda contextual y una prueba de widgets. Total actualizado: **97 temas y 95 escenarios guiados**. Todos los ejemplos son ficticios y de evaluación estadística; no producen señales ni instrucciones de operación.


**Ampliación de validación y calidad de etiquetas:** se incorporaron cinco temas y cinco escenarios originales sobre validación cruzada agrupada y anidada, acuerdo entre evaluadores, ruido en etiquetas y evaluación desglosada por subgrupos sintéticos. Se añadió ayuda contextual y cobertura de widgets. Total actualizado: **102 temas y 100 escenarios guiados**. Los ejemplos usan datos ficticios, categorías no sensibles y evaluación metodológica; no generan señales ni instrucciones de operación.


## Identidad visual e icono Android
El icono de EduTrading Interactivo combina un birrete, un libro abierto y barras de datos sintéticos en azul marino, azul y dorado. GitHub Actions lo instala en los recursos Android después de generar el proyecto nativo, de modo que aparece como icono de la aplicación en el APK y en la pantalla previa a la instalación. Para una compilación local, ejecuta primero `flutter create --platforms=android .` y después `python3 tool/install_android_icon.py`.
