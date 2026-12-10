import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';

import '../../domain/repositories/user_details_repository.dart';
import '../../domain/use_cases/save_user_details.dart';
import 'user_details_event.dart';
import 'user_details_state.dart';

class UserDetailsBloc extends Bloc<UserDetailsEvent, UserDetailsState> {
  UserDetailsBloc({
    required UserDetailsRepository repository,
    required SaveUserDetails saveUserDetails,
  }) : _repository = repository,
       _saveUserDetails = saveUserDetails,
       super(const UserDetailsState()) {
    on<LoadUserDetails>(_onLoadUserDetails);
    on<SubmitUserDetails>(_onSubmitUserDetails);
  }

  final UserDetailsRepository _repository;
  final SaveUserDetails _saveUserDetails;

  Future<void> _onLoadUserDetails(
    LoadUserDetails event,
    Emitter<UserDetailsState> emit,
  ) async {
    emit(state.copyWith(status: UserDetailsStatus.loading, clearError: true));

    try {
      final details = await _repository.getUserDetails(event.ownerId);

      emit(state.copyWith(status: UserDetailsStatus.loaded, details: details));
    } catch (error) {
      debugPrint('USER DETAILS SAVE ERROR: $error');

      emit(
        state.copyWith(
          status: UserDetailsStatus.failure,
          errorMessage: 'Unable to save your details. Please try again.',
        ),
      );
    }
  }

  Future<void> _onSubmitUserDetails(
    SubmitUserDetails event,
    Emitter<UserDetailsState> emit,
  ) async {
    emit(state.copyWith(status: UserDetailsStatus.saving, clearError: true));

    try {
      await _saveUserDetails(event.details);

      emit(
        state.copyWith(status: UserDetailsStatus.saved, details: event.details),
      );
    } on ArgumentError catch (error) {
      emit(
        state.copyWith(
          status: UserDetailsStatus.failure,
          errorMessage: error.message.toString(),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: UserDetailsStatus.failure,
          errorMessage: 'Unable to save your details. Please try again.',
        ),
      );
    }
  }
}
