import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../core/database/repositories/student_repository.dart';

class StudentProvider with ChangeNotifier {
  final StudentRepository _studentRepository = StudentRepository();
  
  List<StudentModel> _students = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<StudentModel> get students => _students;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  StudentProvider() {
    fetchStudents();
  }

  Future<void> fetchStudents() async {
    _isLoading = true;
    notifyListeners();

    try {
      _students = await _studentRepository.getAllStudents();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to fetch students: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addStudent(StudentModel student) async {
    try {
      // Check if roll number already exists
      final exists = await _studentRepository.rollNumberExists(student.rollNumber);
      if (exists) {
        _errorMessage = 'Roll number already exists';
        notifyListeners();
        return false;
      }

      final success = await _studentRepository.createStudent(student);
      if (success) {
        await fetchStudents(); // Refresh list
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Failed to add student: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateStudent(StudentModel student) async {
    try {
      // Check if roll number exists for other students
      final exists = await _studentRepository.rollNumberExists(
        student.rollNumber,
        excludeId: student.id,
      );
      if (exists) {
        _errorMessage = 'Roll number already exists';
        notifyListeners();
        return false;
      }

      final success = await _studentRepository.updateStudent(student);
      if (success) {
        await fetchStudents(); // Refresh list
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Failed to update student: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteStudent(String studentId) async {
    try {
      final success = await _studentRepository.deleteStudent(studentId);
      if (success) {
        await fetchStudents(); // Refresh list
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Failed to delete student: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  StudentModel? getStudentById(String id) {
    try {
      return _students.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<StudentModel>> searchStudents(String query) async {
    try {
      return await _studentRepository.searchStudents(query);
    } catch (e) {
      _errorMessage = 'Failed to search students: ${e.toString()}';
      notifyListeners();
      return [];
    }
  }
}
