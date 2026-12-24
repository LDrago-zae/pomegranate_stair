import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:placeholder_app/features/meta/meta_notifier.dart';
import 'package:placeholder_app/features/shell/godot_shell.dart';
import 'package:placeholder_app/routing/app_router.dart';

class PlaceholderApp extends ConsumerWidget {
  const PlaceholderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(metaProvider);
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'Placeholder',
      routerConfig: router,
      builder: (context, child) {
        return _GodotRouteShell(
          router: router,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}

/// Keeps the Godot host mounted across routes without rebuilding it from
/// inside the router's own notification.
class _GodotRouteShell extends StatefulWidget {
  const _GodotRouteShell({required this.router, required this.child});

  final GoRouter router;
  final Widget child;

  @override
  State<_GodotRouteShell> createState() => _GodotRouteShellState();
}

class _GodotRouteShellState extends State<_GodotRouteShell> {
  late String _path;

  @override
  void initState() {
    super.initState();
    _path = _readPath();
    widget.router.routerDelegate.addListener(_onRouteChanged);
  }

  @override
  void didUpdateWidget(covariant _GodotRouteShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.router == widget.router) {
      return;
    }
    oldWidget.router.routerDelegate.removeListener(_onRouteChanged);
    widget.router.routerDelegate.addListener(_onRouteChanged);
    _path = _readPath();
  }

  @override
  void dispose() {
    widget.router.routerDelegate.removeListener(_onRouteChanged);
    super.dispose();
  }

  void _onRouteChanged() {
    final phase = SchedulerBinding.instance.schedulerPhase;
    final duringBuild =
        phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.midFrameMicrotasks;
    if (duringBuild) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() => _path = _readPath());
        }
      });
      return;
    }
    setState(() => _path = _readPath());
  }

  String _readPath() {
    // The top match: `push` leaves the configuration's uri on the page below.
    final matches = widget.router.routerDelegate.currentConfiguration;
    return matches.isEmpty ? Routes.home : matches.last.matchedLocation;
  }

  @override
  Widget build(BuildContext context) {
    return GodotShell(
      showPlayfield: _path == Routes.play,
      child: widget.child,
    );
  }
}
