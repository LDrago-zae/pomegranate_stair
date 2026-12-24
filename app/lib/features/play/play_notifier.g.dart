// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the current climb stands, as Flutter sees it.

@ProviderFor(Play)
final playProvider = PlayProvider._();

/// Where the current climb stands, as Flutter sees it.
final class PlayProvider extends $NotifierProvider<Play, PlayState> {
  /// Where the current climb stands, as Flutter sees it.
  PlayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playHash();

  @$internal
  @override
  Play create() => Play();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlayState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlayState>(value),
    );
  }
}

String _$playHash() => r'afc425cfa4e7717e7a33d0edee9560f32a63ad15';

/// Where the current climb stands, as Flutter sees it.

abstract class _$Play extends $Notifier<PlayState> {
  PlayState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PlayState, PlayState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PlayState, PlayState>,
              PlayState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
