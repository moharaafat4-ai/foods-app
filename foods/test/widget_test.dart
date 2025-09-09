import 'package:flutter_test/flutter_test.dart';

import 'package:foods/main.dart';

void main() {
  testWidgets('Basic smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(seenOnboarding: false)); // مررنا قيمة false

    // الآن يمكننا التأكد من أن التطبيق يعمل
    expect(find.byType(MyApp), findsOneWidget);
  });
}
