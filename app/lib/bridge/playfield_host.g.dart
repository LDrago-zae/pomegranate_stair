// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playfield_host.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(playfieldHost)
final playfieldHostProvider = PlayfieldHostProvider._();

final class PlayfieldHostProvider
    extends $FunctionalProvider<PlayfieldHost, PlayfieldHost, PlayfieldHost>
    with $Provider<PlayfieldHost> {
  PlayfieldHostProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playfieldHostProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playfieldHostHash();

  @$internal
  @override
  $ProviderElement<PlayfieldHost> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlayfieldHost create(Ref ref) {
    return playfieldHost(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlayfieldHost value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlayfieldHost>(value),
    );
  }
}

String _$playfieldHostHash() => r'75fe65e32494113f10e6e30d01fc98b6a119581b';
