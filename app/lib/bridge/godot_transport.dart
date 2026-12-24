import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_godot/flutter_godot.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Side of the JSON bridge that talks to the native Godot host.
///
/// Tests override [godotTransportProvider]. The live Android host is
/// `flutter_godot` 0.0.3 (`flutter_godot_method` / `flutter_godot_event`).
abstract interface class GodotTransport {
  Future<void> send(String json);

  Stream<String> get events;

  Future<void> close();
}

final godotTransportProvider = Provider<GodotTransport>(
  (ref) => throw UnimplementedError(
    'override godotTransportProvider in main()',
  ),
);

GodotTransport openLiveGodotTransport() {
  if (!kIsWeb && Platform.isAndroid) {
    return FlutterGodotTransport();
  }
  if (!kIsWeb && Platform.isIOS) {
    return IosGodotTransport();
  }
  return const InactiveGodotTransport();
}

final class InactiveGodotTransport implements GodotTransport {
  const InactiveGodotTransport();

  @override
  Stream<String> get events => const Stream.empty();

  @override
  Future<void> send(String json) async {}

  @override
  Future<void> close() async {}
}

final class FlutterGodotTransport implements GodotTransport {
  FlutterGodotTransport() {
    _subscription = FlutterGodot.listenGodotData(callback: _events.add);
  }

  final StreamController<String> _events = StreamController<String>.broadcast();
  StreamSubscription<dynamic>? _subscription;

  @override
  Stream<String> get events => _events.stream;

  @override
  Future<void> send(String json) async {
    await FlutterGodot.sendDataToGodot(data: json);
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    await _events.close();
  }
}

/// Talks to `ios/Runner/GodotEmbed.swift` over the channel names the Android
/// plugin uses.
final class IosGodotTransport implements GodotTransport {
  static const _methods = MethodChannel('flutter_godot_method');
  static const _events = EventChannel('flutter_godot_event');

  late final Stream<String> _stream = _events
      .receiveBroadcastStream()
      .where((event) => event is Map && event['type'] == 'takeString')
      .map((event) => '${(event as Map)['data']}');

  @override
  Stream<String> get events => _stream;

  @override
  Future<void> send(String json) =>
      _methods.invokeMethod<void>('sendData2Godot', {'data': json});

  @override
  Future<void> close() async {}
}
