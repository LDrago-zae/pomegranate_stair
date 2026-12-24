import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:placeholder_app/features/play/play_notifier.dart';
import 'package:placeholder_app/routing/app_router.dart';

const _plasterBright = Color(0xFFFEEFDB);
const _night = Color(0xFF2A211C);
const _pomegranate = Color(0xFFC23B4A);
const _laurel = Color(0xFF7BA85A);

/// Pause, win and death sheets, drawn above the Godot view.
class PlayOverlay extends ConsumerStatefulWidget {
  const PlayOverlay({super.key});

  @override
  ConsumerState<PlayOverlay> createState() => _PlayOverlayState();
}

class _PlayOverlayState extends ConsumerState<PlayOverlay> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onInactive: () => ref.read(playProvider.notifier).pause(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(playProvider);
    final play = ref.read(playProvider.notifier);
    final wake = _SheetButton(
      label: 'Wake in the Root House',
      onPressed: () {
        play.leave();
        ref.read(appRouterProvider).pop();
      },
    );
    final again = _SheetButton(
      label: 'Climb again',
      color: _pomegranate,
      ink: Colors.white,
      onPressed: play.startLevel,
    );
    return switch (state.phase) {
      PlayPhase.starting || PlayPhase.climbing => const SizedBox.shrink(),
      PlayPhase.paused => _Sheet(
        title: 'Climb paused',
        actions: [
          _SheetButton(
            label: 'Keep climbing',
            color: _laurel,
            onPressed: play.resume,
          ),
          wake,
        ],
      ),
      PlayPhase.cleared => _Sheet(
        title: 'Landing cleared',
        detail: '${state.sparks} SPARKS',
        actions: [again, wake],
      ),
      PlayPhase.failed => _Sheet(
        title: 'The stair gave way.',
        actions: [again, wake],
      ),
    };
  }
}

class _Sheet extends StatelessWidget {
  const _Sheet({required this.title, required this.actions, this.detail});

  final String title;
  final String? detail;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _night.withValues(alpha: 0.45),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 520),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: _plasterBright,
              border: Border.all(color: _night, width: 2),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Fraunces',
                    fontVariations: [FontVariation('wght', 700)],
                    fontSize: 28,
                    color: _night,
                  ),
                ),
                if (detail != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      detail!,
                      style: const TextStyle(
                        fontFamily: 'SpaceMono',
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: _night,
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: actions,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetButton extends StatelessWidget {
  const _SheetButton({
    required this.label,
    required this.onPressed,
    this.color = _plasterBright,
    this.ink = _night,
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;
  final Color ink;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: color,
        foregroundColor: ink,
        minimumSize: const Size(48, 48),
        side: const BorderSide(color: _night, width: 2),
        textStyle: const TextStyle(fontFamily: 'Capriola', fontSize: 14),
      ),
      child: Text(label),
    );
  }
}
