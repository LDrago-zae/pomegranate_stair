import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:placeholder_app/app.dart';
import 'package:placeholder_app/bridge/godot_playfield.dart';
import 'package:placeholder_app/bridge/godot_transport.dart';
import 'package:placeholder_app/bridge/playfield_host.dart';
import 'package:placeholder_app/data/database.dart';
import 'package:placeholder_app/data/database_provider.dart';

const _ready = '{"event":"ready","level_id":"room_0"}';

void main() {
  late _Transport godot;

  Future<void> openPlay(WidgetTester tester, {bool ready = true}) async {
    godot = _Transport();
    final database = AppDatabase.memory();
    addTearDown(database.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          godotTransportProvider.overrideWithValue(godot),
          playfieldHostProvider.overrideWithValue(PlayfieldHost.android),
          godotViewProvider.overrideWithValue(const SizedBox.expand()),
        ],
        child: const PlaceholderApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    if (ready) {
      await godot.emit(tester, _ready);
    }
  }

  testWidgets('resends start_level until ready', (tester) async {
    await openPlay(tester, ready: false);
    expect(godot.count('start_level'), 1);
    await tester.pump(const Duration(milliseconds: 500));
    expect(godot.count('start_level'), 2);
    await godot.emit(tester, _ready);
    await tester.pump(const Duration(seconds: 2));
    expect(godot.count('start_level'), 2);
  });

  testWidgets('sends the options before each start', (tester) async {
    await openPlay(tester);
    final names = godot.sent.map((json) => (jsonDecode(json) as Map)['command']);
    expect(names.take(2), ['set_options', 'start_level']);
  });

  testWidgets('pause event shows the sheet', (tester) async {
    await openPlay(tester);
    await godot.emit(tester, '{"event":"pause_requested"}');
    expect(find.text('Climb paused'), findsOneWidget);
    await tester.tap(find.text('Keep climbing'));
    await tester.pumpAndSettle();
    expect(godot.count('resume'), 1);
    expect(find.text('Climb paused'), findsNothing);
  });

  testWidgets('cleared shows the sparks', (tester) async {
    await openPlay(tester);
    await godot.emit(
      tester,
      '{"event":"cleared","level_id":"room_0","sparks":3}',
    );
    expect(find.text('Landing cleared'), findsOneWidget);
    expect(find.text('3 SPARKS'), findsOneWidget);
  });

  testWidgets('failed shows the sheet and climbs again', (tester) async {
    await openPlay(tester);
    await godot.emit(
      tester,
      '{"event":"failed","level_id":"room_0","reason":"vigor"}',
    );
    expect(find.text('The stair gave way.'), findsOneWidget);
    await tester.tap(find.text('Climb again'));
    await tester.pump();
    expect(godot.count('start_level'), 2);
    await godot.emit(tester, _ready);
    expect(find.text('The stair gave way.'), findsNothing);
  });

  testWidgets('an outcome that crosses a pause still shows', (tester) async {
    await openPlay(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await godot.emit(
      tester,
      '{"event":"failed","level_id":"room_0","reason":"vigor"}',
    );
    expect(find.text('The stair gave way.'), findsOneWidget);
  });

  testWidgets('going to the background pauses', (tester) async {
    await openPlay(tester);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();
    expect(godot.count('pause'), 1);
    expect(find.text('Climb paused'), findsOneWidget);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });

  testWidgets('back button pauses and stays', (tester) async {
    await openPlay(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(godot.count('pause'), 1);
    expect(find.text('Climb paused'), findsOneWidget);
  });

  testWidgets('wake then play again starts fresh', (tester) async {
    await openPlay(tester);
    await godot.emit(tester, '{"event":"pause_requested"}');
    await tester.tap(find.text('Wake in the Root House'));
    await tester.pumpAndSettle();
    expect(find.text('Shop'), findsOneWidget);
    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(godot.count('start_level'), 2);
    expect(find.text('Climb paused'), findsNothing);
    await godot.emit(tester, _ready);
  });
}

final class _Transport implements GodotTransport {
  final sent = <String>[];
  final _events = StreamController<String>.broadcast();

  int count(String command) => sent
      .where((json) => (jsonDecode(json) as Map)['command'] == command)
      .length;

  Future<void> emit(WidgetTester tester, String json) async {
    _events.add(json);
    await tester.pumpAndSettle();
  }

  @override
  Stream<String> get events => _events.stream;

  @override
  Future<void> send(String json) async => sent.add(json);

  @override
  Future<void> close() => _events.close();
}
