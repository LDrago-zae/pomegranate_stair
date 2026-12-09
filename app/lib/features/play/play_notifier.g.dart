// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Play)
final playProvider = PlayProvider._();

final class PlayProvider extends $NotifierProvider<Play, PlayState> {
  PlayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playProvider',
        isAutoDispose: true,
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

String _$playHash() => r'057aa3dd21c97e46d46b6ca9a5c94d94ba3951f6';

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
