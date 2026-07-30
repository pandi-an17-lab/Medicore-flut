import 'package:flutter_test/flutter_test.dart';
import 'package:medicore_app/main.dart';

void main() {
  testWidgets('MediCore app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MediCoreApp());
    expect(find.byType(MediCoreApp), findsOneWidget);
  });
}
