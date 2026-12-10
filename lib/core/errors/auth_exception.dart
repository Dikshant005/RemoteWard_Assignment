import 'package:equatable/equatable.dart';

enum AuthErrorType {
  cancelled,
  network,
  missingIdToken,
  unsupported,
  google,
  firebase,
  unexpected,
}

class AuthException extends Equatable implements Exception {
  const AuthException({required this.type, required this.message});

  final AuthErrorType type;
  final String message;

  static const String cancelledMessage = 'Sign-in was cancelled.';

  static const String networkMessage =
      'Network connection failed. Check the connection and try again.';

  static const String missingIdTokenMessage =
      'Google did not return an ID token. In Firebase, enable the Google '
      'sign-in provider and add this Android app\'s SHA-1 certificate so the '
      'OAuth client is created.';

  static const String unsupportedMessage =
      'Google Sign-In is not available on this platform.';

  static const String unexpectedMessage = 'Something went wrong. Try again.';

  static const String missingUserMessage =
      'Firebase did not return a signed-in user.';

  bool get isCancellation => type == AuthErrorType.cancelled;

  @override
  List<Object?> get props => [type, message];

  @override
  String toString() => 'AuthException($type, $message)';
}
