import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:placeholder_app/features/meta/meta_notifier.dart';

const _plaster = Color(0xFFF6E7D4);
const _plasterBright = Color(0xFFFEEFDB);
const _night = Color(0xFF2A211C);
const _laurel = Color(0xFF7BA85A);

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(metaProvider).value ?? const MetaState();
    final meta = ref.read(metaProvider.notifier);
    return Scaffold(
      backgroundColor: _plaster,
      appBar: AppBar(
        backgroundColor: _plaster,
        foregroundColor: _night,
        title: const Text(
          'Settings',
          style: TextStyle(
            fontFamily: 'Fraunces',
            fontVariations: [FontVariation('wght', 700)],
          ),
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _Row(
                  title: 'Sound',
                  value: settings.sound,
                  onChanged: (on) => meta.change((s) => s.copyWith(sound: on)),
                ),
                _Row(
                  title: 'Haptics',
                  value: settings.haptics,
                  onChanged: (on) =>
                      meta.change((s) => s.copyWith(haptics: on)),
                ),
                _Row(
                  title: 'Reduce motion',
                  detail: 'No screen shake or flashes',
                  value: settings.reduceMotion,
                  onChanged: (on) =>
                      meta.change((s) => s.copyWith(reduceMotion: on)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.title,
    required this.value,
    required this.onChanged,
    this.detail,
  });

  final String title;
  final String? detail;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeTrackColor: _laurel,
        tileColor: _plasterBright,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: _night, width: 2),
        ),
        title: Text(
          title,
          style: const TextStyle(fontFamily: 'Capriola', color: _night),
        ),
        subtitle: detail == null
            ? null
            : Text(
                detail!,
                style: const TextStyle(fontFamily: 'Capriola', color: _night),
              ),
      ),
    );
  }
}
