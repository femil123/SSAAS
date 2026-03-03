# SQLite Database Integration Guide

## Overview

The Smart Attendance Assistant System now uses SQLite for local data persistence, providing offline functionality and faster data access.

## Database Structure

### Tables

#### 1. Users Table
Stores user authentication and profile information.

```sql
CREATE TABLE users (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  role TEXT NOT NULL,              -- 'student', 'faculty', 'admin'
  roll_number TEXT,                -- For students only
  department TEXT,                 -- For faculty only
  class_id TEXT,                   -- For students only
  profile_image TEXT,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL
)
```

#### 2. Students Table
Stores student information.

```sql
CREATE TABLE students (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  roll_number TEXT UNIQUE NOT NULL,
  email TEXT UNIQUE NOT NULL,
  phone TEXT,
  class_id TEXT NOT NULL,
  profile_image TEXT,
  enrollment_date TEXT NOT NULL,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  FOREIGN KEY (class_id) REFERENCES classes (id)
)
```

#### 3. Classes Table
Stores class/course information.

```sql
CREATE TABLE classes (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  subject TEXT NOT NULL,
  teacher_id TEXT NOT NULL,
  total_students INTEGER DEFAULT 0,
  description TEXT,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  FOREIGN KEY (teacher_id) REFERENCES users (id)
)
```

#### 4. Attendance Table
Stores attendance records.

```sql
CREATE TABLE attendance (
  id TEXT PRIMARY KEY,
  student_id TEXT NOT NULL,
  class_id TEXT NOT NULL,
  date TEXT NOT NULL,
  status TEXT NOT NULL,            -- 'present', 'absent', 'late'
  remarks TEXT,
  timestamp TEXT NOT NULL,
  created_at TEXT NOT NULL,
  FOREIGN KEY (student_id) REFERENCES students (id),
  FOREIGN KEY (class_id) REFERENCES classes (id),
  UNIQUE(student_id, date)         -- One attendance per student per day
)
```

### Indexes

For optimized query performance:

```sql
CREATE INDEX idx_users_email ON users (email);
CREATE INDEX idx_students_roll_number ON students (roll_number);
CREATE INDEX idx_attendance_date ON attendance (date);
CREATE INDEX idx_attendance_student_id ON attendance (student_id);
```

## Architecture

### Database Helper
**File**: `lib/core/database/db_helper.dart`

Singleton class managing database connection and operations:
- Database initialization
- CRUD operations
- Transaction support
- Foreign key constraints

### Repositories

#### UserRepository
**File**: `lib/core/database/repositories/user_repository.dart`

Operations:
- `createUser()` - Register new user
- `login()` - Authenticate user
- `getUserById()` - Get user by ID
- `getUserByEmail()` - Get user by email
- `updateUser()` - Update user profile
- `deleteUser()` - Delete user account
- `getUsersByRole()` - Get all users of specific role
- `emailExists()` - Check if email is registered

#### StudentRepository
**File**: `lib/core/database/repositories/student_repository.dart`

Operations:
- `createStudent()` - Add new student
- `getAllStudents()` - Get all students
- `getStudentById()` - Get student by ID
- `getStudentsByClass()` - Get students in a class
- `updateStudent()` - Update student info
- `deleteStudent()` - Remove student
- `searchStudents()` - Search by name/roll/email
- `rollNumberExists()` - Check roll number uniqueness
- `getStudentCountByClass()` - Count students in class

#### AttendanceRepository
**File**: `lib/core/database/repositories/attendance_repository.dart`

Operations:
- `markAttendance()` - Mark single attendance
- `markBulkAttendance()` - Mark multiple attendances
- `getAttendanceByStudent()` - Get student's attendance history
- `getAttendanceByDate()` - Get all attendance for a date
- `getAttendanceByClassAndDate()` - Get class attendance for date
- `getAttendanceByDateRange()` - Get attendance in date range
- `getStudentAttendanceStats()` - Calculate student statistics
- `getClassAttendanceStats()` - Calculate class statistics
- `deleteAttendance()` - Remove attendance record

## Default Data

The database is pre-populated with sample data:

### Default Users
```dart
// Admin
Email: admin@school.com
Password: admin123

// Faculty
Email: faculty@school.com
Password: faculty123
```

### Sample Students
- Alice Johnson (CS001)
- Bob Smith (CS002)
- Charlie Brown (CS003)

### Default Class
- Computer Science - Year 1
- Subject: Programming Fundamentals

## Usage Examples

### 1. User Authentication

```dart
// Login
final userRepo = UserRepository();
final user = await userRepo.login('faculty@school.com', 'faculty123');

if (user != null) {
  print('Login successful: ${user.name}');
}
```

### 2. Student Management

```dart
// Add student
final studentRepo = StudentRepository();
final student = StudentModel(
  id: DateTime.now().millisecondsSinceEpoch.toString(),
  name: 'John Doe',
  rollNumber: 'CS004',
  email: 'john@student.com',
  classId: 'class_1',
  enrollmentDate: DateTime.now(),
);

await studentRepo.createStudent(student);

// Get all students
final students = await studentRepo.getAllStudents();

// Search students
final results = await studentRepo.searchStudents('John');
```

### 3. Attendance Tracking

```dart
// Mark attendance
final attendanceRepo = AttendanceRepository();
final attendance = AttendanceModel(
  id: DateTime.now().millisecondsSinceEpoch.toString(),
  studentId: 'student_1',
  classId: 'class_1',
  date: DateTime.now(),
  status: 'present',
  timestamp: DateTime.now(),
);

await attendanceRepo.markAttendance(attendance);

// Get student statistics
final stats = await attendanceRepo.getStudentAttendanceStats('student_1');
print('Attendance: ${stats['percentage']}%');
```

### 4. Bulk Operations

```dart
// Mark attendance for multiple students
final attendanceList = students.map((student) => AttendanceModel(
  id: '${DateTime.now().millisecondsSinceEpoch}_${student.id}',
  studentId: student.id,
  classId: 'class_1',
  date: DateTime.now(),
  status: 'present',
  timestamp: DateTime.now(),
)).toList();

await attendanceRepo.markBulkAttendance(attendanceList);
```

## Provider Integration

### AuthProvider
Now uses `UserRepository` for authentication:
- Database login with fallback to demo mode
- Email uniqueness validation
- Persistent user data

### StudentProvider
Now uses `StudentRepository`:
- Real-time database sync
- Roll number validation
- Automatic list refresh

### AttendanceProvider
Now uses `AttendanceRepository`:
- Persistent attendance records
- Statistical calculations
- Date-based queries

## Database Location

### Android
```
/data/data/com.example.student_attendance_assistant_sytem/databases/attendance.db
```

### iOS
```
Library/Application Support/attendance.db
```

### Windows
```
%APPDATA%/com.example.student_attendance_assistant_sytem/attendance.db
```

## Database Management

### View Database
Use SQLite browser tools:
- **DB Browser for SQLite** (Desktop)
- **Android Studio Database Inspector** (Android)
- **Xcode SQLite Viewer** (iOS)

### Reset Database

```dart
// Delete and recreate database
final dbHelper = DatabaseHelper.instance;
await dbHelper.deleteDatabase();
// Database will be recreated on next access
```

### Backup Database

```dart
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

Future<void> backupDatabase() async {
  final dbPath = await getDatabasesPath();
  final sourcePath = join(dbPath, 'attendance.db');
  final backupPath = join(dbPath, 'attendance_backup.db');
  
  // Copy database file
  final sourceFile = File(sourcePath);
  await sourceFile.copy(backupPath);
}
```

## Performance Optimization

### 1. Indexes
Already created on frequently queried columns:
- User email
- Student roll number
- Attendance date
- Attendance student ID

### 2. Transactions
Use for bulk operations:

```dart
await dbHelper.transaction((txn) async {
  for (var student in students) {
    await txn.insert('students', student.toMap());
  }
});
```

### 3. Query Optimization
- Use `WHERE` clauses to filter data
- Use `LIMIT` for pagination
- Use `ORDER BY` for sorting
- Avoid `SELECT *` when possible

## Migration Strategy

### Version 1 (Current)
Initial database schema with all tables.

### Future Versions
Add migration logic in `DatabaseHelper`:

```dart
Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
  if (oldVersion < 2) {
    // Add new column
    await db.execute('ALTER TABLE users ADD COLUMN phone TEXT');
  }
  if (oldVersion < 3) {
    // Add new table
    await db.execute('''
      CREATE TABLE notifications (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        message TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }
}
```

## Security Considerations

### Current Implementation
⚠️ **For Development Only**
- Passwords stored in plain text
- No encryption
- No secure token storage

### Production Recommendations

1. **Password Hashing**
```dart
import 'package:crypto/crypto.dart';
import 'dart:convert';

String hashPassword(String password) {
  final bytes = utf8.encode(password);
  final hash = sha256.convert(bytes);
  return hash.toString();
}
```

2. **Database Encryption**
```dart
// Use sqlcipher_flutter_libs package
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';

await openDatabase(
  path,
  password: 'your-encryption-key',
);
```

3. **Secure Storage**
```dart
// Use flutter_secure_storage for sensitive data
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final storage = FlutterSecureStorage();
await storage.write(key: 'user_token', value: token);
```

## Troubleshooting

### Issue: Database not created
**Solution**: Check app permissions and storage access

### Issue: Foreign key constraint failed
**Solution**: Ensure referenced records exist before insertion

### Issue: Unique constraint violation
**Solution**: Check for duplicate emails or roll numbers

### Issue: Database locked
**Solution**: Close all connections before operations

### Issue: Data not persisting
**Solution**: Verify database path and write permissions

## Testing

### Unit Tests
```dart
test('Create and retrieve student', () async {
  final repo = StudentRepository();
  final student = StudentModel(/* ... */);
  
  await repo.createStudent(student);
  final retrieved = await repo.getStudentById(student.id);
  
  expect(retrieved?.name, equals(student.name));
});
```

### Integration Tests
```dart
testWidgets('Login with database', (tester) async {
  await tester.pumpWidget(MyApp());
  
  await tester.enterText(find.byType(TextField).first, 'faculty@school.com');
  await tester.enterText(find.byType(TextField).last, 'faculty123');
  await tester.tap(find.text('Login'));
  await tester.pumpAndSettle();
  
  expect(find.text('Faculty Dashboard'), findsOneWidget);
});
```

## Best Practices

1. ✅ Always use repositories for database access
2. ✅ Handle errors gracefully
3. ✅ Use transactions for related operations
4. ✅ Close database connections when done
5. ✅ Validate data before insertion
6. ✅ Use indexes for frequently queried columns
7. ✅ Keep database operations off the main thread
8. ✅ Implement proper error logging
9. ✅ Test database operations thoroughly
10. ✅ Plan for database migrations

## Next Steps

1. Implement password hashing
2. Add database encryption
3. Create backup/restore functionality
4. Add data export (CSV, PDF)
5. Implement sync with backend API
6. Add offline queue for pending operations
7. Create database migration system
8. Add comprehensive error handling
9. Implement data validation layer
10. Add database performance monitoring
