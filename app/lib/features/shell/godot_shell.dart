import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:placeholder_app/bridge/godot_playfield.dart';
import 'package:placeholder_app/bridge/playfield_host.dart';
import 'package:placeholder_app/features/play/play_overlay.dart';

class GodotShell extends ConsumerWidget {
  const GodotShell({
    required this.showPlayfield,
    required this.child,
    super.key,
  });

  final bool showPlayfield;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final host = ref.watch(playfieldHostProvider);
    final size = MediaQuery.sizeOf(context);
    final showGodot = host.embedsGodot && showPlayfield;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(child: child),
        if (host.embedsGodot)
          Positioned(
            left: showGodot ? 0 : -size.width - 32,
            top: showGodot ? 0 : -size.height - 32,
            width: size.width,
            height: size.height,
            child: IgnorePointer(
              ignoring: !showGodot,
              child: ref.watch(godotViewProvider),
            ),
          ),
        // Above the Godot view: a navigator route would be painted under it.
        if (showGodot) const Positioned.fill(child: PlayOverlay()),
      ],
    );
  }
}
