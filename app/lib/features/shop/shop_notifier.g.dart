// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shop stays in Flutter. This slice has no prices and no listings.

@ProviderFor(Shop)
final shopProvider = ShopProvider._();

/// Shop stays in Flutter. This slice has no prices and no listings.
final class ShopProvider extends $NotifierProvider<Shop, ShopState> {
  /// Shop stays in Flutter. This slice has no prices and no listings.
  ShopProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shopProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shopHash();

  @$internal
  @override
  Shop create() => Shop();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShopState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShopState>(value),
    );
  }
}

String _$shopHash() => r'a6b61810d73659391bda2087a0044a0fbb984bbc';

/// Shop stays in Flutter. This slice has no prices and no listings.

abstract class _$Shop extends $Notifier<ShopState> {
  ShopState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ShopState, ShopState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ShopState, ShopState>,
              ShopState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
