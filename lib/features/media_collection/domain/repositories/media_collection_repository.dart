import '../entities/media_attachment.dart';

abstract class MediaCollectionRepository {
  Future<List<MediaAttachment>> pickImages();

  Future<MediaAttachment?> pickVideo();

  Future<void> removeMedia(MediaAttachment attachment);
}
