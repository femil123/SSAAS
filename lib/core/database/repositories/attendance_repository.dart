import '../../../models/attendance_model.dart';
import '../db_helper.dart';
import '../tables.dart';

class AttendanceRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // Mark attendance (insert or update)
  Future<bool> markAttendance(AttendanceModel attendance) async {
    try {
      final now = DateTime.now().toIso8601String();
      final dateStr = attendance.date.toIso8601String().split('T')[0];

      // Check if attendance already exists for this student and date
      final existing = await _dbHelper.query(
        DatabaseTables.attendance,
        where: 'student_id = ? AND date = ?',
        whereArgs: [attendance.studentId, dateStr],
        limit: 1,
      );

      if (existing.isNotEmpty) {
        // Update existing attendance
        await _dbHelper.update(
          DatabaseTables.attendance,
          {
            'status': attendance.status,
            'remarks': attendance.remarks,
            'timestamp': attendance.timestamp.toIso8601String(),
          },
          where: 'student_id = ? AND date = ?',
          whereArgs: [attendance.studentId, dateStr],
        );
      } else {
        // Insert new attendance
        await _dbHelper.insert(DatabaseTables.attendance, {
          'id': attendance.id,
          'student_id': attendance.studentId,
          'class_id': attendance.classId,
          'date': dateStr,
          'status': attendance.status,
          'remarks': attendance.remarks,
          'timestamp': attendance.timestamp.toIso8601String(),
          'created_at': now,
        });
      }
      return true;
    } catch (e) {
      print('Error marking attendance: $e');
      return false;
    }
  }

  // Mark attendance for multiple students
  Future<bool> markBulkAttendance(List<AttendanceModel> attendanceList) async {
    try {
      await _dbHelper.transaction((txn) async {
        for (var attendance in attendanceList) {
          final now = DateTime.now().toIso8601String();
          final dateStr = attendance.date.toIso8601String().split('T')[0];

          // Check if exists
          final existing = await txn.query(
            DatabaseTables.attendance,
            where: 'student_id = ? AND date = ?',
            whereArgs: [attendance.studentId, dateStr],
            limit: 1,
          );

          if (existing.isNotEmpty) {
            await txn.update(
              DatabaseTables.attendance,
              {
                'status': attendance.status,
                'remarks': attendance.remarks,
                'timestamp': attendance.timestamp.toIso8601String(),
              },
              where: 'student_id = ? AND date = ?',
              whereArgs: [attendance.studentId, dateStr],
            );
          } else {
            await txn.insert(DatabaseTables.attendance, {
              'id': attendance.id,
              'student_id': attendance.studentId,
              'class_id': attendance.classId,
              'date': dateStr,
              'status': attendance.status,
              'remarks': attendance.remarks,
              'timestamp': attendance.timestamp.toIso8601String(),
              'created_at': now,
            });
          }
        }
      });
      return true;
    } catch (e) {
      print('Error marking bulk attendance: $e');
      return false;
    }
  }

  // Get attendance by student
  Future<List<AttendanceModel>> getAttendanceByStudent(String studentId) async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.attendance,
        where: 'student_id = ?',
        whereArgs: [studentId],
        orderBy: 'date DESC',
      );

      return results.map((map) => _attendanceFromMap(map)).toList();
    } catch (e) {
      print('Error getting attendance by student: $e');
      return [];
    }
  }

  // Get attendance by date
  Future<List<AttendanceModel>> getAttendanceByDate(DateTime date) async {
    try {
      final dateStr = date.toIso8601String().split('T')[0];
      final results = await _dbHelper.query(
        DatabaseTables.attendance,
        where: 'date = ?',
        whereArgs: [dateStr],
        orderBy: 'student_id ASC',
      );

      return results.map((map) => _attendanceFromMap(map)).toList();
    } catch (e) {
      print('Error getting attendance by date: $e');
      return [];
    }
  }

  // Get attendance by class and date
  Future<List<AttendanceModel>> getAttendanceByClassAndDate(
    String classId,
    DateTime date,
  ) async {
    try {
      final dateStr = date.toIso8601String().split('T')[0];
      final results = await _dbHelper.query(
        DatabaseTables.attendance,
        where: 'class_id = ? AND date = ?',
        whereArgs: [classId, dateStr],
        orderBy: 'student_id ASC',
      );

      return results.map((map) => _attendanceFromMap(map)).toList();
    } catch (e) {
      print('Error getting attendance by class and date: $e');
      return [];
    }
  }

  // Get attendance by date range
  Future<List<AttendanceModel>> getAttendanceByDateRange(
    String studentId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final startStr = startDate.toIso8601String().split('T')[0];
      final endStr = endDate.toIso8601String().split('T')[0];

      final results = await _dbHelper.query(
        DatabaseTables.attendance,
        where: 'student_id = ? AND date BETWEEN ? AND ?',
        whereArgs: [studentId, startStr, endStr],
        orderBy: 'date DESC',
      );

      return results.map((map) => _attendanceFromMap(map)).toList();
    } catch (e) {
      print('Error getting attendance by date range: $e');
      return [];
    }
  }

  // Get attendance statistics for a student
  Future<Map<String, dynamic>> getStudentAttendanceStats(String studentId) async {
    try {
      final results = await _dbHelper.rawQuery(
        '''
        SELECT 
          COUNT(*) as total,
          SUM(CASE WHEN status = 'present' THEN 1 ELSE 0 END) as present,
          SUM(CASE WHEN status = 'absent' THEN 1 ELSE 0 END) as absent,
          SUM(CASE WHEN status = 'late' THEN 1 ELSE 0 END) as late
        FROM ${DatabaseTables.attendance}
        WHERE student_id = ?
        ''',
        [studentId],
      );

      if (results.isEmpty) {
        return {
          'total': 0,
          'present': 0,
          'absent': 0,
          'late': 0,
          'percentage': 0.0,
        };
      }

      final data = results.first;
      final total = data['total'] as int;
      final present = data['present'] as int;
      final percentage = total > 0 ? (present / total) * 100 : 0.0;

      return {
        'total': total,
        'present': present,
        'absent': data['absent'] as int,
        'late': data['late'] as int,
        'percentage': percentage,
      };
    } catch (e) {
      print('Error getting student attendance stats: $e');
      return {
        'total': 0,
        'present': 0,
        'absent': 0,
        'late': 0,
        'percentage': 0.0,
      };
    }
  }

  // Get class attendance statistics for a date
  Future<Map<String, dynamic>> getClassAttendanceStats(
    String classId,
    DateTime date,
  ) async {
    try {
      final dateStr = date.toIso8601String().split('T')[0];
      final results = await _dbHelper.rawQuery(
        '''
        SELECT 
          COUNT(*) as total,
          SUM(CASE WHEN status = 'present' THEN 1 ELSE 0 END) as present,
          SUM(CASE WHEN status = 'absent' THEN 1 ELSE 0 END) as absent,
          SUM(CASE WHEN status = 'late' THEN 1 ELSE 0 END) as late
        FROM ${DatabaseTables.attendance}
        WHERE class_id = ? AND date = ?
        ''',
        [classId, dateStr],
      );

      if (results.isEmpty) {
        return {
          'total': 0,
          'present': 0,
          'absent': 0,
          'late': 0,
          'percentage': 0.0,
        };
      }

      final data = results.first;
      final total = data['total'] as int;
      final present = data['present'] as int;
      final percentage = total > 0 ? (present / total) * 100 : 0.0;

      return {
        'total': total,
        'present': present,
        'absent': data['absent'] as int,
        'late': data['late'] as int,
        'percentage': percentage,
      };
    } catch (e) {
      print('Error getting class attendance stats: $e');
      return {
        'total': 0,
        'present': 0,
        'absent': 0,
        'late': 0,
        'percentage': 0.0,
      };
    }
  }

  // Delete attendance record
  Future<bool> deleteAttendance(String id) async {
    try {
      await _dbHelper.delete(
        DatabaseTables.attendance,
        where: 'id = ?',
        whereArgs: [id],
      );
      return true;
    } catch (e) {
      print('Error deleting attendance: $e');
      return false;
    }
  }

  // Helper method to convert map to AttendanceModel
  AttendanceModel _attendanceFromMap(Map<String, dynamic> map) {
    return AttendanceModel(
      id: map['id'] as String,
      studentId: map['student_id'] as String,
      classId: map['class_id'] as String,
      date: DateTime.parse(map['date'] as String),
      status: map['status'] as String,
      remarks: map['remarks'] as String?,
      timestamp: DateTime.parse(map['timestamp'] as String),
    );
  }
}
