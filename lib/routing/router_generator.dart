import 'package:go_router/go_router.dart';
import 'package:qualiverse/core/errors/not_found_page.dart';
import 'package:qualiverse/features/home/presentation/view/home_screen.dart';
import 'package:qualiverse/features/accreditation/presentation/view/accreditation_screen.dart';
import 'package:qualiverse/features/department/presentation/view/department_screen.dart';
import 'package:qualiverse/features/institutional_accreditation/presentation/view/institutional_accreditation_screen.dart';
import 'package:qualiverse/features/setting/presentation/view/setting_screen.dart';
import 'package:qualiverse/features/software_accreditation/presentation/view/software_accreditation_screen.dart';
import 'package:qualiverse/routing/app_routes.dart';

import '../features/login/presentation/view/login_screen.dart';

// Class responsible for generating and configuring the app's router.
class RouterGenerator {
  // Main router instance for the application.
  static GoRouter mainRoutingInOurApp = GoRouter(
errorBuilder: (context, state) => const NotFoundPage(),
initialLocation: AppRoutes.homeScreen,
debugLogDiagnostics: true,
// Enables router debugging logs.
routes: [
  GoRoute(
    name: AppRoutes.loginScreen,
    path: AppRoutes.loginScreen,
    builder: (context, state) => const LoginScreen(),
  ),
  GoRoute(
    name: AppRoutes.settingScreen,
    path: AppRoutes.settingScreen,
    builder: (context, state) => const SettingScreen(),
  ),
  GoRoute(
    name: AppRoutes.homeScreen,
    path: AppRoutes.homeScreen,
    builder: (context, state) => const HomeScreen(),
  ),
  GoRoute(
    name: AppRoutes.accreditationScreen,
    path: AppRoutes.accreditationScreen,
    builder: (context, state) => const AccreditationScreen(),
  ),
  GoRoute(
    name: AppRoutes.departmentScreen,
    path: AppRoutes.departmentScreen,
    builder: (context, state) => const DepartmentScreen(),
  ),
  GoRoute(
    name: AppRoutes.softwareAccreditationScreen,
    path: AppRoutes.softwareAccreditationScreen,
    builder: (context, state) => const SoftwareAccreditationScreen(),
  ),
  GoRoute(
    name: AppRoutes.institutionalAccreditationScreen,
    path: AppRoutes.institutionalAccreditationScreen,
    builder: (context, state) => const InstitutionalAccreditationScreen(),
  ),
],

);
}