import 'package:firebase_auth/firebase_auth.dart';

import '../security/device_auth_service.dart';
import 'downloads_export_service.dart';
import 'feedback_csv_export_service.dart';
import 'feedback_media_export_service.dart';

class FeedbackExportService {
  FeedbackExportService({
    required DeviceAuthService deviceAuthService,
    required FeedbackCsvExportService csvExportService,
    required FeedbackMediaExportService mediaExportService,
    required DownloadsExportService downloadsExportService,
    required FirebaseAuth firebaseAuth,
  }) : _deviceAuthService = deviceAuthService,
       _csvExportService = csvExportService,
       _mediaExportService = mediaExportService,
       _downloadsExportService = downloadsExportService,
       _firebaseAuth = firebaseAuth;

  final DeviceAuthService _deviceAuthService;
  final FeedbackCsvExportService _csvExportService;
  final FeedbackMediaExportService _mediaExportService;
  final DownloadsExportService _downloadsExportService;
  final FirebaseAuth _firebaseAuth;

  Future<String?> exportCurrentOwnerFeedback() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('Please sign in before exporting feedback.');
    }

    final authenticated = await _deviceAuthService.authenticateBeforeExport();

    if (!authenticated) {
      return null;
    }

    // Export media first so the CSV can reference the exported files.
    final exportedMediaPaths = await _mediaExportService.exportOwnerMedia(
      user.uid,
    );

    final csvBytes = await _csvExportService.generateOwnerCsv(
      user.uid,
      exportedMediaPaths: exportedMediaPaths,
    );

    final timestamp = DateTime.now()
        .toIso8601String()
        .replaceAll(':', '-')
        .replaceAll('.', '-');

    return _downloadsExportService.saveCsv(
      fileName: 'RemoteWard_Feedback_$timestamp.csv',
      bytes: csvBytes,
    );
  }
}
