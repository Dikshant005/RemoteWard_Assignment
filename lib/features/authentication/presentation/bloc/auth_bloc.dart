import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:remoteward_feedback_app/core/errors/auth_exception.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/entities/auth_user.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/use_cases/sign_in_with_google.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/use_cases/sign_out.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required AuthRepository authRepository,
    required SignInWithGoogle signInWithGoogle,
    required SignOut signOut,
  }) : _authRepository = authRepository,
       _signInWithGoogle = signInWithGoogle,
       _signOut = signOut,
       super(const AuthInitial()) {
    on<AuthStarted>(_onStarted, transformer: _sequential());
    on<AuthSignInRequested>(_onSignInRequested, transformer: _sequential());
    on<AuthSignOutRequested>(_onSignOutRequested, transformer: _sequential());
    on<_AuthSessionChanged>(_onSessionChanged, transformer: _sequential());
    on<_AuthSessionErrored>(_onSessionErrored, transformer: _sequential());
  }

  final AuthRepository _authRepository;
  final SignInWithGoogle _signInWithGoogle;
  final SignOut _signOut;
  StreamSubscription<AuthUser?>? _authSubscription;

  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) async {
    if (_authSubscription != null) {
      return;
    }
    _authSubscription = _authRepository.authStateChanges().listen(
      (user) {
        if (!isClosed) {
          add(_AuthSessionChanged(user));
        }
      },
      onError: (Object error, StackTrace _) {
        if (!isClosed) {
          add(_AuthSessionErrored(error));
        }
      },
    );
  }

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (state is AuthInProgress || state.sessionUser != null) {
      return;
    }
    emit(const AuthInProgress());
    try {
      final user = await _signInWithGoogle();
      if (emit.isDone) {
        return;
      }
      emit(Authenticated(user));
    } on AuthException catch (error) {
      if (emit.isDone) {
        return;
      }
      emit(AuthFailure(error));
    } catch (_) {
      if (emit.isDone) {
        return;
      }
      emit(
        const AuthFailure(
          AuthException(
            type: AuthErrorType.unexpected,
            message: AuthException.unexpectedMessage,
          ),
        ),
      );
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final user = state.sessionUser;
    if (user == null || state is AuthSignOutInProgress) {
      return;
    }
    emit(AuthSignOutInProgress(user));
    try {
      await _signOut();
      if (emit.isDone || state is Unauthenticated || state is AuthFailure) {
        return;
      }
      emit(const Unauthenticated());
    } on AuthException catch (error) {
      if (emit.isDone) {
        return;
      }
      emit(AuthFailure(error, user: user));
    } catch (_) {
      if (emit.isDone) {
        return;
      }
      emit(
        AuthFailure(
          const AuthException(
            type: AuthErrorType.unexpected,
            message: AuthException.unexpectedMessage,
          ),
          user: user,
        ),
      );
    }
  }

  void _onSessionChanged(_AuthSessionChanged event, Emitter<AuthState> emit) {
    final incoming = event.user;
    if (incoming != null) {
      emit(Authenticated(incoming));
      return;
    }

    if (state is AuthInProgress) {
      return;
    }

    if (state case AuthFailure(:final exception, :final user)) {
      if (user != null) {
        emit(AuthFailure(exception));
      }
      return;
    }

    emit(const Unauthenticated());
  }

  void _onSessionErrored(_AuthSessionErrored event, Emitter<AuthState> emit) {
    final error = event.error;
    final exception = error is AuthException
        ? error
        : const AuthException(
            type: AuthErrorType.unexpected,
            message: AuthException.unexpectedMessage,
          );
    emit(AuthFailure(exception, user: state.sessionUser));
  }

  @override
  Future<void> close() async {
    await _authSubscription?.cancel();
    _authSubscription = null;
    return super.close();
  }
}

EventTransformer<E> _sequential<E>() {
  return (events, mapper) => events.asyncExpand(mapper);
}
