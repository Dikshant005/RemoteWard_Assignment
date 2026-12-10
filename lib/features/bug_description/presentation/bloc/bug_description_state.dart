import 'package:equatable/equatable.dart';

enum BugDescriptionStatus { initial, editing, valid, submitted, failure }

class BugDescriptionState extends Equatable {
  const BugDescriptionState({
    this.status = BugDescriptionStatus.initial,
    this.description = '',
    this.errorMessage,
  });

  final BugDescriptionStatus status;
  final String description;
  final String? errorMessage;

  BugDescriptionState copyWith({
    BugDescriptionStatus? status,
    String? description,
    String? errorMessage,
    bool clearError = false,
  }) {
    return BugDescriptionState(
      status: status ?? this.status,
      description: description ?? this.description,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, description, errorMessage];
}
