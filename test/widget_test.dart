import 'package:flutter_test/flutter_test.dart';
import 'package:pr12_1/main.dart';

void main() {
  testWidgets('Student info smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.textContaining('Студент: Олександр Іванов'), findsOneWidget);
    expect(find.text('Система оцінювання'), findsOneWidget);
  });
}
