import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:remoteward_feedback_app/core/errors/auth_exception.dart';

String requireGoogleIdToken(String? idToken) {
  if (idToken == null || idToken.trim().isEmpty) {
    throw const AuthException(
      type: AuthErrorType.missingIdToken,
      message: AuthException.missingIdTokenMessage,
    );
  }
  return idToken;
}

AuthException mapToAuthException(Object error) {
  if (error is AuthException) {
    return error;
  }
  if (error is GoogleSignInException) {
    return _fromGoogle(error);
  }
  if (error is FirebaseAuthException) {
    return _fromFirebaseAuth(error);
  }
  if (error is FirebaseException) {
    return _fromFirebase(error);
  }
  if (error is PlatformException) {
    return _fromPlatform(error);
  }
  if (error is TimeoutException || _isNetworkType(error)) {
    return const AuthException(
      type: AuthErrorType.network,
      message: AuthException.networkMessage,
    );
  }
  return const AuthException(
    type: AuthErrorType.unexpected,
    message: AuthException.unexpectedMessage,
  );
}

AuthException _fromGoogle(GoogleSignInException error) {
  switch (error.code) {
    case GoogleSignInExceptionCode.canceled:
      return const AuthException(
        type: AuthErrorType.cancelled,
        message: AuthException.cancelledMessage,
      );
    case GoogleSignInExceptionCode.unknownError:
      if (_looksLikeNetwork(error.description) ||
          _looksLikeNetwork(error.details?.toString())) {
        return const AuthException(
          type: AuthErrorType.network,
          message: AuthException.networkMessage,
        );
      }
      return AuthException(
        type: AuthErrorType.google,
        message: _nonEmpty(
          error.description,
          fallback: 'Google Sign-In failed.',
        ),
      );
    case GoogleSignInExceptionCode.interrupted:
      return AuthException(
        type: AuthErrorType.google,
        message: _nonEmpty(
          error.description,
          fallback: 'Sign-in was interrupted. Try again.',
        ),
      );
    case GoogleSignInExceptionCode.uiUnavailable:
      return AuthException(
        type: AuthErrorType.google,
        message: _nonEmpty(
          error.description,
          fallback: 'Google Sign-In could not be displayed. Try again.',
        ),
      );
    case GoogleSignInExceptionCode.userMismatch:
      return AuthException(
        type: AuthErrorType.google,
        message: _nonEmpty(
          error.description,
          fallback:
              'The selected Google account does not match the current session.',
        ),
      );
    case GoogleSignInExceptionCode.clientConfigurationError:
    case GoogleSignInExceptionCode.providerConfigurationError:
      return AuthException(
        type: AuthErrorType.google,
        message: _nonEmpty(
          error.description,
          fallback: AuthException.missingIdTokenMessage,
        ),
      );
  }
}

AuthException _fromFirebaseAuth(FirebaseAuthException error) {
  switch (error.code) {
    case 'network-request-failed':
      return const AuthException(
        type: AuthErrorType.network,
        message: AuthException.networkMessage,
      );
    case 'web-context-canceled':
    case 'web-context-cancelled':
    case 'popup-closed-by-user':
    case 'cancelled-popup-request':
    case 'user-cancelled':
    case 'canceled':
      return const AuthException(
        type: AuthErrorType.cancelled,
        message: AuthException.cancelledMessage,
      );
    default:
      return AuthException(
        type: AuthErrorType.firebase,
        message: _nonEmpty(
          error.message,
          fallback: 'Firebase authentication failed (${error.code}).',
        ),
      );
  }
}

AuthException _fromFirebase(FirebaseException error) {
  if (error.code == 'network-request-failed' ||
      _looksLikeNetwork(error.message)) {
    return const AuthException(
      type: AuthErrorType.network,
      message: AuthException.networkMessage,
    );
  }
  return AuthException(
    type: AuthErrorType.firebase,
    message: _nonEmpty(
      error.message,
      fallback: 'Firebase authentication failed (${error.code}).',
    ),
  );
}

AuthException _fromPlatform(PlatformException error) {
  if (_looksLikeNetwork(error.code) ||
      _looksLikeNetwork(error.message) ||
      _looksLikeNetwork('${error.details}')) {
    return const AuthException(
      type: AuthErrorType.network,
      message: AuthException.networkMessage,
    );
  }
  return AuthException(
    type: AuthErrorType.google,
    message: _nonEmpty(
      error.message,
      fallback: 'Google Sign-In failed (${error.code}).',
    ),
  );
}

bool _isNetworkType(Object error) {
  const names = <String>{
    'SocketException',
    'HttpException',
    'HandshakeException',
    'TlsException',
    'ClientException',
  };
  return names.contains(error.runtimeType.toString());
}

bool _looksLikeNetwork(String? value) {
  if (value == null || value.isEmpty) {
    return false;
  }
  final text = value.toLowerCase();
  return text.contains('network') ||
      text.contains('socket') ||
      text.contains('timed out') ||
      text.contains('timeout') ||
      text.contains('offline') ||
      text.contains('failed host lookup') ||
      text.contains('connection reset') ||
      text.contains('connection refused') ||
      text.contains('connection abort');
}

String _nonEmpty(String? value, {required String fallback}) {
  final trimmed = value?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return fallback;
  }
  return trimmed;
}
