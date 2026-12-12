import 'package:flutter_test/flutter_test.dart';

import 'package:uts_mola/main.dart';

void main() {
  testWidgets('Splash screen renders app title', (WidgetTester tester) async {
    await tester.pumpWidget(const UtsMolaApp());
    expect(find.text('Mola'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
