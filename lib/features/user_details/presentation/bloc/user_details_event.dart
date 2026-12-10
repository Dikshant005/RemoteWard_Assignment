import 'package:equatable/equatable.dart';

import '../../domain/entities/user_details.dart';

sealed class UserDetailsEvent extends Equatable {
  const UserDetailsEvent();

  @override
  List<Object?> get props => [];
}

final class LoadUserDetails extends UserDetailsEvent {
  const LoadUserDetails(this.ownerId);

  final String ownerId;

  @override
  List<Object?> get props => [ownerId];
}

final class SubmitUserDetails extends UserDetailsEvent {
  const SubmitUserDetails(this.details);

  final UserDetails details;

  @override
  List<Object?> get props => [details];
}
