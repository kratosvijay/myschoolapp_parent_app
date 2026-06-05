import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:school_core/school_core.dart';
import '../modules/auth/login_binding.dart';
import '../modules/auth/login_view.dart';
import '../modules/auth/otp_binding.dart';
import '../modules/auth/otp_view.dart';
import '../modules/student_selection/student_selection_binding.dart';
import '../modules/student_selection/student_selection_view.dart';
import '../modules/dashboard/dashboard_binding.dart';
import '../modules/dashboard/dashboard_view.dart';
import '../modules/bus_tracking/bus_tracking_binding.dart';
import '../modules/bus_tracking/bus_tracking_view.dart';

part 'app_routes.dart';

class RoleGuard extends GetMiddleware {
  final List<UserRole> allowedRoles;

  RoleGuard({required this.allowedRoles});

  @override
  RouteSettings? redirect(String? route) {
    final authService = Get.find<FirebaseAuthService>();

    if (!authService.isAuthenticated) {
      return const RouteSettings(name: Routes.LOGIN);
    }

    final role = authService.userRole;
    if (role == null) {
      // Allow routing if the user is authenticated but profile document is still loading.
      if (authService.currentUser.value == null) {
        return null;
      }
      return const RouteSettings(name: Routes.UNAUTHORIZED);
    }

    if (!allowedRoles.contains(role)) {
      return const RouteSettings(name: Routes.UNAUTHORIZED);
    }

    return null;
  }
}

class AppPages {
  AppPages._();

  static const INITIAL = Routes.STUDENT_SELECTION;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.OTP,
      page: () => const OtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: _Paths.STUDENT_SELECTION,
      page: () => const StudentSelectionView(),
      binding: StudentSelectionBinding(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.UNAUTHORIZED,
      page: () => const UnauthorizedScreen(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.BUS_TRACKING,
      page: () => const BusTrackingView(),
      binding: BusTrackingBinding(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileScreen(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.ATTENDANCE,
      page: () => const AttendanceScreen(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.HOMEWORK,
      page: () => const HomeworkScreen(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.EXAMS,
      page: () => const ExamsScreen(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.FEES,
      page: () => const FeesScreen(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.LEAVES,
      page: () => const LeavesScreen(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
    GetPage(
      name: _Paths.INBOX,
      page: () => const InboxScreen(),
      middlewares: [
        RoleGuard(allowedRoles: [UserRole.parent]),
      ],
    ),
  ];
}

// Temporary declarations to ensure routes compilation before views are written
class UnauthorizedScreen extends StatelessWidget { const UnauthorizedScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text("Unauthorized"))); }
class ProfileScreen extends StatelessWidget { const ProfileScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text("Profile"))); }
class AttendanceScreen extends StatelessWidget { const AttendanceScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text("Attendance"))); }
class HomeworkScreen extends StatelessWidget { const HomeworkScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text("Homework"))); }
class ExamsScreen extends StatelessWidget { const ExamsScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text("Exams"))); }
class FeesScreen extends StatelessWidget { const FeesScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text("Fees"))); }
class LeavesScreen extends StatelessWidget { const LeavesScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text("Leave Requests"))); }
class InboxScreen extends StatelessWidget { const InboxScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text("Inbox"))); }
