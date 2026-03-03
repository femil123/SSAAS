import '../../models/student_model.dart';
import '../../models/class_model.dart';

class StudentService {
  // Simulate fetching classes
  Future<List<ClassModel>> getClasses() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      ClassModel(id: 'c1', name: 'Grade 10', subject: 'Mathematics', teacherId: 't1'),
      ClassModel(id: 'c2', name: 'Grade 10', subject: 'Science', teacherId: 't1'),
      ClassModel(id: 'c3', name: 'Grade 11', subject: 'Physics', teacherId: 't1'),
    ];
  }

  // Simulate fetching students by class
  Future<List<StudentModel>> getStudents(String classId) async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      StudentModel(
        id: 's1',
        name: 'Alice Smith',
        rollNumber: '101',
        email: 'alice@example.com',
        classId: classId,
        enrollmentDate: DateTime.now(),
      ),
      StudentModel(
        id: 's2',
        name: 'Bob Johnson',
        rollNumber: '102',
        email: 'bob@example.com',
        classId: classId,
        enrollmentDate: DateTime.now(),
      ),
      StudentModel(
        id: 's3',
        name: 'Charlie Brown',
        rollNumber: '103',
        email: 'charlie@example.com',
        classId: classId,
        enrollmentDate: DateTime.now(),
      ),
    ];
  }

  Future<void> addStudent(StudentModel student) async {
    await Future.delayed(const Duration(seconds: 1));
    // Implementation to add student to DB or API
  }
}
