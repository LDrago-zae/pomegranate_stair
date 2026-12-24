import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:placeholder_app/app.dart';
import 'package:placeholder_app/bridge/godot_transport.dart';
import 'package:placeholder_app/data/database.dart';
import 'package:placeholder_app/data/database_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(
    ProviderScope(
      retry: (int retryCount, Object error) => null,
      overrides: [
        appDatabaseProvider.overrideWith((ref) {
          final database = AppDatabase.defaults();
          ref.onDispose(() {
            unawaited(database.close());
          });
          return database;
        }),
        godotTransportProvider.overrideWith((ref) {
          final transport = openLiveGodotTransport();
          ref.onDispose(() {
            unawaited(transport.close());
          });
          return transport;
        }),
      ],
      child: const PlaceholderApp(),
    ),
  );
}
