import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('Smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: FitnessApp()));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);
  });
}