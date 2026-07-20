import 'package:flutter_test/flutter_test.dart';
import 'package:synkro_erp/main.dart';

void main() {
  testWidgets('App load smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SynkroApp());
    expect(find.text('Inicio de Sesión'), findsOneWidget);
  });
}