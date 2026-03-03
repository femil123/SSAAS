import '../../../models/user_model.dart';
import '../db_helper.dart';
import '../tables.dart';

class UserRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // Create user
  Future<bool> createUser(UserModel user, String password) async {
    try {
      final now = DateTime.now().toIso8601String();
      await _dbHelper.insert(DatabaseTables.users, {
        'id': user.id,
        'name': user.name,
        'email': user.email,
        'password': password, // In production, hash this
        'role': user.role.name,
        'roll_number': user.rollNumber,
        'enrollment_number': user.enrollmentNumber,
        'department': user.department,
        'class_id': user.classId,
        'phone': user.phone,
        'profile_image': user.profileImage,
        'created_at': now,
        'updated_at': now,
      });
      return true;
    } catch (e) {
      print('Error creating user: $e');
      return false;
    }
  }

  // Login user
  Future<UserModel?> login(String email, String password) async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.users,
        where: 'email = ? AND password = ?',
        whereArgs: [email, password],
        limit: 1,
      );

      if (results.isEmpty) return null;

      return _userFromMap(results.first);
    } catch (e) {
      print('Error logging in: $e');
      return null;
    }
  }

  // Get user by ID
  Future<UserModel?> getUserById(String id) async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.users,
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );

      if (results.isEmpty) return null;

      return _userFromMap(results.first);
    } catch (e) {
      print('Error getting user: $e');
      return null;
    }
  }

  // Get user by email
  Future<UserModel?> getUserByEmail(String email) async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.users,
        where: 'email = ?',
        whereArgs: [email],
        limit: 1,
      );

      if (results.isEmpty) return null;

      return _userFromMap(results.first);
    } catch (e) {
      print('Error getting user by email: $e');
      return null;
    }
  }

  // Update user
  Future<bool> updateUser(UserModel user) async {
    try {
      final now = DateTime.now().toIso8601String();
      await _dbHelper.update(
        DatabaseTables.users,
        {
          'name': user.name,
          'email': user.email,
          'role': user.role.name,
          'roll_number': user.rollNumber,
          'enrollment_number': user.enrollmentNumber,
          'department': user.department,
          'class_id': user.classId,
          'phone': user.phone,
          'profile_image': user.profileImage,
          'updated_at': now,
        },
        where: 'id = ?',
        whereArgs: [user.id],
      );
      return true;
    } catch (e) {
      print('Error updating user: $e');
      return false;
    }
  }

  // Delete user
  Future<bool> deleteUser(String id) async {
    try {
      await _dbHelper.delete(
        DatabaseTables.users,
        where: 'id = ?',
        whereArgs: [id],
      );
      return true;
    } catch (e) {
      print('Error deleting user: $e');
      return false;
    }
  }

  // Get all users by role
  Future<List<UserModel>> getUsersByRole(UserRole role) async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.users,
        where: 'role = ?',
        whereArgs: [role.name],
        orderBy: 'name ASC',
      );

      return results.map((map) => _userFromMap(map)).toList();
    } catch (e) {
      print('Error getting users by role: $e');
      return [];
    }
  }

  // Check if email exists
  Future<bool> emailExists(String email) async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.users,
        where: 'email = ?',
        whereArgs: [email],
        limit: 1,
      );
      return results.isNotEmpty;
    } catch (e) {
      print('Error checking email: $e');
      return false;
    }
  }

  // Update password
  Future<bool> updatePassword(String userId, String newPassword) async {
    try {
      final now = DateTime.now().toIso8601String();
      await _dbHelper.update(
        DatabaseTables.users,
        {
          'password': newPassword, // In production, hash this
          'updated_at': now,
        },
        where: 'id = ?',
        whereArgs: [userId],
      );
      return true;
    } catch (e) {
      print('Error updating password: $e');
      return false;
    }
  }

  // Helper method to convert map to UserModel
  UserModel _userFromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      role: UserRole.values.firstWhere(
        (e) => e.name == map['role'],
        orElse: () => UserRole.student,
      ),
      profileImage: map['profile_image'] as String?,
      rollNumber: map['roll_number'] as String?,
      enrollmentNumber: map['enrollment_number'] as String?,
      department: map['department'] as String?,
      classId: map['class_id'] as String?,
      phone: map['phone'] as String?,
    );
  }
}
