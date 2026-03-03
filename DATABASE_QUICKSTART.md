# SQLite Database - Quick Start

## ✅ Setup Complete!

The SQLite database is now fully integrated into your Flutter app. Here's everything you need to know to get started.

## 🚀 What's New

### Database Features
- ✅ Local data persistence with SQLite
- ✅ Offline functionality
- ✅ Pre-populated with sample data
- ✅ Automatic database creation on first run
- ✅ Foreign key constraints
- ✅ Optimized indexes for fast queries

### Default Test Accounts

**Faculty Account:**
```
Email: faculty@school.com
Password: faculty123
```

**Admin Account:**
```
Email: admin@school.com
Password: admin123
```

**Sample Students:**
- Alice Johnson (CS001) - alice@student.com
- Bob Smith (CS002) - bob@student.com
- Charlie Brown (CS003) - charlie@student.com

## 📦 Dependencies Added

```yaml
sqflite: ^2.3.3+1          # SQLite database
path: ^1.9.0               # Path manipulation
path_provider: ^2.1.4      # Get app directories
```

## 🏗️ Architecture

```
lib/core/database/
├── db_helper.dart                    # Database connection manager
├── tables.dart                       # Table schemas
└── repositories/
    ├── user_repository.dart          # User CRUD operations
    ├── student_repository.dart       # Student CRUD operations
    └── attendance_repository.dart    # Attendance CRUD operations
```

## 🎯 Quick Usage

### 1. Login with Database

The app now checks the database first, then falls back to demo mode:

```dart
// Login with database account
Email: faculty@school.com
Password: faculty123

// Or use any email/password for demo mode
Email: demo@test.com
Password: 123456
```

### 2. Student Management

All student operations are now persisted:

```dart
// Add student - saved to database
// Edit student - updated in database
// Delete student - removed from database
// Search student - queries database
```

### 3. Attendance Tracking

Attendance records are stored permanently:

```dart
// Mark attendance - saved to database
// View history - retrieved from database
// Calculate stats - computed from database
```

## 🔄 How It Works

### On App Start
1. Database is created automatically (if doesn't exist)
2. Tables are created with proper schema
3. Sample data is inserted
4. Indexes are created for performance

### On Login
1. Checks database for matching credentials
2. If found, logs in with database user
3. If not found, creates demo user (not saved)

### On Data Operations
1. All CRUD operations go through repositories
2. Data is persisted to SQLite database
3. Providers are updated with latest data
4. UI reflects changes immediately

## 📊 Database Schema

### Users Table
- Stores authentication and profile data
- Supports student, faculty, and admin roles
- Unique email constraint

### Students Table
- Stores student information
- Unique roll number constraint
- Links to classes via foreign key

### Classes Table
- Stores class/course information
- Links to faculty via foreign key
- Tracks total student count

### Attendance Table
- Stores daily attendance records
- One record per student per day
- Links to students and classes

## 🛠️ Common Operations

### Check Database Location

**Android:**
```
/data/data/com.example.student_attendance_assistant_sytem/databases/attendance.db
```

**Windows:**
```
%APPDATA%/com.example.student_attendance_assistant_sytem/attendance.db
```

### View Database

Use **DB Browser for SQLite**:
1. Download from https://sqlitebrowser.org/
2. Open the database file
3. Browse tables and data

### Reset Database

```dart
// In your code
final dbHelper = DatabaseHelper.instance;
await dbHelper.deleteDatabase();
// Database will be recreated on next app start
```

## 🧪 Testing

### Test Login
1. Run the app
2. Select "Faculty" role
3. Enter: faculty@school.com / faculty123
4. Should login successfully

### Test Student Management
1. Login as faculty
2. Go to "View Students"
3. See 3 pre-loaded students
4. Add a new student
5. Close and reopen app
6. New student should still be there

### Test Attendance
1. Login as faculty
2. Go to "Mark Attendance"
3. Mark attendance for students
4. Close and reopen app
5. Attendance should be saved

## 🔍 Debugging

### Enable SQL Logging

Add to `db_helper.dart`:
```dart
await openDatabase(
  path,
  version: 1,
  onCreate: _createDB,
  onConfigure: _onConfigure,
  onOpen: (db) async {
    print('Database opened: $path');
  },
);
```

### Check Database Exists

```dart
final exists = await DatabaseHelper.instance.databaseExists();
print('Database exists: $exists');
```

### View All Students

```dart
final students = await StudentRepository().getAllStudents();
print('Total students: ${students.length}');
for (var student in students) {
  print('${student.name} - ${student.rollNumber}');
}
```

## ⚠️ Important Notes

### Security
- ⚠️ Passwords are stored in plain text (for development only)
- ⚠️ No encryption enabled
- ⚠️ For production, implement password hashing

### Performance
- ✅ Indexes created on frequently queried columns
- ✅ Transactions used for bulk operations
- ✅ Foreign keys enforced for data integrity

### Data Persistence
- ✅ All data survives app restarts
- ✅ Database survives app updates (same version)
- ⚠️ Database is deleted on app uninstall

## 🚦 Next Steps

### Immediate
1. ✅ Run the app
2. ✅ Test login with default accounts
3. ✅ Add/edit/delete students
4. ✅ Mark attendance
5. ✅ Verify data persists

### Future Enhancements
1. Add password hashing
2. Implement database encryption
3. Add backup/restore functionality
4. Create data export features
5. Sync with backend API

## 📚 Documentation

- **DATABASE_GUIDE.md** - Complete database documentation
- **ROLE_BASED_GUIDE.md** - Role-based access control
- **FEATURES_COMPARISON.md** - Feature comparison by role
- **README.md** - General app documentation

## 🆘 Troubleshooting

### Database not created
- Check app has storage permissions
- Verify path_provider is working
- Check console for errors

### Data not persisting
- Ensure operations complete before closing app
- Check for database errors in console
- Verify database file exists

### Login fails
- Check email/password are correct
- Try default accounts first
- Check database was created successfully

### Students not showing
- Verify database has sample data
- Check StudentProvider is fetching data
- Look for errors in console

## ✨ Features

### Working Now
- ✅ Database authentication
- ✅ Persistent student records
- ✅ Persistent attendance records
- ✅ Search functionality
- ✅ Statistics calculation
- ✅ Role-based access

### Coming Soon
- 🔜 Password hashing
- 🔜 Database encryption
- 🔜 Backup/restore
- 🔜 Data export
- 🔜 Cloud sync

## 🎉 Success!

Your app now has a fully functional SQLite database! All data is persisted locally and survives app restarts. Test it out and enjoy offline functionality!

For detailed information, see **DATABASE_GUIDE.md**.
