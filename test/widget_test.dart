import 'package:doctor_hunt/features/common/auth/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:doctor_hunt/features/common/auth/presentation/controller/cubit/auth_cubit.dart';
import 'package:doctor_hunt/features/common/auth/presentation/controller/cubit/auth_state.dart';
import 'package:doctor_hunt/dependancy_injection.dart'; // تأكد إن مسار getIt عندك هنا

class MockAuthCubit extends MockCubit<AuthState> implements AuthCubit {}

void main() {
  testWidgets('LoginPage renders correctly', (WidgetTester tester) async {
    final mockCubit = MockAuthCubit();

    if (getIt.isRegistered<AuthCubit>()) {
      getIt.unregister<AuthCubit>();
    }
    getIt.registerFactory<AuthCubit>(() => mockCubit);

    whenListen(
      mockCubit,
      Stream.fromIterable([AuthInitialState()]),
      initialState: AuthInitialState(),
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, child) => MaterialApp(
          home: const LoginPage(), 
        ),
      ),
    );

    expect(find.byType(LoginPage), findsOneWidget);
  });
}