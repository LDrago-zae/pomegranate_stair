// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'godot_bridge.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GodotBridge)
final godotBridgeProvider = GodotBridgeProvider._();

final class GodotBridgeProvider
    extends $NotifierProvider<GodotBridge, BridgeLinkState> {
  GodotBridgeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'godotBridgeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$godotBridgeHash();

  @$internal
  @override
  GodotBridge create() => GodotBridge();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BridgeLinkState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BridgeLinkState>(value),
    );
  }
}

String _$godotBridgeHash() => r'd67bc53359a7d5eca8c25475af8df638afab65c4';

abstract class _$GodotBridge extends $Notifier<BridgeLinkState> {
  BridgeLinkState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BridgeLinkState, BridgeLinkState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BridgeLinkState, BridgeLinkState>,
              BridgeLinkState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
