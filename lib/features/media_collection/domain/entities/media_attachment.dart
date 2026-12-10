import 'package:equatable/equatable.dart';

enum MediaType { image, video }

class MediaAttachment extends Equatable {
  final String id;
  final String fileName;
  final String localPath;
  final MediaType mediaType;
  final int fileSizeBytes;

  const MediaAttachment({
    required this.id,
    required this.fileName,
    required this.localPath,
    required this.mediaType,
    required this.fileSizeBytes,
  });

  @override
  List<Object?> get props => [
    id,
    fileName,
    localPath,
    mediaType,
    fileSizeBytes,
  ];
}
