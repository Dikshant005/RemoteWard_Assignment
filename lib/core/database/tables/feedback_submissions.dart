import 'package:drift/drift.dart';

import 'device_owners.dart';

class FeedbackSubmissions extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get ownerId => text().references(DeviceOwners, #id)();

  TextColumn get userName => text()();

  TextColumn get userEmail => text()();

  TextColumn get contactNumber => text()();

  TextColumn get bugDescription => text()();

  TextColumn get deviceInfo => text()();

  DateTimeColumn get submittedAt =>
      dateTime().withDefault(currentDateAndTime)();
}
