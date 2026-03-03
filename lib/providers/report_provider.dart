import 'package:flutter/material.dart';

class ReportProvider with ChangeNotifier {
  Map<String, dynamic> _reportData = {};
  bool _isLoading = false;
  String? _errorMessage;

  Map<String, dynamic> get reportData => _reportData;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> generateReport(String classId, DateTime startDate, DateTime endDate) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));
      
      _reportData = {
        'totalStudents': 30,
        'averageAttendance': 85.5,
        'presentToday': 27,
        'absentToday': 3,
        'lateToday': 0,
        'weeklyTrend': [78, 82, 85, 88, 85, 90, 87],
      };
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to generate report: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearReport() {
    _reportData = {};
    notifyListeners();
  }
}
