import 'package:flutter/widgets.dart';
import 'package:flutter_godot/flutter_godot.dart';

/// One Android playfield for the life of the shell.
///
/// `flutter_godot` 0.0.3 calls `destroyAndKillProcess` when the platform view
/// is disposed. Do not remove this widget between routes or levels.
/// Hot restart blanks the view. Prefer hot reload, or a full rebuild.
class GodotPlayfield extends StatefulWidget {
  const GodotPlayfield({super.key});

  static const packAsset = 'assets/godot/game.pck';

  @override
  State<GodotPlayfield> createState() => _GodotPlayfieldState();
}

class _GodotPlayfieldState extends State<GodotPlayfield> {
  late final Widget _player = FlutterGodot.ofPlayer(
    name: GodotPlayfield.packAsset,
  );

  @override
  Widget build(BuildContext context) => _player;
}
