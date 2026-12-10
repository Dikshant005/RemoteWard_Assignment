import 'package:equatable/equatable.dart';

import '../../domain/entities/user_details.dart';

enum UserDetailsStatus { initial, loading, loaded, saving, saved, failure }

class UserDetailsState extends Equatable {
  const UserDetailsState({
    this.status = UserDetailsStatus.initial,
    this.details,
    this.errorMessage,
  });

  final UserDetailsStatus status;
  final UserDetails? details;
  final String? errorMessage;

  UserDetailsState copyWith({
    UserDetailsStatus? status,
    UserDetails? details,
    String? errorMessage,
    bool clearError = false,
  }) {
    return UserDetailsState(
      status: status ?? this.status,
      details: details ?? this.details,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, details, errorMessage];
}
