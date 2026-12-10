import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/database/database_service.dart';
import '../../../../core/device/device_info_service.dart';
import '../../domain/entities/media_attachment.dart';
import '../../domain/repositories/feedback_submission_repository.dart';

class FeedbackSubmissionRepositoryImpl implements FeedbackSubmissionRepository {
  final FirebaseAuth _firebaseAuth;
  final DatabaseService _databaseService;
  final DeviceInfoService _deviceInfoService;

  FeedbackSubmissionRepositoryImpl({
    required FirebaseAuth firebaseAuth,
    required DatabaseService databaseService,
    required DeviceInfoService deviceInfoService,
  }) : _firebaseAuth = firebaseAuth,
       _databaseService = databaseService,
       _deviceInfoService = deviceInfoService;

  @override
  Future<int> submitFeedback({
    required String ownerId,
    required String bugDescription,
    required List<MediaAttachment> attachments,
  }) async {
    final firebaseUser = _firebaseAuth.currentUser;

    if (firebaseUser == null) {
      throw StateError('You must be signed in to submit feedback.');
    }

    // Always use the authenticated Firebase user's ID.
    if (firebaseUser.uid != ownerId) {
      throw StateError(
        'The authenticated user does not match the submission owner.',
      );
    }

    final owner = await _databaseService.getDeviceOwner(firebaseUser.uid);

    if (owner == null) {
      throw StateError(
        'User details were not found. Please enter your details again.',
      );
    }

    final userName = owner.displayName?.trim() ?? '';
    final userEmail = owner.email?.trim() ?? '';
    final contactNumber = owner.contactNumber?.trim() ?? '';

    if (userName.isEmpty || userEmail.isEmpty || contactNumber.isEmpty) {
      throw StateError('Please complete your user details before submitting.');
    }

    final description = bugDescription.trim();

    if (description.length < 10) {
      throw StateError('Please provide a more detailed bug description.');
    }

    final deviceInfo = await _deviceInfoService.getDeviceInfo();

    final mediaInputs = attachments.map((attachment) {
      return MediaAttachmentInput(
        fileName: attachment.fileName,
        localPath: attachment.localPath,
        mediaType: attachment.mediaType.name,
        fileSizeBytes: attachment.fileSizeBytes,
      );
    }).toList();

    return _databaseService.createFeedbackSubmission(
      ownerId: firebaseUser.uid,
      userName: userName,
      userEmail: userEmail,
      contactNumber: contactNumber,
      bugDescription: description,
      deviceInfo: deviceInfo,
      media: mediaInputs,
    );
  }
}
