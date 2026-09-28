import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/core/models/user_type_enum.dart';
import 'package:doctor_hunt/features/common/auth/domain/entities/user_entity.dart';
import 'package:doctor_hunt/features/common/auth/domain/repository/base_auth_repo.dart';

class SignUpUseCase {
  final BaseAuthRepo repository;

  SignUpUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
    required String name,
    required UserType userType,
    File? imageFile,
  }) async {
    return await repository.signUp(
      email: email,
      password: password,
      name: name,
      userType: userType,
      imageFile: imageFile,
    );
  }
}