part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  AuthUser? get sessionUser => switch (this) {
    Authenticated(:final user) => user,
    AuthSignOutInProgress(:final user) => user,
    AuthFailure(:final user) => user,
    AuthInitial() || AuthInProgress() || Unauthenticated() => null,
  };

  @override
  List<Object?> get props => const [];
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthInProgress extends AuthState {
  const AuthInProgress();
}

final class Authenticated extends AuthState {
  const Authenticated(this.user);

  final AuthUser user;

  @override
  List<Object?> get props => [user];
}

final class Unauthenticated extends AuthState {
  const Unauthenticated();
}

final class AuthSignOutInProgress extends AuthState {
  const AuthSignOutInProgress(this.user);

  final AuthUser user;

  @override
  List<Object?> get props => [user];
}

final class AuthFailure extends AuthState {
  const AuthFailure(this.exception, {this.user});

  final AuthException exception;
  final AuthUser? user;

  @override
  List<Object?> get props => [exception, user];
}
