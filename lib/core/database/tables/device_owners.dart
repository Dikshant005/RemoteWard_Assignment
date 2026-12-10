import 'package:drift/drift.dart';

class DeviceOwners extends Table {
  TextColumn get id => text()();

  TextColumn get email => text().nullable()();

  TextColumn get displayName => text().nullable()();

  TextColumn get contactNumber => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
