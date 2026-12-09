// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Save owner. Inventory, currencies, and settings land here.
/// This slice only opens the empty database.

@ProviderFor(Meta)
final metaProvider = MetaProvider._();

/// Save owner. Inventory, currencies, and settings land here.
/// This slice only opens the empty database.
final class MetaProvider extends $AsyncNotifierProvider<Meta, MetaState> {
  /// Save owner. Inventory, currencies, and settings land here.
  /// This slice only opens the empty database.
  MetaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'metaProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$metaHash();

  @$internal
  @override
  Meta create() => Meta();
}

String _$metaHash() => r'3bff4ac4a10ae9507a7bb11f169a64433b0c815e';

/// Save owner. Inventory, currencies, and settings land here.
/// This slice only opens the empty database.

abstract class _$Meta extends $AsyncNotifier<MetaState> {
  FutureOr<MetaState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MetaState>, MetaState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MetaState>, MetaState>,
              AsyncValue<MetaState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
