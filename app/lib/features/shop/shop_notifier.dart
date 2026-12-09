import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shop_notifier.freezed.dart';
part 'shop_notifier.g.dart';

@freezed
abstract class ShopState with _$ShopState {
  const factory ShopState() = _ShopState;
}

/// Shop stays in Flutter. This slice has no prices and no listings.
@riverpod
class Shop extends _$Shop {
  @override
  ShopState build() => const ShopState();
}
