import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:placeholder_app/features/shop/shop_notifier.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(shopProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Shop')),
      body: const Center(child: Text('No listings in this slice.')),
    );
  }
}
