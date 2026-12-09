import 'package:flutter_test/flutter_test.dart';
import 'package:placeholder_app/data/database.dart';

void main() {
  test('Drift opens an empty database', () async {
    final database = AppDatabase.memory();
    addTearDown(database.close);
    final rows = await database.customSelect('select 1 as ok').get();
    expect(rows.single.read<int>('ok'), 1);
  });
}
