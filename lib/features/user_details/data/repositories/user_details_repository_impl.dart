import 'package:remoteward_feedback_app/core/database/database_service.dart';
import 'package:remoteward_feedback_app/features/user_details/domain/entities/user_details.dart';
import 'package:remoteward_feedback_app/features/user_details/domain/repositories/user_details_repository.dart';

class UserDetailsRepositoryImpl implements UserDetailsRepository {
  UserDetailsRepositoryImpl(this._databaseService);

  final DatabaseService _databaseService;

  @override
  Future<void> saveUserDetails(UserDetails details) async {
    await _databaseService.saveDeviceOwner(
      id: details.ownerId,
      email: details.email.trim(),
      displayName: details.name.trim(),
      contactNumber: details.contactNumber.trim(),
    );
  }

  @override
  Future<UserDetails?> getUserDetails(String ownerId) async {
    final owner = await _databaseService.getDeviceOwner(ownerId);

    if (owner == null) {
      return null;
    }

    // A saved owner record may not have completed the details form.
    if (owner.displayName == null ||
        owner.email == null ||
        owner.contactNumber == null) {
      return null;
    }

    return UserDetails(
      ownerId: owner.id,
      name: owner.displayName!,
      email: owner.email!,
      contactNumber: owner.contactNumber!,
    );
  }
}
