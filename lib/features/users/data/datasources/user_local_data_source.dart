import 'package:drift/drift.dart';
import '../models/user_model.dart';
import 'drift/app_database.dart';

abstract class UserLocalDataSource {
  Future<void> cacheUsers(List<UserModel> users);
  Future<List<UserModel>> getAllCachedUsers();
  Future<UserModel?> getCachedUser(int id);
  Future<void> clear();
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final AppDatabase db;
  UserLocalDataSourceImpl(this.db);

  @override
  Future<void> cacheUsers(List<UserModel> users) async {
    await db.upsertUsers(users.map((u) {
      return UsersTableCompanion.insert(
        id: Value(u.id),
        firstName: u.firstName,
        lastName: u.lastName,
        email: Value(u.email),
        avatar: Value(u.avatar),
        phone: Value(u.phone),
        pageFetched: u.pageFetched ?? 1,
      );
    }).toList());
  }

  @override
  Future<List<UserModel>> getAllCachedUsers() async {
    final rows = await db.getAllUsers();
    return rows
        .map((r) => UserModel(
      id: r.id,
      firstName: r.firstName,
      lastName: r.lastName,
      email: r.email,
      avatar: r.avatar,
      phone: r.phone,
      pageFetched: r.pageFetched,
    ))
        .toList();
  }

  @override
  Future<UserModel?> getCachedUser(int id) async {
    final r = await db.getUser(id);
    if (r == null) return null;
    return UserModel(
      id: r.id,
      firstName: r.firstName,
      lastName: r.lastName,
      email: r.email,
      avatar: r.avatar,
      phone: r.phone,
      pageFetched: r.pageFetched,
    );
  }

  @override
  Future<void> clear() => db.clearAll();
}