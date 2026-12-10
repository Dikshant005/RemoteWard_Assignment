import 'package:drift/drift.dart';

import 'app_database.dart';

class DatabaseService {
  DatabaseService(this._database);

  final AppDatabase _database;

  // Retrieve a device owner by Firebase UID.
  Future<DeviceOwner?> getDeviceOwner(String ownerId) {
    return (_database.select(
      _database.deviceOwners,
    )..where((table) => table.id.equals(ownerId))).getSingleOrNull();
  }

  // Save or update authenticated device-owner information.
  Future<void> saveDeviceOwner({
    required String id,
    String? email,
    String? displayName,
    String? contactNumber,
  }) async {
    if (id.trim().isEmpty) {
      throw ArgumentError('Owner ID cannot be empty.');
    }

    await _database
        .into(_database.deviceOwners)
        .insertOnConflictUpdate(
          DeviceOwnersCompanion.insert(
            id: id,
            email: Value(email),
            displayName: Value(displayName),
            contactNumber: Value(contactNumber),
          ),
        );
  }

  // Create a feedback submission and its media records.
  // Both operations succeed or fail together.
  Future<int> createFeedbackSubmission({
    required String ownerId,
    required String userName,
    required String userEmail,
    required String contactNumber,
    required String bugDescription,
    required String deviceInfo,
    List<MediaAttachmentInput> media = const [],
  }) async {
    _validateRequiredFields(
      ownerId: ownerId,
      userName: userName,
      userEmail: userEmail,
      contactNumber: contactNumber,
      bugDescription: bugDescription,
      deviceInfo: deviceInfo,
    );

    for (final attachment in media) {
      attachment.validate();
    }

    return _database.transaction(() async {
      // Ensure the authenticated owner exists.
      final owner = await (_database.select(
        _database.deviceOwners,
      )..where((table) => table.id.equals(ownerId))).getSingleOrNull();

      if (owner == null) {
        throw StateError('Authenticated device owner not found.');
      }

      // Insert feedback submission.
      final submissionId = await _database
          .into(_database.feedbackSubmissions)
          .insert(
            FeedbackSubmissionsCompanion.insert(
              ownerId: ownerId,
              userName: userName.trim(),
              userEmail: userEmail.trim(),
              contactNumber: contactNumber.trim(),
              bugDescription: bugDescription.trim(),
              deviceInfo: deviceInfo.trim(),
            ),
          );

      // Insert associated media records.
      for (final attachment in media) {
        await _database
            .into(_database.mediaAttachments)
            .insert(
              MediaAttachmentsCompanion.insert(
                submissionId: submissionId,
                fileName: attachment.fileName,
                localPath: attachment.localPath,
                mediaType: attachment.mediaType,
                fileSizeBytes: attachment.fileSizeBytes,
              ),
            );
      }

      return submissionId;
    });
  }

  // Retrieve submissions belonging to a particular owner.
  Future<List<FeedbackSubmission>> getSubmissionsForOwner(
    String ownerId,
  ) async {
    return (_database.select(_database.feedbackSubmissions)
          ..where((table) => table.ownerId.equals(ownerId))
          ..orderBy([(table) => OrderingTerm.desc(table.submittedAt)]))
        .get();
  }

  // Retrieve media only when the submission belongs to the owner.
  Future<List<MediaAttachment>> getMediaForSubmission({
    required String ownerId,
    required int submissionId,
  }) async {
    final submission =
        await (_database.select(_database.feedbackSubmissions)..where(
              (table) =>
                  table.id.equals(submissionId) & table.ownerId.equals(ownerId),
            ))
            .getSingleOrNull();

    if (submission == null) {
      throw StateError('Submission not found for this owner.');
    }

    return (_database.select(
      _database.mediaAttachments,
    )..where((table) => table.submissionId.equals(submissionId))).get();
  }

  // Validate required feedback fields.
  void _validateRequiredFields({
    required String ownerId,
    required String userName,
    required String userEmail,
    required String contactNumber,
    required String bugDescription,
    required String deviceInfo,
  }) {
    final fields = {
      'Owner ID': ownerId,
      'User name': userName,
      'User email': userEmail,
      'Contact number': contactNumber,
      'Bug description': bugDescription,
      'Device information': deviceInfo,
    };

    for (final entry in fields.entries) {
      if (entry.value.trim().isEmpty) {
        throw ArgumentError('${entry.key} cannot be empty.');
      }
    }
  }
}

// Input model for media metadata.
class MediaAttachmentInput {
  const MediaAttachmentInput({
    required this.fileName,
    required this.localPath,
    required this.mediaType,
    required this.fileSizeBytes,
  });

  final String fileName;
  final String localPath;
  final String mediaType;
  final int fileSizeBytes;

  void validate() {
    if (fileName.trim().isEmpty || localPath.trim().isEmpty) {
      throw ArgumentError('Media filename and path are required.');
    }

    if (mediaType != 'image' && mediaType != 'video') {
      throw ArgumentError('Media type must be image or video.');
    }

    if (fileSizeBytes < 0) {
      throw ArgumentError('Media file size cannot be negative.');
    }
  }
}
