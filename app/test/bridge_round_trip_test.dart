import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:placeholder_app/bridge/godot_bridge.dart';
import 'package:placeholder_app/bridge/godot_transport.dart';
import 'package:placeholder_app/bridge/messages.dart';

void main() {
  const godotBinary = '/Applications/Godot.app/Contents/MacOS/Godot';

  test('start_level from Dart logs ready from Godot and back', () async {
    final godot = File(
      Platform.environment['GODOT_PATH']?.isNotEmpty == true
          ? Platform.environment['GODOT_PATH']!
          : godotBinary,
    );
    expect(godot.existsSync(), isTrue, reason: 'Godot 4.7 binary is missing');

    final command = encodeBridgeCommand(
      const BridgeCommand.startLevel(levelId: placeholderLevelId),
    );
    final project = Directory.current.path.endsWith('/app')
        ? Directory.current.parent
        : Directory.current;
    final result = await Process.run(godot.path, [
      '--headless',
      '--path',
      '${project.path}/godot',
      '--script',
      'res://scripts/bridge/check_bridge.gd',
      '--',
      command,
    ]);
    expect(
      result.exitCode,
      0,
      reason: '${result.stdout}\n${result.stderr}',
    );
    final output = '${result.stdout}';
    expect(output, contains('godot_bridge command:'));
    expect(output, contains('godot_bridge event:'));
    final eventLine = output
        .split('\n')
        .firstWhere((line) => line.startsWith('godot_bridge event:'));
    final eventJson = eventLine.substring('godot_bridge event:'.length).trim();

    final transport = _RecordingTransport();
    final container = ProviderContainer.test(
      overrides: [godotTransportProvider.overrideWithValue(transport)],
    );
    addTearDown(container.dispose);
    container
        .read(godotBridgeProvider.notifier)
        .send(const BridgeCommand.startLevel(levelId: placeholderLevelId));
    expect(transport.sent.single, command);
    transport.add(eventJson);
    await pumpEventQueue();

    expect(
      container.read(godotBridgeProvider).lastEvent,
      const BridgeEvent.ready(levelId: placeholderLevelId),
    );
  });
}

final class _RecordingTransport implements GodotTransport {
  final sent = <String>[];
  final _events = StreamController<String>.broadcast();

  void add(String json) => _events.add(json);

  @override
  Stream<String> get events => _events.stream;

  @override
  Future<void> send(String json) async {
    sent.add(json);
  }

  @override
  Future<void> close() => _events.close();
}
