import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:placeholder_app/bridge/godot_playfield.dart';
import 'package:placeholder_app/bridge/playfield_host.dart';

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
    final showGodot = host == PlayfieldHost.android && showPlayfield;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(child: child),
        if (host == PlayfieldHost.android)
          Positioned(
            left: showGodot ? 0 : -size.width - 32,
            top: showGodot ? 0 : -size.height - 32,
            width: size.width,
            height: size.height,
            child: IgnorePointer(
              ignoring: !showGodot,
              child: const GodotPlayfield(),
            ),
          ),
      ],
    );
  }
}
