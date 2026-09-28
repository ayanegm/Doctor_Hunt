import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/features/common/auth/domain/repository/base_auth_repo.dart';

class LogoutUseCase {
  final BaseAuthRepo repository;

  LogoutUseCase(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.logout();
  }
}