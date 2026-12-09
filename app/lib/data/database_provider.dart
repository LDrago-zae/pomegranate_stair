import 'package:placeholder_app/data/database.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'database_provider.g.dart';

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  throw UnimplementedError('override appDatabaseProvider in main()');
}

@Riverpod(keepAlive: true)
Future<void> databaseReady(Ref ref) async {
  final database = ref.watch(appDatabaseProvider);
  await database.customSelect('select 1 as ok').get();
}
