import 'package:flutter/material.dart';
import '../views/auth/login_page.dart';
import '../views/auth/register_page.dart';
import '../views/auth/reset_password_page.dart';
import '../views/home/home_page.dart';
import '../views/students/student_list_page.dart';
import '../views/students/add_student_page.dart';
import '../views/attendance/mark_attendance_page.dart';
import '../views/attendance/attendance_history_page.dart';
import '../views/reports/analytics_page.dart';
import '../views/debug/database_test_page.dart';

class AppRoutes {
  static const String login = '/';
  static const String register = '/register';
  static const String resetPassword = '/reset-password';
  static const String home = '/home';
  static const String studentList = '/students';
  static const String addStudent = '/students/add';
  static const String markAttendance = '/attendance/mark';
  static const String attendanceHistory = '/attendance/history';
  static const String analytics = '/analytics';
  static const String databaseTest = '/database-test';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (context) => const LoginPage(),
      register: (context) => const RegisterPage(),
      resetPassword: (context) => const ResetPasswordPage(),
      home: (context) => const HomePage(),
      studentList: (context) => const StudentListPage(),
      addStudent: (context) => const AddStudentPage(),
      markAttendance: (context) => const MarkAttendancePage(),
      attendanceHistory: (context) => const AttendanceHistoryPage(),
      analytics: (context) => const AnalyticsPage(),
      databaseTest: (context) => const DatabaseTestPage(),
    };
  }
}
