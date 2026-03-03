import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../core/database/repositories/user_repository.dart';

class AuthProvider with ChangeNotifier {
  final UserRepository _userRepository = UserRepository();
  
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;
  bool get isStudent => _currentUser?.isStudent ?? false;
  bool get isFaculty => _currentUser?.isFaculty ?? false;
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  Future<bool> login(String email, String password, UserRole role) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Try database login first
      final user = await _userRepository.login(email, password);
      
      if (user != null && user.role == role) {
        _currentUser = user;
        _isLoading = false;
        notifyListeners();
        return true;
      }
      
      // Fallback to mock login for demo
      if (email.isNotEmpty && password.isNotEmpty) {
        final userId = DateTime.now().millisecondsSinceEpoch.toString();
        
        if (role == UserRole.student) {
          _currentUser = UserModel(
            id: userId,
            name: 'Demo Student',
            email: email,
            role: UserRole.student,
            rollNumber: 'DEMO001',
            classId: 'class_1',
          );
        } else if (role == UserRole.faculty) {
          _currentUser = UserModel(
            id: userId,
            name: 'Demo Faculty',
            email: email,
            role: UserRole.faculty,
            department: 'Computer Science',
          );
        } else {
          _currentUser = UserModel(
            id: userId,
            name: 'Demo Admin',
            email: email,
            role: UserRole.admin,
          );
        }
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Invalid credentials';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Login failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(String name, String email, String password, UserRole role, {String? rollNumber, String? department}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Check if email already exists
      final emailExists = await _userRepository.emailExists(email);
      if (emailExists) {
        _errorMessage = 'Email already registered';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final userId = DateTime.now().millisecondsSinceEpoch.toString();
      
      _currentUser = UserModel(
        id: userId,
        name: name,
        email: email,
        role: role,
        rollNumber: rollNumber,
        department: department,
        classId: role == UserRole.student ? 'class_1' : null,
      );

      // Save to database
      await _userRepository.createUser(_currentUser!, password);
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Registration failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> checkEmailExists(String email) async {
    try {
      return await _userRepository.emailExists(email);
    } catch (e) {
      _errorMessage = 'Error checking email: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> resetPassword(String email, String newPassword) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _userRepository.getUserByEmail(email);
      if (user == null) {
        _errorMessage = 'User not found';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final success = await _userRepository.updatePassword(user.id, newPassword);
      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _errorMessage = 'Password reset failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateProfile(UserModel updatedUser) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await _userRepository.updateUser(updatedUser);
      if (success) {
        _currentUser = updatedUser;
      } else {
        _errorMessage = 'Failed to update profile';
      }
      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _errorMessage = 'Profile update failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
