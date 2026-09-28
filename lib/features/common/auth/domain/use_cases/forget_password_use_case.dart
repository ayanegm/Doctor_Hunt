import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/features/common/auth/domain/repository/base_auth_repo.dart';

class ForgetPasswordUseCase {
  final BaseAuthRepo repository;

  ForgetPasswordUseCase(this.repository);

  Future<Either<Failure, void>> call({required String email}) async {
    return await repository.forgetPassword(email: email);
  }
}