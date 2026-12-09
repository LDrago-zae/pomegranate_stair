import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'messages.freezed.dart';

const placeholderLevelId = 'room_0';

@freezed
sealed class BridgeCommand with _$BridgeCommand {
  const factory BridgeCommand.startLevel({required String levelId}) = StartLevel;
  const factory BridgeCommand.applyBooster({required String boosterId}) =
      ApplyBooster;
  const factory BridgeCommand.pause() = PauseCommand;
  const factory BridgeCommand.resume() = ResumeCommand;
  const factory BridgeCommand.setSkin({required String skinId}) = SetSkin;
}

@freezed
sealed class BridgeEvent with _$BridgeEvent {
  const factory BridgeEvent.ready({required String levelId}) = BridgeEventReady;
  const factory BridgeEvent.cleared({required String levelId}) =
      BridgeEventCleared;
  const factory BridgeEvent.failed({
    required String levelId,
    required String reason,
  }) = BridgeEventFailed;
  const factory BridgeEvent.telemetry({
    required String name,
    required Map<String, Object?> fields,
  }) = BridgeEventTelemetry;
}

String encodeBridgeCommand(BridgeCommand command) {
  final Object body = switch (command) {
    StartLevel(:final levelId) => {
      'command': 'start_level',
      'level_id': levelId,
    },
    ApplyBooster(:final boosterId) => {
      'command': 'apply_booster',
      'booster_id': boosterId,
    },
    PauseCommand() => {'command': 'pause'},
    ResumeCommand() => {'command': 'resume'},
    SetSkin(:final skinId) => {'command': 'set_skin', 'skin_id': skinId},
  };
  return jsonEncode(body);
}

BridgeEvent? decodeBridgeEvent(String raw) {
  final parsed = jsonDecode(raw);
  if (parsed is! Map) {
    return null;
  }
  final body = Map<String, Object?>.from(parsed);
  return switch (body['event']) {
    'ready' => BridgeEvent.ready(levelId: _string(body['level_id'])),
    'cleared' => BridgeEvent.cleared(levelId: _string(body['level_id'])),
    'failed' => BridgeEvent.failed(
      levelId: _string(body['level_id']),
      reason: _string(body['reason']),
    ),
    'telemetry' => BridgeEvent.telemetry(
      name: _string(body['name']),
      fields: _fields(body['fields']),
    ),
    _ => null,
  };
}

String _string(Object? value) => value?.toString() ?? '';

Map<String, Object?> _fields(Object? value) {
  if (value is! Map) {
    return const {};
  }
  return Map<String, Object?>.from(value);
}
