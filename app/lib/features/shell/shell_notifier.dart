import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:placeholder_app/data/database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shell_notifier.freezed.dart';
part 'shell_notifier.g.dart';

@freezed
sealed class ShellState with _$ShellState {
  const factory ShellState.loading() = ShellLoading;
  const factory ShellState.ready() = ShellReady;
  const factory ShellState.failed(Object error) = ShellFailed;
}

@riverpod
class Shell extends _$Shell {
  @override
  ShellState build() {
    final ready = ref.watch(databaseReadyProvider);
    return ready.when(
      data: (_) => const ShellState.ready(),
      error: (error, _) => ShellState.failed(error),
      loading: () => const ShellState.loading(),
    );
  }
}
