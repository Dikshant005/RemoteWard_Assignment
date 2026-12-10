import 'package:path/path.dart' as p;

import '../database/database_service.dart';
import 'downloads_export_service.dart';

class FeedbackMediaExportService {
  FeedbackMediaExportService({
    required DatabaseService databaseService,
    required DownloadsExportService downloadsExportService,
  }) : _databaseService = databaseService,
       _downloadsExportService = downloadsExportService;

  final DatabaseService _databaseService;
  final DownloadsExportService _downloadsExportService;

  Future<Map<String, String>> exportOwnerMedia(String ownerId) async {
    final submissions = await _databaseService.getSubmissionsForOwner(ownerId);

    final exportedPaths = <String, String>{};

    for (final submission in submissions) {
      final media = await _databaseService.getMediaForSubmission(
        ownerId: ownerId,
        submissionId: submission.id,
      );

      for (final attachment in media) {
        final extension = p.extension(attachment.fileName).toLowerCase();

        final mimeType = _getMimeType(attachment.mediaType, extension);

        final exportedPath = await _downloadsExportService.saveMedia(
          fileName: attachment.fileName,
          mimeType: mimeType,
          sourcePath: attachment.localPath,
        );

        exportedPaths[attachment.localPath] = exportedPath;
      }
    }

    return exportedPaths;
  }

  String _getMimeType(String mediaType, String extension) {
    const imageTypes = {
      '.jpg': 'image/jpeg',
      '.jpeg': 'image/jpeg',
      '.png': 'image/png',
      '.webp': 'image/webp',
      '.gif': 'image/gif',
      '.heic': 'image/heic',
    };

    const videoTypes = {
      '.mp4': 'video/mp4',
      '.mov': 'video/quicktime',
      '.mkv': 'video/x-matroska',
      '.webm': 'video/webm',
      '.3gp': 'video/3gpp',
    };

    if (mediaType == 'image') {
      return imageTypes[extension] ?? 'application/octet-stream';
    }

    if (mediaType == 'video') {
      return videoTypes[extension] ?? 'application/octet-stream';
    }

    throw Exception('Unsupported media type: $mediaType');
  }
}
