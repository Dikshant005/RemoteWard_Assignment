import '../entities/user_details.dart';

abstract interface class UserDetailsRepository {
  Future<void> saveUserDetails(UserDetails details);

  Future<UserDetails?> getUserDetails(String ownerId);
}
