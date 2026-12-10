import 'package:drift/drift.dart';

import 'feedback_submissions.dart';

class MediaAttachments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get submissionId => integer().references(
    FeedbackSubmissions,
    #id,
    onDelete: KeyAction.cascade,
  )();

  TextColumn get fileName => text()();

  TextColumn get localPath => text()();

  TextColumn get mediaType => text()();

  IntColumn get fileSizeBytes => integer()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<String> get customConstraints => [
    "CHECK (media_type IN ('image', 'video'))",
    'CHECK (file_size_bytes >= 0)',
  ];
}
