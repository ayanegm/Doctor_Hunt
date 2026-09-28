import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/cache/cache_helper.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/core/models/user_model.dart';
import 'package:doctor_hunt/core/models/user_type_enum.dart';
import 'package:doctor_hunt/features/common/auth/domain/repository/base_auth_repo.dart';
import 'package:doctor_hunt/features/common/auth/presentation/controller/cubit/auth_cubit.dart';
import 'package:doctor_hunt/features/common/auth/presentation/controller/cubit/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

@GenerateMocks([BaseAuthRepo])
import 'auth_cubit_test.mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await CacheData.cacheInitialization();
  });
  late AuthCubit authCubit;
  late MockBaseAuthRepo mockAuthRepo;

  setUp(() {
    mockAuthRepo = MockBaseAuthRepo();
    authCubit = AuthCubit(mockAuthRepo);
  });

  tearDown(() {
    authCubit.close();
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tName = 'Aya';
  const tUserType = UserType.patient;
  const tUser = UserModel(
    uid: '123',
    email: tEmail,
    name: tName,
    userType: tUserType,
  );

  group('AuthCubit - Sign In', () {
    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoadingState, AuthUserLoaded] when sign in is successful',
      build: () {
        when(
          mockAuthRepo.signIn(email: tEmail, password: tPassword),
        ).thenAnswer((_) async => const Right(tUser));
        return authCubit;
      },
      act: (cubit) =>
          cubit.signInWithEmailAndPassword(email: tEmail, password: tPassword),
      expect: () => [AuthLoadingState(), isA<AuthUserLoaded>()],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoadingState, AuthFailureState] when sign in fails',
      build: () {
        when(
          mockAuthRepo.signIn(email: tEmail, password: tPassword),
        ).thenAnswer((_) async => const Left(ServerFailure('Sign in failed')));
        return authCubit;
      },
      act: (cubit) =>
          cubit.signInWithEmailAndPassword(email: tEmail, password: tPassword),
      expect: () => [
        AuthLoadingState(),
        AuthFailureState(errorMessage: 'Sign in failed'),
      ],
    );
  });

  group('AuthCubit - Sign Up', () {
    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoadingState, AuthSignedUp] when sign up is successful',
      build: () {
        when(
          mockAuthRepo.signUp(
            email: tEmail,
            password: tPassword,
            name: tName,
            userType: tUserType,
            imageFile: null,
          ),
        ).thenAnswer((_) async => const Right(tUser));
        return authCubit;
      },
      act: (cubit) => cubit.signUpWithEmailAndPassword(
        email: tEmail,
        password: tPassword,
        name: tName,
        userType: tUserType,
        imageFile: null,
      ),
      expect: () => [AuthLoadingState(), AuthSignedUp()],
    );
  });

  group('AuthCubit - Logout', () {
    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoadingState, AuthLoggedOutSuccessState] when logout is successful',
      build: () {
        when(mockAuthRepo.logout()).thenAnswer((_) async => const Right(null));
        return authCubit;
      },
      act: (cubit) => cubit.userLogout(),
      expect: () => [AuthLoadingState(), AuthLoggedOutSuccessState()],
    );
  });

  group('AuthCubit - Forget Password', () {
    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoadingState, AuthForgotPasswordSuccessState] when forgetPassword is successful',
      build: () {
        when(
          mockAuthRepo.forgetPassword(email: tEmail),
        ).thenAnswer((_) async => const Right(null));
        return authCubit;
      },
      act: (cubit) => cubit.forgetPassword(email: tEmail),
      expect: () => [AuthLoadingState(), AuthForgotPasswordSuccessState()],
    );
  });
}
