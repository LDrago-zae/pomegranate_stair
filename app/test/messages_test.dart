import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:placeholder_app/bridge/messages.dart';

void main() {
  test('commands encode to the bridge contract', () {
    expect(
      jsonDecode(
        encodeBridgeCommand(
          const BridgeCommand.startLevel(levelId: placeholderLevelId),
        ),
      ),
      {'command': 'start_level', 'level_id': 'room_0'},
    );
    expect(
      jsonDecode(
        encodeBridgeCommand(
          const BridgeCommand.applyBooster(boosterId: 'placeholder'),
        ),
      ),
      {'command': 'apply_booster', 'booster_id': 'placeholder'},
    );
    expect(
      jsonDecode(
        encodeBridgeCommand(
          const BridgeCommand.setOptions(
            sound: true,
            haptics: false,
            reduceMotion: true,
          ),
        ),
      ),
      {
        'command': 'set_options',
        'sound': true,
        'haptics': false,
        'reduce_motion': true,
      },
    );
    expect(
      jsonDecode(encodeBridgeCommand(const BridgeCommand.pause())),
      {'command': 'pause'},
    );
    expect(
      jsonDecode(encodeBridgeCommand(const BridgeCommand.resume())),
      {'command': 'resume'},
    );
    expect(
      jsonDecode(
        encodeBridgeCommand(const BridgeCommand.setSkin(skinId: 'placeholder')),
      ),
      {'command': 'set_skin', 'skin_id': 'placeholder'},
    );
  });

  test('events decode from the bridge contract', () {
    expect(
      decodeBridgeEvent('{"event":"ready","level_id":"room_0"}'),
      const BridgeEvent.ready(levelId: 'room_0'),
    );
    expect(
      decodeBridgeEvent('{"event":"cleared","level_id":"room_0","sparks":3}'),
      const BridgeEvent.cleared(levelId: 'room_0', sparks: 3),
    );
    expect(
      decodeBridgeEvent('{"event":"pause_requested"}'),
      const BridgeEvent.pauseRequested(),
    );
    expect(
      decodeBridgeEvent(
        '{"event":"failed","level_id":"room_0","reason":"placeholder"}',
      ),
      const BridgeEvent.failed(levelId: 'room_0', reason: 'placeholder'),
    );
    expect(
      decodeBridgeEvent(
        '{"event":"telemetry","name":"paused","fields":{}}',
      ),
      const BridgeEvent.telemetry(name: 'paused', fields: {}),
    );
  });
}
