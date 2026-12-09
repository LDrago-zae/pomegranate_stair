import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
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
