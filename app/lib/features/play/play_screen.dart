import 'package:flutter/material.dart';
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
      if (ref.read(playfieldHostProvider) != PlayfieldHost.android) {
        return;
      }
      ref.read(playProvider.notifier).startLevel();
    });
  }

  @override
  Widget build(BuildContext context) {
    final host = ref.watch(playfieldHostProvider);
    ref.watch(playProvider);
    return switch (host) {
      PlayfieldHost.android => const ColoredBox(color: Color(0xFF111111)),
      PlayfieldHost.ios => const _HostMessage(
        title: 'Play',
        message: 'iOS embed not proven',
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
