import 'package:doctor_hunt/core/models/user_model.dart';
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object> get props => [];
}

class AuthInitialState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthSignedUp extends AuthState {}

class AuthUserLoaded extends AuthState {
  final UserModel userModel;
  const AuthUserLoaded({required this.userModel});
  @override
  List<Object> get props => [userModel];
}

class AuthLoggedOutSuccessState extends AuthState {}

class AuthForgotPasswordSuccessState extends AuthState {}

class AuthFailureState extends AuthState {
  final String errorMessage;
  const AuthFailureState({required this.errorMessage});
  @override
  List<Object> get props => [errorMessage];
}
