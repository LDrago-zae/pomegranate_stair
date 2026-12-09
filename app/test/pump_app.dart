import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:placeholder_app/app.dart';
import 'package:placeholder_app/bridge/godot_transport.dart';
import 'package:placeholder_app/data/database.dart';
import 'package:placeholder_app/data/database_provider.dart';

Future<void> pumpPlaceholderApp(WidgetTester tester) async {
  final database = AppDatabase.memory();
  addTearDown(database.close);
  await tester.pumpWidget(
    ProviderScope(
      retry: (int retryCount, Object error) => null,
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        godotTransportProvider.overrideWithValue(
          const InactiveGodotTransport(),
        ),
      ],
      child: const PlaceholderApp(),
    ),
  );
  await tester.pumpAndSettle();
}
