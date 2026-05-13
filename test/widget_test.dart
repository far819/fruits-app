import 'package:flutter_test/flutter_test.dart';

import 'package:fruit/main.dart';

void main() {
  testWidgets('home page shows product cards', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('banana'), findsOneWidget);
    expect(find.text('orange'), findsOneWidget);

    await tester.drag(find.text('orange'), const Offset(-400, 0));
    await tester.pump();

    expect(find.text('sweet chili'), findsOneWidget);
  });
}
