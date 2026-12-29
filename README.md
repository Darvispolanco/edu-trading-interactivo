# EduTrading

Aplicación Flutter de educación financiera, alfabetización digital y análisis descriptivo de datos. El objetivo es enseñar conceptos, lectura crítica, seguridad y razonamiento mediante lecciones, ejercicios y escenarios ficticios.

## Enfoque educativo y seguridad

- Es una herramienta educativa; no es una plataforma financiera, asesoría ni certificación para operar.
- El laboratorio incluye acciones de papel con botones COMPRAR y VENDER, únicamente dentro de una cuenta ficticia local.
- No envía órdenes reales, no se conecta a brokers, exchanges, wallets ni cuentas financieras.
- No utiliza cotizaciones en vivo ni activos reales; la serie del gráfico se genera localmente con datos sintéticos reproducibles.
- No proporciona señales, puntos de entrada o salida ni recomendaciones operativas.
- Los resultados ficticios no predicen rendimientos ni demuestran que una decisión funcionaría fuera del ejercicio.
- El simulador es deliberadamente simplificado: usa un único precio de referencia y no calcula volumen, diferencial entre cotizaciones, comisiones, deslizamiento, profundidad de mercado, financiación ni latencia. El saldo, patrimonio y P/L son cálculos didácticos, no una reproducción completa de ejecución.
- Los contenidos sobre regulación explican cómo verificar información en fuentes oficiales; no sustituyen una consulta legal ni un registro regulatorio actualizado.
- El progreso académico se guarda localmente en el dispositivo.

## Contenido actual

- **6 módulos y 126 lecciones** de educación financiera, blockchain, información de mercado, riesgos y protección, pensamiento crítico y evaluación.
- **Laboratorio con 102 temas** de análisis de datos y pensamiento estadístico.
- **100 escenarios guiados** con preguntas, respuestas y explicaciones.
- **70 preguntas de evaluación** y seguimiento local del progreso.
- Diccionario ampliado con conceptos de finanzas, blockchain y seguridad digital.
- Simulador horizontal con 72 velas visibles, avance manual, reproducción sintética, cuenta demo ficticia de 1,000,000 USD, historial y evaluación de explicaciones.
- Tutorial integrado que explica el gráfico, la cuenta, los límites del modelo, los temas y los escenarios.
- Icono Android propio de EduTrading.

## Límites pedagógicos del simulador

El gráfico principal contiene datos OHLC sintéticos: apertura, máximo, mínimo y cierre. La comprobación de coherencia contrasta el cambio neto de un tramo con la descripción escrita; no interpreta automáticamente el significado completo de un texto ni verifica que cada vela individual tenga el mismo color. La rúbrica utiliza palabras clave como pistas y debe entenderse como orientación formativa, no como calificación semántica infalible.

Los temas de volumen, liquidez, profundidad, costes y calidad de ejecución se explican en la academia y el laboratorio, pero no todos están representados como variables dentro del gráfico principal. El simulador informa expresamente de esas limitaciones para evitar conclusiones que sus datos no permiten sostener.

## Desarrollo y pruebas

Requisitos: Flutter estable y Dart compatible con el SDK declarado en `pubspec.yaml`.

```bash
flutter create --platforms=android .
python3 tool/install_android_icon.py
flutter pub get
flutter analyze
flutter test
flutter build apk --debug
```

GitHub Actions ejecuta análisis estático, pruebas unitarias y de widgets, y compilación de un APK de depuración.

## Identidad visual

El icono de EduTrading combina un birrete, un libro abierto y barras de datos sintéticos en azul marino, azul y dorado. El workflow de Android instala los recursos de marca después de generar la plataforma nativa.
