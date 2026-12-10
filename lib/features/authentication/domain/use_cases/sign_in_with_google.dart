import 'package:remoteward_feedback_app/features/authentication/domain/entities/auth_user.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/repositories/auth_repository.dart';

class SignInWithGoogle {
  const SignInWithGoogle(this._repository);

  final AuthRepository _repository;

  Future<AuthUser> call() => _repository.signInWithGoogle();
}
