import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ios/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoFlowApp());
    expect(find.text('Todos'), findsOneWidget);
  });
}
