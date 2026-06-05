part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const LOGIN = _Paths.LOGIN;
  static const OTP = _Paths.OTP;
  static const STUDENT_SELECTION = _Paths.STUDENT_SELECTION;
  static const UNAUTHORIZED = _Paths.UNAUTHORIZED;
  static const DASHBOARD = _Paths.DASHBOARD;
  static const PROFILE = _Paths.PROFILE;
  static const ATTENDANCE = _Paths.ATTENDANCE;
  static const HOMEWORK = _Paths.HOMEWORK;
  static const EXAMS = _Paths.EXAMS;
  static const FEES = _Paths.FEES;
  static const LEAVES = _Paths.LEAVES;
  static const INBOX = _Paths.INBOX;
  static const BUS_TRACKING = _Paths.BUS_TRACKING;
}

abstract class _Paths {
  _Paths._();
  static const LOGIN = '/login';
  static const OTP = '/otp';
  static const STUDENT_SELECTION = '/student-selection';
  static const UNAUTHORIZED = '/unauthorized';
  static const DASHBOARD = '/dashboard';
  static const PROFILE = '/profile';
  static const ATTENDANCE = '/attendance';
  static const HOMEWORK = '/homework';
  static const EXAMS = '/exams';
  static const FEES = '/fees';
  static const LEAVES = '/leaves';
  static const INBOX = '/inbox';
  static const BUS_TRACKING = '/bus-tracking';
}
