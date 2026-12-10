import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/device_owners.dart';
import 'tables/feedback_submissions.dart';
import 'tables/media_attachments.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [DeviceOwners, FeedbackSubmissions, MediaAttachments])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(deviceOwners, deviceOwners.contactNumber);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();

    final databaseFile = File(
      p.join(directory.path, 'remoteward_feedback.sqlite'),
    );

    return NativeDatabase.createInBackground(databaseFile);
  });
}
