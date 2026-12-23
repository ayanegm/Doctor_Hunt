import 'package:doctor_hunt/core/router/app_routes.dart';
import 'package:doctor_hunt/features/admin/presentation/screens/admin_setting_page.dart';
import 'package:doctor_hunt/features/admin/presentation/screens/doctor_availability_page.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/admin_bottom_nav_bar.dart';
import 'package:doctor_hunt/features/choose_role/presentation/screens/choose_role_page.dart';
import 'package:doctor_hunt/features/common/auth/presentation/screens/login_screen.dart';
import 'package:doctor_hunt/features/admin/presentation/screens/create_doctor_screen.dart';
import 'package:doctor_hunt/features/admin/presentation/screens/doctor_details_page.dart';
import 'package:doctor_hunt/features/admin/presentation/screens/doctor_list_screen.dart';
import 'package:doctor_hunt/features/admin/presentation/screens/edit_admin_profile_screen.dart';
import 'package:doctor_hunt/features/admin/presentation/screens/edit_doctor_screen.dart';
import 'package:doctor_hunt/features/common/auth/presentation/screens/signup_screen.dart';
import 'package:doctor_hunt/features/patient/appointments/presentation/screens/appointments_page.dart';
import 'package:doctor_hunt/features/patient/doctor_details/presentation/screens/doctor_details_screen.dart';
import 'package:doctor_hunt/features/patient/doctor_details/presentation/screens/select_time_page.dart';
import 'package:doctor_hunt/features/patient/doctors/data/models/doctor_model.dart';
import 'package:doctor_hunt/features/patient/favorite_doctors/presentation/screens/favorite_doctor_page.dart';
import 'package:doctor_hunt/features/patient/find_doctors/presentation/screens/find_doctor_screen.dart';
import 'package:doctor_hunt/features/common/onboarding/onboarding_page_01.dart';
import 'package:doctor_hunt/features/common/onboarding/onboarding_page_02.dart';
import 'package:doctor_hunt/features/common/onboarding/onboarding_page_03.dart';
import 'package:doctor_hunt/features/patient/home/presentation/screens/home_page.dart';
import 'package:doctor_hunt/core/widgets/bottom_nav_bar.dart';
import 'package:doctor_hunt/features/patient/medical_analyzer/medical_analyzer_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.login,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: AdminBottomNavBar(
              navigationShell: navigationShell,
            ),
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.doctorListScreen,
                builder: (context, state) => DoctorListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.adminSettingPage,
                builder: (context, state) => AppointmentsPage(
                  isAdmin: true,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.adminSettingPage,
                builder: (context, state) => AdminSettingPage(),
              ),
            ],
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: BottomNavBar(navigationShell: navigationShell),
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.homePage,
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.favoriteDoctorPage,
                builder: (context, state) => const FavoriteDoctorPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                builder: (context, state) => const FavoriteDoctorPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                builder: (context, state) => const FavoriteDoctorPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.adminSettingPage,
        builder: (context, state) => AdminSettingPage(),
      ),
      GoRoute(
        path: AppRoutes.doctorAvailabilityPage,
        builder: (context, state) {
          final doctorId = state.extra is String ? state.extra as String : '';
          return DoctorAvailabilityPage(doctorId: doctorId);
        },
      ),
      GoRoute(
        path: AppRoutes.medicalAnalyzerPage,
        builder: (context, state) => MedicalAnalyzerPage(),
      ),
      GoRoute(
        path: AppRoutes.doctorDetailsPage,
        builder: (context, state) => DoctorDetailsPage(),
      ),
      GoRoute(
        path: AppRoutes.editAdminProfileScreen,
        builder: (context, state) => EditAdminProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.doctorDetailsScreen,
        builder: (context, state) => DoctorDetailsScreen(),
      ),
      GoRoute(
        path: AppRoutes.findDoctorPage,
        builder: (context, state) => FindDoctorPage(),
      ),
      GoRoute(
        path: AppRoutes.homePage,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.onboarding01,
        builder: (context, state) => const OnboardingPage01(),
      ),
      GoRoute(
        path: AppRoutes.onboarding02,
        builder: (context, state) => const OnboardingPage02(),
      ),
      GoRoute(
        path: AppRoutes.onboarding03,
        builder: (context, state) => const OnboardingPage03(),
      ),
      GoRoute(
        path: AppRoutes.appointmentsPage,
        builder: (context, state) => AppointmentsPage(
          isAdmin: true,
        ),
      ),
      GoRoute(path: AppRoutes.login, builder: (context, state) => LoginPage()),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.chooseRolePage,
        builder: (context, state) => ChooseRolePage(),
      ),
      GoRoute(
        path: AppRoutes.doctorListScreen,
        builder: (context, state) => DoctorListScreen(),
      ),
      GoRoute(
        path: AppRoutes.doctorSelectTimePage,
        builder: (context, state) => SelectTimePage(),
      ),
      GoRoute(
        path: AppRoutes.editDoctorScreen,
        builder: (context, state) {
          final doctorModel = state.extra as DoctorModel?;
          return EditDoctorScreen(doctorModel: doctorModel!);
        },
      ),
      GoRoute(
        path: AppRoutes.createDoctorScreen,
        builder: (context, state) => CreateDoctorScreen(),
      ),
    ],
  );
}
