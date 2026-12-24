// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Save owner. Settings live here; inventory and currencies will join them.

@ProviderFor(Meta)
final metaProvider = MetaProvider._();

/// Save owner. Settings live here; inventory and currencies will join them.
final class MetaProvider extends $AsyncNotifierProvider<Meta, MetaState> {
  /// Save owner. Settings live here; inventory and currencies will join them.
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

String _$metaHash() => r'1121850c0c7ef657a36700f66a5bc112eda7f7d8';

/// Save owner. Settings live here; inventory and currencies will join them.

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
