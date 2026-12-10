import 'package:equatable/equatable.dart';

class UserDetails extends Equatable {
  const UserDetails({
    required this.ownerId,
    required this.name,
    required this.email,
    required this.contactNumber,
  });

  final String ownerId;
  final String name;
  final String email;
  final String contactNumber;

  @override
  List<Object?> get props => [ownerId, name, email, contactNumber];
}
