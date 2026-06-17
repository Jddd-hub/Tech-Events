import 'package:flutter_test/flutter_test.dart';
import 'package:tech_events_panama/main.dart';

void main() {
  testWidgets('App inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Tech Events\nPanamá'), findsOneWidget);
  });
}