import 'package:doctor_hunt/core/models/user_type_enum.dart';
import 'package:doctor_hunt/features/common/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final String name;
  final String? imageUrl;

  const UserModel({
    this.imageUrl,
    required super.uid,
    required super.userType,
    required this.name,
    required super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userType: UserType.fromString(json['userType'] ?? ''),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      uid: json['uid'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'uid': uid,
      'userType': userType.nameValue,
      'imageUrl': imageUrl ?? '',
    };
  }
}