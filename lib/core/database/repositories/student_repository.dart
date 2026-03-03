import '../../../models/student_model.dart';
import '../db_helper.dart';
import '../tables.dart';

class StudentRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // Create student
  Future<bool> createStudent(StudentModel student) async {
    try {
      final now = DateTime.now().toIso8601String();
      await _dbHelper.insert(DatabaseTables.students, {
        'id': student.id,
        'name': student.name,
        'roll_number': student.rollNumber,
        'email': student.email,
        'phone': student.phone,
        'class_id': student.classId,
        'profile_image': student.profileImage,
        'enrollment_date': student.enrollmentDate.toIso8601String(),
        'created_at': now,
        'updated_at': now,
      });

      // Update class student count
      await _updateClassStudentCount(student.classId);
      return true;
    } catch (e) {
      print('Error creating student: $e');
      return false;
    }
  }

  // Get all students
  Future<List<StudentModel>> getAllStudents() async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.students,
        orderBy: 'name ASC',
      );

      return results.map((map) => _studentFromMap(map)).toList();
    } catch (e) {
      print('Error getting all students: $e');
      return [];
    }
  }

  // Get student by ID
  Future<StudentModel?> getStudentById(String id) async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.students,
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );

      if (results.isEmpty) return null;

      return _studentFromMap(results.first);
    } catch (e) {
      print('Error getting student: $e');
      return null;
    }
  }

  // Get students by class
  Future<List<StudentModel>> getStudentsByClass(String classId) async {
    try {
      final results = await _dbHelper.query(
        DatabaseTables.students,
        where: 'class_id = ?',
        whereArgs: [classId],
        orderBy: 'roll_number ASC',
      );

      return results.map((map) => _studentFromMap(map)).toList();
    } catch (e) {
      print('Error getting students by class: $e');
      return [];
    }
  }

  // Update student
  Future<bool> updateStudent(StudentModel student) async {
    try {
      final now = DateTime.now().toIso8601String();
      await _dbHelper.update(
        DatabaseTables.students,
        {
          'name': student.name,
          'roll_number': student.rollNumber,
          'email': student.email,
          'phone': student.phone,
          'class_id': student.classId,
          'profile_image': student.profileImage,
          'enrollment_date': student.enrollmentDate.toIso8601String(),
          'updated_at': now,
        },
        where: 'id = ?',
        whereArgs: [student.id],
      );
      return true;
    } catch (e) {
      print('Error updating student: $e');
      return false;
    }
  }

  // Delete student
  Future<bool> deleteStudent(String id) async {
    try {
      // Get student to find class_id
      final student = await getStudentById(id);
      if (student == null) return false;

      await _dbHelper.delete(
        DatabaseTables.students,
        where: 'id = ?',
        whereArgs: [id],
      );

      // Update class student count
      await _updateClassStudentCount(student.classId);
      return true;
    } catch (e) {
      print('Error deleting student: $e');
      return false;
    }
  }

  // Search students
  Future<List<StudentModel>> searchStudents(String query) async {
    try {
      final results = await _dbHelper.rawQuery(
        '''
        SELECT * FROM ${DatabaseTables.students}
        WHERE name LIKE ? OR roll_number LIKE ? OR email LIKE ?
        ORDER BY name ASC
        ''',
        ['%$query%', '%$query%', '%$query%'],
      );

      return results.map((map) => _studentFromMap(map)).toList();
    } catch (e) {
      print('Error searching students: $e');
      return [];
    }
  }

  // Check if roll number exists
  Future<bool> rollNumberExists(String rollNumber, {String? excludeId}) async {
    try {
      String where = 'roll_number = ?';
      List<dynamic> whereArgs = [rollNumber];

      if (excludeId != null) {
        where += ' AND id != ?';
        whereArgs.add(excludeId);
      }

      final results = await _dbHelper.query(
        DatabaseTables.students,
        where: where,
        whereArgs: whereArgs,
        limit: 1,
      );
      return results.isNotEmpty;
    } catch (e) {
      print('Error checking roll number: $e');
      return false;
    }
  }

  // Get student count by class
  Future<int> getStudentCountByClass(String classId) async {
    try {
      final results = await _dbHelper.rawQuery(
        'SELECT COUNT(*) as count FROM ${DatabaseTables.students} WHERE class_id = ?',
        [classId],
      );
      return results.first['count'] as int;
    } catch (e) {
      print('Error getting student count: $e');
      return 0;
    }
  }

  // Update class student count
  Future<void> _updateClassStudentCount(String classId) async {
    try {
      final count = await getStudentCountByClass(classId);
      await _dbHelper.update(
        DatabaseTables.classes,
        {'total_students': count},
        where: 'id = ?',
        whereArgs: [classId],
      );
    } catch (e) {
      print('Error updating class student count: $e');
    }
  }

  // Helper method to convert map to StudentModel
  StudentModel _studentFromMap(Map<String, dynamic> map) {
    return StudentModel(
      id: map['id'] as String,
      name: map['name'] as String,
      rollNumber: map['roll_number'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String?,
      classId: map['class_id'] as String,
      profileImage: map['profile_image'] as String?,
      enrollmentDate: DateTime.parse(map['enrollment_date'] as String),
    );
  }
}
