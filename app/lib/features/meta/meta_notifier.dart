import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:placeholder_app/data/database_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meta_notifier.freezed.dart';
part 'meta_notifier.g.dart';

@freezed
abstract class MetaState with _$MetaState {
  const factory MetaState() = _MetaState;
}

/// Save owner. Inventory, currencies, and settings land here.
/// This slice only opens the empty database.
@Riverpod(keepAlive: true)
class Meta extends _$Meta {
  @override
  Future<MetaState> build() async {
    await ref.watch(databaseReadyProvider.future);
    return const MetaState();
  }
}
