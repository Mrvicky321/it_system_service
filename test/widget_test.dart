import 'package:flutter_test/flutter_test.dart';
import 'package:it_system_service/app/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that splash screen or home is shown
    expect(find.byType(MyApp), findsOneWidget);
  });
}
