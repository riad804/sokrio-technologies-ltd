import 'package:drift/drift.dart';

class UsersTable extends Table {
  IntColumn get id => integer()();
  TextColumn get firstName => text()();
  TextColumn get lastName => text()();
  TextColumn get email => text().nullable()();
  TextColumn get avatar => text().nullable()();
  TextColumn get phone => text().nullable()(); // synthesized/stored
  IntColumn get pageFetched => integer()(); // pagination tracking
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}