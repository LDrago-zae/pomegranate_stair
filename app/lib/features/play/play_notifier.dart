import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:placeholder_app/bridge/godot_bridge.dart';
import 'package:placeholder_app/bridge/messages.dart';
import 'package:placeholder_app/features/meta/meta_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'play_notifier.freezed.dart';
part 'play_notifier.g.dart';

enum PlayPhase { starting, climbing, paused, cleared, failed }

@freezed
abstract class PlayState with _$PlayState {
  const factory PlayState({
    @Default(PlayPhase.starting) PlayPhase phase,
    @Default(0) int sparks,
  }) = _PlayState;
}

/// Where the current climb stands, as Flutter sees it.
@Riverpod(keepAlive: true)
class Play extends _$Play {
  static const _retryEvery = Duration(milliseconds: 500);

  Timer? _retry;

  @override
  PlayState build() {
    ref.listen(godotBridgeProvider, (_, link) => _onEvent(link.lastEvent));
    ref.onDispose(_stopRetry);
    return const PlayState();
  }

  /// Sends `start_level` until Godot answers: it drops commands while loading.
  void startLevel() {
    state = const PlayState();
    _stopRetry();
    _sendStart();
    _retry = Timer.periodic(_retryEvery, (_) => _sendStart());
  }

  void pause() {
    if (state.phase != PlayPhase.starting &&
        state.phase != PlayPhase.climbing) {
      return;
    }
    _send(const BridgeCommand.pause());
    state = state.copyWith(phase: PlayPhase.paused);
  }

  void resume() {
    if (state.phase != PlayPhase.paused) {
      return;
    }
    _send(const BridgeCommand.resume());
    state = state.copyWith(phase: PlayPhase.climbing);
  }

  void leave() {
    _stopRetry();
    _send(const BridgeCommand.pause());
    state = const PlayState();
  }

  void _onEvent(BridgeEvent? event) {
    switch (event) {
      case BridgeEventReady():
        _stopRetry();
        if (state.phase == PlayPhase.starting) {
          state = state.copyWith(phase: PlayPhase.climbing);
        } else if (state.phase == PlayPhase.paused) {
          // Paused while Godot was still loading; the start unpaused it.
          _send(const BridgeCommand.pause());
        }
      case BridgeEventPauseRequested()
          when state.phase == PlayPhase.climbing:
        state = state.copyWith(phase: PlayPhase.paused);
      // An outcome can cross a pause on the bridge; it still ends the climb.
      case BridgeEventCleared(:final sparks) when _running:
        state = PlayState(phase: PlayPhase.cleared, sparks: sparks);
      case BridgeEventFailed() when _running:
        state = state.copyWith(phase: PlayPhase.failed);
      default:
        break;
    }
  }

  bool get _running =>
      state.phase == PlayPhase.climbing || state.phase == PlayPhase.paused;

  void _sendStart() {
    final settings = ref.read(metaProvider).value ?? const MetaState();
    _send(
      BridgeCommand.setOptions(
        sound: settings.sound,
        haptics: settings.haptics,
        reduceMotion: settings.reduceMotion,
      ),
    );
    _send(const BridgeCommand.startLevel(levelId: placeholderLevelId));
  }

  void _send(BridgeCommand command) =>
      ref.read(godotBridgeProvider.notifier).send(command);

  void _stopRetry() {
    _retry?.cancel();
    _retry = null;
  }
}
