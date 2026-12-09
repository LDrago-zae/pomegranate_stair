// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shell_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Shell)
final shellProvider = ShellProvider._();

final class ShellProvider extends $NotifierProvider<Shell, ShellState> {
  ShellProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shellProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shellHash();

  @$internal
  @override
  Shell create() => Shell();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShellState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShellState>(value),
    );
  }
}

String _$shellHash() => r'2abc827ae96d77c1c6d30b53ace0b8a180037120';

abstract class _$Shell extends $Notifier<ShellState> {
  ShellState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ShellState, ShellState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ShellState, ShellState>,
              ShellState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
