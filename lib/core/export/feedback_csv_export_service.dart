import 'package:firebase_auth/firebase_auth.dart';

import '../database/database_service.dart';
import 'csv_export_service.dart';

class FeedbackCsvExportService {
  FeedbackCsvExportService({
    required DatabaseService databaseService,
    required CsvExportService csvExportService,
    required FirebaseAuth firebaseAuth,
  }) : _databaseService = databaseService,
       _csvExportService = csvExportService,
       _firebaseAuth = firebaseAuth;

  final DatabaseService _databaseService;
  final CsvExportService _csvExportService;
  final FirebaseAuth _firebaseAuth;

  Future<List<int>> generateOwnerCsv(
    String ownerId, {
    Map<String, String> exportedMediaPaths = const {},
  }) async {
    final currentUser = _firebaseAuth.currentUser;

    if (currentUser == null || currentUser.uid != ownerId) {
      throw Exception('You are not authorized to export this data.');
    }

    final owner = await _databaseService.getDeviceOwner(ownerId);

    if (owner == null) {
      throw Exception('Device owner details were not found.');
    }

    final submissions = await _databaseService.getSubmissionsForOwner(ownerId);

    final rows = <List<dynamic>>[
      [
        'Device Owner',
        'User Name',
        'User Email',
        'Contact Number',
        'Bug/Issue',
        'User Device',
        'Submitted At',
        'Description and Media Links',
      ],
    ];

    for (final submission in submissions) {
      final media = await _databaseService.getMediaForSubmission(
        ownerId: ownerId,
        submissionId: submission.id,
      );

      final mediaDetails = media
          .map((attachment) {
            final exportedPath =
                exportedMediaPaths[attachment.localPath] ??
                attachment.localPath;

            return '${attachment.fileName} ($exportedPath)';
          })
          .join('\n');

      rows.add([
        owner.displayName ?? '',
        submission.userName,
        submission.userEmail,
        submission.contactNumber,
        submission.bugDescription,
        submission.deviceInfo,
        submission.submittedAt.toIso8601String(),
        mediaDetails,
      ]);
    }

    final csvContent = _csvExportService.generateCsv(rows: rows);

    return _csvExportService.encodeCsv(csvContent);
  }
}
