import 'package:drift/drift.dart' show Value;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:placeholder_app/data/database.dart';
import 'package:placeholder_app/data/database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meta_notifier.freezed.dart';
part 'meta_notifier.g.dart';

@freezed
abstract class MetaState with _$MetaState {
  const factory MetaState({
    @Default(true) bool sound,
    @Default(true) bool haptics,
    @Default(false) bool reduceMotion,
  }) = _MetaState;
}

/// Save owner. Settings live here; inventory and currencies will join them.
@Riverpod(keepAlive: true)
class Meta extends _$Meta {
  @override
  Future<MetaState> build() async {
    await ref.watch(databaseReadyProvider.future);
    final database = ref.watch(appDatabaseProvider);
    final row = await database.select(database.settings).getSingleOrNull();
    return row == null
        ? const MetaState()
        : MetaState(
            sound: row.sound,
            haptics: row.haptics,
            reduceMotion: row.reduceMotion,
          );
  }

  Future<void> change(MetaState Function(MetaState current) edit) async {
    final next = edit(state.value ?? const MetaState());
    state = AsyncData(next);
    final database = ref.read(appDatabaseProvider);
    await database
        .into(database.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            id: const Value(0),
            sound: Value(next.sound),
            haptics: Value(next.haptics),
            reduceMotion: Value(next.reduceMotion),
          ),
        );
  }
}
