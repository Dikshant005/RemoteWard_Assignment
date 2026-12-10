import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../domain/entities/media_attachment.dart';
import '../../domain/repositories/media_collection_repository.dart';

class MediaCollectionRepositoryImpl implements MediaCollectionRepository {
  final ImagePicker _imagePicker;

  MediaCollectionRepositoryImpl({ImagePicker? imagePicker})
    : _imagePicker = imagePicker ?? ImagePicker();

  @override
  Future<List<MediaAttachment>> pickImages() async {
    final selectedImages = await _imagePicker.pickMultiImage();

    if (selectedImages.isEmpty) {
      return [];
    }

    final attachments = <MediaAttachment>[];

    for (final image in selectedImages) {
      attachments.add(await _copyToAppStorage(image, MediaType.image));
    }

    return attachments;
  }

  @override
  Future<MediaAttachment?> pickVideo() async {
    final selectedVideo = await _imagePicker.pickVideo(
      source: ImageSource.gallery,
    );

    if (selectedVideo == null) {
      return null;
    }

    return _copyToAppStorage(selectedVideo, MediaType.video);
  }

  Future<MediaAttachment> _copyToAppStorage(
    XFile source,
    MediaType mediaType,
  ) async {
    final appDirectory = await getApplicationDocumentsDirectory();

    final mediaDirectory = Directory(
      p.join(appDirectory.path, 'feedback_media'),
    );

    if (!await mediaDirectory.exists()) {
      await mediaDirectory.create(recursive: true);
    }

    final originalName = p.basename(source.path);
    final extension = p.extension(originalName);

    final uniqueName =
        '${DateTime.now().microsecondsSinceEpoch}_'
        '${mediaType.name}$extension';

    final destinationPath = p.join(mediaDirectory.path, uniqueName);

    final copiedFile = await File(source.path).copy(destinationPath);
    final fileSize = await copiedFile.length();

    return MediaAttachment(
      id: uniqueName,
      fileName: originalName,
      localPath: copiedFile.path,
      mediaType: mediaType,
      fileSizeBytes: fileSize,
    );
  }

  @override
  Future<void> removeMedia(MediaAttachment attachment) async {
    final file = File(attachment.localPath);

    if (await file.exists()) {
      await file.delete();
    }
  }
}
