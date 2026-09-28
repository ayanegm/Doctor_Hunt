import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/core/models/user_type_enum.dart';
import 'package:doctor_hunt/features/common/auth/domain/entities/user_entity.dart';

abstract class BaseAuthRepo {
  Future<Either<Failure, UserEntity>> signIn({
    required String email,
    required String password,
  });
  Future<Either<Failure, UserEntity>> signUp({
    required String email,
    required String password,
    required String name,
    required UserType userType,
    File? imageFile,
  });
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, void>> forgetPassword({
    required String email,
  });
}
