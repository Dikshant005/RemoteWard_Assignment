import '../entities/user_details.dart';
import '../repositories/user_details_repository.dart';

class SaveUserDetails {
  const SaveUserDetails(this._repository);

  final UserDetailsRepository _repository;

  Future<void> call(UserDetails details) async {
    _validate(details);
    await _repository.saveUserDetails(details);
  }

  void _validate(UserDetails details) {
    if (details.ownerId.trim().isEmpty) {
      throw ArgumentError('Owner ID is required.');
    }

    if (details.name.trim().isEmpty) {
      throw ArgumentError('Name is required.');
    }

    if (details.email.trim().isEmpty ||
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(details.email.trim())) {
      throw ArgumentError('Enter a valid email address.');
    }

    if (!RegExp(r'^[0-9]{10}$').hasMatch(details.contactNumber.trim())) {
      throw ArgumentError('Enter a valid 10-digit contact number.');
    }
  }
}
