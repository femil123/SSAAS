import '../../models/attendance_model.dart';

class AttendanceService {
  Future<void> markAttendance(List<AttendanceModel> records) async {
    await Future.delayed(const Duration(seconds: 2));
    // Simulate sending records to API database
  }

  Future<List<AttendanceModel>> getHistory(String classId, DateTime date) async {
    await Future.delayed(const Duration(seconds: 1));
    // Return dummy data
    return [
      AttendanceModel(
        id: 'a1',
        studentId: 's1',
        classId: classId,
        date: date,
        status: 'present',
        timestamp: DateTime.now(),
      ),
      AttendanceModel(
        id: 'a2',
        studentId: 's2',
        classId: classId,
        date: date,
        status: 'absent',
        timestamp: DateTime.now(),
      ),
    ];
  }
}
