import 'package:flutter_bloc/flutter_bloc.dart';

import 'bug_description_event.dart';
import 'bug_description_state.dart';

class BugDescriptionBloc
    extends Bloc<BugDescriptionEvent, BugDescriptionState> {
  BugDescriptionBloc() : super(const BugDescriptionState()) {
    on<DescriptionChanged>(_onDescriptionChanged);
    on<SubmitBugDescription>(_onSubmitBugDescription);
  }

  void _onDescriptionChanged(
    DescriptionChanged event,
    Emitter<BugDescriptionState> emit,
  ) {
    emit(
      state.copyWith(
        description: event.description,
        status: BugDescriptionStatus.editing,
        clearError: true,
      ),
    );
  }

  void _onSubmitBugDescription(
    SubmitBugDescription event,
    Emitter<BugDescriptionState> emit,
  ) {
    if (state.description.trim().length < 10) {
      emit(
        state.copyWith(
          status: BugDescriptionStatus.failure,
          errorMessage: 'Please describe the issue in at least 10 characters.',
        ),
      );
      return;
    }

    emit(
      state.copyWith(status: BugDescriptionStatus.submitted, clearError: true),
    );
  }
}
