import '../entities/media_attachment.dart';

abstract class FeedbackSubmissionRepository {
  Future<int> submitFeedback({
    required String ownerId,
    required String bugDescription,
    required List<MediaAttachment> attachments,
  });
}
