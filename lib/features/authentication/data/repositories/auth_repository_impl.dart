import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:remoteward_feedback_app/core/errors/auth_exception.dart';
import 'package:remoteward_feedback_app/features/authentication/data/mappers/auth_exception_mapper.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/entities/auth_user.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required FirebaseAuth firebaseAuth,
    required GoogleSignIn googleSignIn,
  }) : _firebaseAuth = firebaseAuth,
       _googleSignIn = googleSignIn;

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  @override
  Stream<AuthUser?> authStateChanges() {
    return _firebaseAuth.authStateChanges().transform(
      StreamTransformer<User?, AuthUser?>.fromHandlers(
        handleData: (user, sink) {
          sink.add(user == null ? null : _authUserFromFirebase(user));
        },
        handleError: (error, stackTrace, sink) {
          sink.addError(mapToAuthException(error), stackTrace);
        },
      ),
    );
  }

  @override
  Future<AuthUser> signInWithGoogle() async {
    try {
      if (!_googleSignIn.supportsAuthenticate()) {
        throw const AuthException(
          type: AuthErrorType.unsupported,
          message: AuthException.unsupportedMessage,
        );
      }

      final account = await _googleSignIn.authenticate();
      final idToken = requireGoogleIdToken(account.authentication.idToken);
      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );
      final firebaseUser = userCredential.user ?? _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        throw const AuthException(
          type: AuthErrorType.firebase,
          message: AuthException.missingUserMessage,
        );
      }
      return _authUserFromFirebase(firebaseUser);
    } on AuthException {
      rethrow;
    } catch (error) {
      throw mapToAuthException(error);
    }
  }

  @override
  Future<void> signOut() async {
    Object? googleError;
    try {
      await _googleSignIn.signOut();
    } catch (error) {
      googleError = error;
    }

    try {
      await _firebaseAuth.signOut();
    } catch (error) {
      throw mapToAuthException(error);
    }

    if (googleError != null) {
      throw mapToAuthException(googleError);
    }
  }
}

AuthUser _authUserFromFirebase(User user) {
  return AuthUser(
    id: user.uid,
    email: _blankToNull(user.email),
    displayName: _blankToNull(user.displayName),
    photoUrl: _blankToNull(user.photoURL),
  );
}

String? _blankToNull(String? value) {
  if (value == null) {
    return null;
  }
  final trimmed = value.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  return trimmed;
}
