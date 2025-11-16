import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'tables/user_table.dart';
part 'app_database.g.dart';

@DriftDatabase(tables: [UsersTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(NativeDatabase.memory()); // replace with file db in production

  @override
  int get schemaVersion => 1;

  Future<void> upsertUsers(List<UsersTableCompanion> entries) async {
    await batch((b) {
      for (final e in entries) {
        b.insert(
          usersTable,
          e,
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<List<UserRow>> getUsersByPage(int page) async {
    final q = select(usersTable)..where((tbl) => tbl.pageFetched.equals(page));
    final res = await q.get();
    return res;
  }

  Future<List<UserRow>> getAllUsers() => select(usersTable).get();

  Future<UserRow?> getUser(int id) async {
    final q = select(usersTable)..where((t) => t.id.equals(id));
    final res = await q.get();
    return res.isEmpty ? null : res.first;
  }

  Future<void> clearAll() => delete(usersTable).go();
}

typedef UserRow = UsersTableData;