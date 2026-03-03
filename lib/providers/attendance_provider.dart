import 'package:flutter/material.dart';
import '../models/attendance_model.dart';
import '../core/database/repositories/attendance_repository.dart';

class AttendanceProvider with ChangeNotifier {
  final AttendanceRepository _attendanceRepository = AttendanceRepository();
  
  List<AttendanceModel> _attendanceRecords = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<AttendanceModel> get attendanceRecords => _attendanceRecords;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchAttendance(String classId, DateTime date) async {
    _isLoading = true;
    notifyListeners();

    try {
      _attendanceRecords = await _attendanceRepository.getAttendanceByClassAndDate(classId, date);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to fetch attendance: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> markAttendance(List<AttendanceModel> records) async {
    try {
      final success = await _attendanceRepository.markBulkAttendance(records);
      
      if (success) {
        // Update local records
        for (var record in records) {
          final index = _attendanceRecords.indexWhere(
            (a) => a.studentId == record.studentId && 
                   a.date.day == record.date.day &&
                   a.date.month == record.date.month &&
                   a.date.year == record.date.year,
          );
          
          if (index != -1) {
            _attendanceRecords[index] = record;
          } else {
            _attendanceRecords.add(record);
          }
        }
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Failed to mark attendance: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<List<AttendanceModel>> getAttendanceByStudent(String studentId) async {
    try {
      return await _attendanceRepository.getAttendanceByStudent(studentId);
    } catch (e) {
      _errorMessage = 'Failed to get attendance: ${e.toString()}';
      notifyListeners();
      return [];
    }
  }

  Future<List<AttendanceModel>> getAttendanceByDate(DateTime date) async {
    try {
      return await _attendanceRepository.getAttendanceByDate(date);
    } catch (e) {
      _errorMessage = 'Failed to get attendance: ${e.toString()}';
      notifyListeners();
      return [];
    }
  }

  Future<double> getAttendancePercentage(String studentId) async {
    try {
      final stats = await _attendanceRepository.getStudentAttendanceStats(studentId);
      return stats['percentage'] as double;
    } catch (e) {
      _errorMessage = 'Failed to calculate percentage: ${e.toString()}';
      notifyListeners();
      return 0.0;
    }
  }

  Future<Map<String, dynamic>> getStudentStats(String studentId) async {
    try {
      return await _attendanceRepository.getStudentAttendanceStats(studentId);
    } catch (e) {
      _errorMessage = 'Failed to get stats: ${e.toString()}';
      notifyListeners();
      return {
        'total': 0,
        'present': 0,
        'absent': 0,
        'late': 0,
        'percentage': 0.0,
      };
    }
  }

  Future<Map<String, dynamic>> getClassStats(String classId, DateTime date) async {
    try {
      return await _attendanceRepository.getClassAttendanceStats(classId, date);
    } catch (e) {
      _errorMessage = 'Failed to get class stats: ${e.toString()}';
      notifyListeners();
      return {
        'total': 0,
        'present': 0,
        'absent': 0,
        'late': 0,
        'percentage': 0.0,
      };
    }
  }
}
