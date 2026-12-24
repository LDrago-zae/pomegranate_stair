import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:placeholder_app/bridge/godot_transport.dart';
import 'package:placeholder_app/data/database.dart';
import 'package:placeholder_app/data/database_provider.dart';
import 'package:placeholder_app/features/meta/meta_notifier.dart';

import 'pump_app.dart';

ProviderContainer _container(AppDatabase database) => ProviderContainer.test(
  overrides: [
    appDatabaseProvider.overrideWithValue(database),
    godotTransportProvider.overrideWithValue(const InactiveGodotTransport()),
  ],
);

void main() {
  test('settings start with sound and haptics on', () async {
    final database = AppDatabase.memory();
    addTearDown(database.close);
    final meta = await _container(database).read(metaProvider.future);
    expect(meta, const MetaState());
    expect((meta.sound, meta.haptics, meta.reduceMotion), (true, true, false));
  });

  test('a changed setting is there after a restart', () async {
    final database = AppDatabase.memory();
    addTearDown(database.close);
    final first = _container(database);
    await first.read(metaProvider.future);
    await first
        .read(metaProvider.notifier)
        .change((s) => s.copyWith(reduceMotion: true, sound: false));
    final again = await _container(database).read(metaProvider.future);
    expect((again.sound, again.haptics, again.reduceMotion), (
      false,
      true,
      true,
    ));
  });

  test('a version 1 save upgrades', () async {
    final database = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw.execute('PRAGMA user_version = 1'),
      ),
    );
    addTearDown(database.close);
    await database
        .into(database.settings)
        .insert(
          SettingsCompanion.insert(id: const Value(0), sound: const Value(false)),
        );
    expect((await database.select(database.settings).getSingle()).sound, false);
  });

  testWidgets('settings screen flips a switch', (tester) async {
    await pumpPlaceholderApp(tester);
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    Switch reduceMotion() => tester.widget<Switch>(
      find.descendant(
        of: find.widgetWithText(SwitchListTile, 'Reduce motion'),
        matching: find.byType(Switch),
      ),
    );
    expect(reduceMotion().value, false);
    await tester.tap(find.text('Reduce motion'));
    await tester.pumpAndSettle();
    expect(reduceMotion().value, true);
  });
}
