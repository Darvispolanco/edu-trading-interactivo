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
    expect(find.text('Aprende a comprender\nla economía digital.'), findsOneWidget);
  });

  testWidgets('navigation opens academy, concepts and safety sections', (tester) async {
    await tester.pumpWidget(const EduTradingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Academia').last);
    await tester.pumpAndSettle();
    expect(find.text('Aprende paso a paso'), findsOneWidget);

    await tester.tap(find.text('Conceptos').last);
    await tester.pumpAndSettle();
    expect(find.text('Observa datos ficticios'), findsOneWidget);

    await tester.tap(find.text('Seguridad').last);
    await tester.pumpAndSettle();
    expect(find.text('Protege tu información'), findsOneWidget);
  });
}
