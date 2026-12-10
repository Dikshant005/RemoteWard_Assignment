import 'package:equatable/equatable.dart';

import '../../domain/entities/media_attachment.dart';

enum MediaCollectionStatus {
  initial,
  loading,
  loaded,
  submitting,
  submitted,
  failure,
}

class MediaCollectionState extends Equatable {
  final MediaCollectionStatus status;
  final List<MediaAttachment> attachments;
  final String? errorMessage;

  const MediaCollectionState({
    this.status = MediaCollectionStatus.initial,
    this.attachments = const [],
    this.errorMessage,
  });

  MediaCollectionState copyWith({
    MediaCollectionStatus? status,
    List<MediaAttachment>? attachments,
    String? errorMessage,
  }) {
    return MediaCollectionState(
      status: status ?? this.status,
      attachments: attachments ?? this.attachments,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, attachments, errorMessage];
}
