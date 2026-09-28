import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/core/models/user_type_enum.dart';
import 'package:doctor_hunt/core/services/cloudinary_service.dart';
import 'package:doctor_hunt/core/models/user_model.dart';
import 'package:doctor_hunt/features/common/auth/data/service/auth_services.dart';
import 'package:doctor_hunt/features/common/auth/domain/repository/base_auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepoImpl implements BaseAuthRepo {
  final AuthFirebaseServices _authWebServices;
  AuthRepoImpl(this._authWebServices);
  @override
  Future<Either<Failure, UserModel>> signUp({
    required String email,
    required String password,
    required String name,
    required UserType userType,
    File? imageFile,
  }) async {
    try {
      UserCredential credential = await _authWebServices.createUserWithEmail(
        email: email,
        password: password,
      );
      String uid = credential.user!.uid;
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await CloudinaryService.uploadImage(imageFile);
        print('Cloudinary uploaded URL: $imageUrl');
      } else {
        print('ImageFile is NULL in repository!');
      }
      UserModel userModel = UserModel(
        uid: uid,
        userType: userType,
        name: name,
        email: email,
        imageUrl: imageUrl,
      );
      await _authWebServices.saveUserData(
        uid: uid,
        userData: userModel.toJson(),
        userType: userType.nameValue,
      );
      return Right(userModel);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential credential = await _authWebServices.signInUserWithEmail(
        email: email,
        password: password,
      );
      String uid = credential.user!.uid;
      Map<String, dynamic>? userData = await _authWebServices.getUserModel(
        uid: uid,
      );
      if (userData == null) {
        return const Left(ServerFailure("User data not found in database"));
      }
      log(userData.toString(), name: 'AuthRepoImpl');
      return Right(UserModel.fromJson(userData));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _authWebServices.logout();
      return Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to logout $e'));
    }
  }

  @override
  Future<Either<Failure, void>> forgetPassword({required String email}) async {
    try {
      await _authWebServices.forgetPassword(email);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
