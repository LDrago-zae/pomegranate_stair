import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:placeholder_app/features/shell/shell_notifier.dart';
import 'package:placeholder_app/routing/app_router.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shell = ref.watch(shellProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Placeholder')),
      body: switch (shell) {
        ShellLoading() => const Center(child: CircularProgressIndicator()),
        ShellFailed(:final error) => Center(
          child: Text('Save file failed to open: $error'),
        ),
        ShellReady() => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () => context.push(Routes.play),
                child: const Text('Play'),
              ),
              TextButton(
                onPressed: () => context.push(Routes.shop),
                child: const Text('Shop'),
              ),
              TextButton(
                onPressed: () => context.push(Routes.settings),
                child: const Text('Settings'),
              ),
            ],
          ),
        ),
      },
    );
  }
}
