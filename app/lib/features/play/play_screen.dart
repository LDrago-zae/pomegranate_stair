import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:placeholder_app/bridge/playfield_host.dart';
import 'package:placeholder_app/features/play/play_notifier.dart';

class PlayScreen extends ConsumerStatefulWidget {
  const PlayScreen({super.key});

  @override
  ConsumerState<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends ConsumerState<PlayScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      if (!ref.read(playfieldHostProvider).embedsGodot) {
        return;
      }
      // Re-applied here: system dialogs and the engine can bring the bars back.
      unawaited(
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
      );
      ref.read(playProvider.notifier).startLevel();
    });
  }

  @override
  Widget build(BuildContext context) {
    final host = ref.watch(playfieldHostProvider);
    final phase = ref.watch(playProvider.select((state) => state.phase));
    final over = phase == PlayPhase.cleared || phase == PlayPhase.failed;
    return switch (host) {
      // Back pauses a running climb; once it is over, back leaves.
      PlayfieldHost.android || PlayfieldHost.ios => PopScope(
        canPop: over,
        onPopInvokedWithResult: (didPop, _) {
          final play = ref.read(playProvider.notifier);
          didPop ? play.leave() : play.pause();
        },
        child: const ColoredBox(color: Color(0xFF111111)),
      ),
      PlayfieldHost.other => const _HostMessage(
        title: 'Play',
        message: 'No Godot view on this host.',
      ),
    };
  }
}

class _HostMessage extends StatelessWidget {
  const _HostMessage({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      ),
    );
  }
}
