import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/media_collection_repository.dart';
import '../../domain/repositories/feedback_submission_repository.dart';
import 'media_collection_event.dart';
import 'media_collection_state.dart';

class MediaCollectionBloc
    extends Bloc<MediaCollectionEvent, MediaCollectionState> {
  final MediaCollectionRepository _repository;
  final FeedbackSubmissionRepository _submissionRepository;

  MediaCollectionBloc({
    required MediaCollectionRepository repository,
    required FeedbackSubmissionRepository submissionRepository,
  }) : _repository = repository,
       _submissionRepository = submissionRepository,
       super(const MediaCollectionState()) {
    on<PickImagesRequested>(_onPickImages);
    on<PickVideoRequested>(_onPickVideo);
    on<RemoveMediaRequested>(_onRemoveMedia);
    on<SubmitFeedbackRequested>(_onSubmitFeedback);
  }

  Future<void> _onPickImages(
    PickImagesRequested event,
    Emitter<MediaCollectionState> emit,
  ) async {
    emit(state.copyWith(status: MediaCollectionStatus.loading));

    try {
      final images = await _repository.pickImages();

      emit(
        state.copyWith(
          status: MediaCollectionStatus.loaded,
          attachments: [...state.attachments, ...images],
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: MediaCollectionStatus.failure,
          errorMessage: 'Unable to select images: $error',
        ),
      );
    }
  }

  Future<void> _onPickVideo(
    PickVideoRequested event,
    Emitter<MediaCollectionState> emit,
  ) async {
    emit(state.copyWith(status: MediaCollectionStatus.loading));

    try {
      final video = await _repository.pickVideo();

      if (video != null) {
        emit(
          state.copyWith(
            status: MediaCollectionStatus.loaded,
            attachments: [...state.attachments, video],
          ),
        );
      } else {
        emit(state.copyWith(status: MediaCollectionStatus.loaded));
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: MediaCollectionStatus.failure,
          errorMessage: 'Unable to select video: $error',
        ),
      );
    }
  }

  Future<void> _onRemoveMedia(
    RemoveMediaRequested event,
    Emitter<MediaCollectionState> emit,
  ) async {
    try {
      await _repository.removeMedia(event.attachment);

      final updatedAttachments = state.attachments
          .where((item) => item.id != event.attachment.id)
          .toList();

      emit(
        state.copyWith(
          status: MediaCollectionStatus.loaded,
          attachments: updatedAttachments,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: MediaCollectionStatus.failure,
          errorMessage: 'Unable to remove attachment: $error',
        ),
      );
    }
  }

  Future<void> _onSubmitFeedback(
    SubmitFeedbackRequested event,
    Emitter<MediaCollectionState> emit,
  ) async {
    emit(state.copyWith(status: MediaCollectionStatus.submitting));

    try {
      await _submissionRepository.submitFeedback(
        ownerId: event.ownerId,
        bugDescription: event.bugDescription,
        attachments: state.attachments,
      );

      emit(state.copyWith(status: MediaCollectionStatus.submitted));
    } catch (error) {
      emit(
        state.copyWith(
          status: MediaCollectionStatus.failure,
          errorMessage: 'Unable to submit feedback: $error',
        ),
      );
    }
  }
}
