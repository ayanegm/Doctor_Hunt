import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/features/common/auth/domain/entities/user_entity.dart';
import 'package:doctor_hunt/features/common/auth/domain/repository/base_auth_repo.dart';

class LoginUseCase {
  final BaseAuthRepo baseAuthRepo;
  LoginUseCase(this.baseAuthRepo);
  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) async {
    return await baseAuthRepo.signIn(email: email, password: password);
  }
}
