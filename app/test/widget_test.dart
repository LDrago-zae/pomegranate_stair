import 'package:flutter_test/flutter_test.dart';

import 'pump_app.dart';

void main() {
  testWidgets('home opens play and shop', (tester) async {
    await pumpPlaceholderApp(tester);

    expect(find.text('Play'), findsOneWidget);
    expect(find.text('Shop'), findsOneWidget);

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(find.text('No Godot view on this host.'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Shop'));
    await tester.pumpAndSettle();
    expect(find.text('No listings in this slice.'), findsOneWidget);
  });
}
