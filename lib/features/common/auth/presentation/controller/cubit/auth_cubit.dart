import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:doctor_hunt/cache/cache_helper.dart';
import 'package:doctor_hunt/core/models/user_type_enum.dart';
import 'package:doctor_hunt/features/common/auth/domain/repository/base_auth_repo.dart';
import 'package:doctor_hunt/features/common/auth/presentation/controller/cubit/auth_state.dart';
import 'package:doctor_hunt/core/models/user_model.dart';
import 'package:flutter/material.dart';

class AuthCubit extends Cubit<AuthState> {
  final BaseAuthRepo _authRepository;

  AuthCubit(this._authRepository) : super(AuthInitialState());

  UserModel? currentUser;

  Future<void> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    required UserType userType,
    File? imageFile,
  }) async {
    emit(AuthLoadingState());

    final result = await _authRepository.signUp(
      email: email,
      password: password,
      name: name,
      userType: userType,
      imageFile: imageFile,
    );

    result.fold(
      (failure) => emit(AuthFailureState(errorMessage: failure.message)),
      (userEntity) {
        currentUser = userEntity as UserModel;
        emit(AuthSignedUp());
      },
    );
  }

  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    final result = await _authRepository.signIn(
      email: email,
      password: password,
    );

    result.fold(
      (failure) => emit(AuthFailureState(errorMessage: failure.message)),
      (userEntity) async {
        currentUser = userEntity as UserModel;

        String userJsonString = jsonEncode(currentUser!.toJson());
        await CacheData.setData(key: 'cached_user', value: userJsonString);

        emit(AuthUserLoaded(userModel: currentUser!));
      },
    );
  }

  Future<void> userLogout() async {
    emit(AuthLoadingState());

    final result = await _authRepository.logout();

    result.fold(
      (failure) => emit(AuthFailureState(errorMessage: failure.message)),
      (_) => emit(AuthLoggedOutSuccessState()),
    );
  }

  Future<void> forgetPassword({required String email}) async {
    emit(AuthLoadingState());

    final result = await _authRepository.forgetPassword(email: email);

    result.fold(
      (failure) => emit(AuthFailureState(errorMessage: failure.message)),
      (_) => emit(AuthForgotPasswordSuccessState()),
    );
  }
}
