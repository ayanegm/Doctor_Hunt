import 'package:doctor_hunt/core/models/user_type_enum.dart';

class UserEntity {
  final String uid;
  final String email;
  final UserType userType;

 const UserEntity({required this.uid, required this.email, required this.userType});
}
