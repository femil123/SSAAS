class ApiUrls {
  static const String baseUrl = 'https://api.example.com/attendance/v1';
  
  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
  
  static const String getStudents = '$baseUrl/students';
  static const String getClasses = '$baseUrl/classes';
  static const String markAttendance = '$baseUrl/attendance';
  static const String getAttendanceHistory = '$baseUrl/attendance/history';
}
  