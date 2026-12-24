import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:placeholder_app/features/play/play_screen.dart';
import 'package:placeholder_app/features/settings/settings_screen.dart';
import 'package:placeholder_app/features/shell/home_screen.dart';
import 'package:placeholder_app/features/shop/shop_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

abstract final class Routes {
  static const home = '/';
  static const play = '/play';
  static const shop = '/shop';
  static const settings = '/settings';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: Routes.home,
    errorBuilder: (context, state) => MissingRouteScreen(uri: state.uri),
    routes: [
      GoRoute(
        path: Routes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.play,
        builder: (context, state) => const PlayScreen(),
      ),
      GoRoute(
        path: Routes.shop,
        builder: (context, state) => const ShopScreen(),
      ),
      GoRoute(
        path: Routes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

class MissingRouteScreen extends StatelessWidget {
  const MissingRouteScreen({required this.uri, super.key});

  final Uri uri;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Missing route')),
      body: Center(child: Text('No route for $uri')),
    );
  }
}
