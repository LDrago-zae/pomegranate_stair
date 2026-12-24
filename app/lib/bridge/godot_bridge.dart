import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:placeholder_app/bridge/godot_transport.dart';
import 'package:placeholder_app/bridge/messages.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'godot_bridge.freezed.dart';
part 'godot_bridge.g.dart';

@freezed
abstract class BridgeLinkState with _$BridgeLinkState {
  const factory BridgeLinkState({BridgeEvent? lastEvent}) = _BridgeLinkState;
}

@Riverpod(keepAlive: true)
class GodotBridge extends _$GodotBridge {
  @override
  BridgeLinkState build() {
    final transport = ref.watch(godotTransportProvider);
    final subscription = transport.events.listen(_onEvent);
    ref.onDispose(subscription.cancel);
    return const BridgeLinkState();
  }

  /// Godot can repeat an event word for word; listeners need each one.
  @override
  bool updateShouldNotify(BridgeLinkState previous, BridgeLinkState next) =>
      true;

  void send(BridgeCommand command) {
    final json = encodeBridgeCommand(command);
    debugPrint('flutter_bridge command: $json');
    final transport = ref.read(godotTransportProvider);
    unawaited(
      transport.send(json).catchError((Object error, StackTrace stackTrace) {
        debugPrint('flutter_bridge send failed: $error');
      }),
    );
  }

  void _onEvent(String json) {
    debugPrint('flutter_bridge event: $json');
    final event = decodeBridgeEvent(json);
    if (event == null) {
      debugPrint('flutter_bridge ignored event: $json');
      return;
    }
    state = state.copyWith(lastEvent: event);
  }
}
