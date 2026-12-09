import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:placeholder_app/bridge/godot_bridge.dart';
import 'package:placeholder_app/bridge/messages.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'play_notifier.freezed.dart';
part 'play_notifier.g.dart';

@freezed
abstract class PlayState with _$PlayState {
  const factory PlayState({BridgeEvent? lastEvent}) = _PlayState;

  const PlayState._();

  String? get levelId => switch (lastEvent) {
    BridgeEventReady(:final levelId) => levelId,
    BridgeEventCleared(:final levelId) => levelId,
    BridgeEventFailed(:final levelId) => levelId,
    _ => null,
  };
}

@riverpod
class Play extends _$Play {
  @override
  PlayState build() {
    final link = ref.watch(godotBridgeProvider);
    return PlayState(lastEvent: link.lastEvent);
  }

  void startLevel() {
    ref
        .read(godotBridgeProvider.notifier)
        .send(const BridgeCommand.startLevel(levelId: placeholderLevelId));
  }
}
