import 'package:equatable/equatable.dart';

import '../../domain/entities/media_attachment.dart';

abstract class MediaCollectionEvent extends Equatable {
  const MediaCollectionEvent();

  @override
  List<Object?> get props => [];
}

class PickImagesRequested extends MediaCollectionEvent {
  const PickImagesRequested();
}

class PickVideoRequested extends MediaCollectionEvent {
  const PickVideoRequested();
}

class RemoveMediaRequested extends MediaCollectionEvent {
  final MediaAttachment attachment;

  const RemoveMediaRequested(this.attachment);

  @override
  List<Object?> get props => [attachment];
}

class SubmitFeedbackRequested extends MediaCollectionEvent {
  final String ownerId;
  final String bugDescription;

  const SubmitFeedbackRequested({
    required this.ownerId,
    required this.bugDescription,
  });

  @override
  List<Object?> get props => [ownerId, bugDescription];
}
