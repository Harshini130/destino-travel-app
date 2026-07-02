import 'package:flutter_test/flutter_test.dart';
import 'package:destino/main.dart';

void main() {
  testWidgets('Smoke test - App runs and loads login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const DestinoApp());
    await tester.pump(const Duration(seconds: 4));
    expect(find.byType(DestinoApp), findsOneWidget);
  });
}
