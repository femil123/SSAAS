# Database Connection Test Guide

## Overview
A comprehensive database testing utility has been added to verify SQLite database connection, tables, and data integrity.

## Features

### 1. Database Test Utility
**Location**: `lib/core/database/db_test.dart`

**Functions**:
- `testConnection()` - Verify database instance creation
- `testTables()` - Check all tables are accessible
- `testDefaultData()` - Verify default data exists
- `getStats()` - Get record counts for all tables
- `runAllTests()` - Execute complete test suite
- `resetDatabase()` - Delete and recreate database

### 2. Database Test Page (UI)
**Location**: `lib/views/debug/database_test_page.dart`

**Features**:
- Visual test results display
- Database statistics (Users, Students, Classes, Attendance)
- Run tests button
- Reset database button
- Default credentials display

## How to Access

### From Login Page
1. Open the app
2. On the login page, scroll to the bottom
3. Click "Test Database Connection" button
4. View test results and statistics

### Direct Navigation
```dart
Navigator.pushNamed(context, AppRoutes.databaseTest);
```

## Test Suite

### Connection Test
- Creates database instance
- Verifies database file exists
- Lists all tables in database

### Tables Test
- Checks `users` table accessibility
- Checks `students` table accessibility
- Checks `classes` table accessibility
- Checks `attendance` table accessibility

### Default Data Test
- Verifies admin user exists (admin@school.com)
- Verifies faculty user exists (faculty@school.com)
- Verifies default class exists (class_1)
- Counts sample students

## Database Statistics

The test page displays:
- **Users**: Total user accounts (admin, faculty, students)
- **Students**: Total student records
- **Classes**: Total class records
- **Attendance**: Total attendance records

## Reset Database

**Warning**: This action cannot be undone!

The reset function:
1. Deletes the entire database file
2. Recreates the database with schema
3. Inserts default data
4. Runs tests to verify

**Use Cases**:
- Testing fresh installation
- Clearing test data
- Fixing corrupted database
- Development/debugging

## Default Credentials

After database creation or reset:

### Admin Account
- Email: `admin@school.com`
- Password: `admin123`
- Role: Admin

### Faculty Account
- Email: `faculty@school.com`
- Password: `faculty123`
- Role: Faculty
- Department: Computer Science

### Sample Students
- 3 pre-loaded student accounts
- Enrolled in default class (class_1)

## Console Output

When running tests, check the console for detailed output:

```
========================================
🚀 DATABASE CONNECTION TEST SUITE
========================================

🔍 Testing database connection...
✅ Database instance created successfully
✅ Database exists: true
✅ Tables found: 5
   - android_metadata
   - attendance
   - classes
   - students
   - users

🔍 Testing database tables...
✅ Users table accessible (1 rows)
✅ Students table accessible (1 rows)
✅ Classes table accessible (1 rows)
✅ Attendance table accessible (0 rows)

🔍 Testing default data...
✅ Admin user exists: true
✅ Faculty user exists: true
✅ Default class exists: true
✅ Sample students count: 3

========================================
📊 DATABASE STATISTICS
========================================
users: 2
students: 3
classes: 1
attendance: 0

========================================
📋 TEST RESULTS
========================================
Connection Test: ✅ PASSED
Tables Test: ✅ PASSED
Default Data Test: ✅ PASSED
========================================

🎉 All tests passed! Database is working correctly.
```

## Troubleshooting

### Database Not Found
- Run tests to create database
- Check file permissions
- Verify sqflite package is installed

### Tables Missing
- Reset database to recreate schema
- Check migration version
- Verify table creation statements

### Default Data Missing
- Reset database to insert default data
- Check `_insertDefaultData()` function
- Verify no errors in console

### Connection Errors
- Check sqflite dependency in pubspec.yaml
- Verify path_provider is installed
- Check device storage permissions

## Database Location

The database file is stored at:
```
{app_documents_directory}/attendance.db
```

**Platform-specific paths**:
- Android: `/data/data/{package_name}/databases/attendance.db`
- iOS: `{app_documents}/attendance.db`
- Windows: `{app_data}/attendance.db`

## Code Examples

### Run Tests Programmatically
```dart
import 'package:your_app/core/database/db_test.dart';

// Run all tests
await DatabaseTest.runAllTests();

// Get statistics
final stats = await DatabaseTest.getStats();
print('Users: ${stats['users']}');
print('Students: ${stats['students']}');
```

### Test Individual Components
```dart
// Test connection only
final connectionOk = await DatabaseTest.testConnection();

// Test tables only
final tablesOk = await DatabaseTest.testTables();

// Test default data only
final dataOk = await DatabaseTest.testDefaultData();
```

### Reset Database
```dart
// Reset and run tests
await DatabaseTest.resetDatabase();
```

## Integration with App

The database test utility is integrated into:
- Login page (debug button)
- App routes (`/database-test`)
- Can be accessed from any page

## Best Practices

1. **Development**: Run tests after schema changes
2. **Testing**: Reset database before test runs
3. **Production**: Remove or hide test button
4. **Debugging**: Check console output for details
5. **Migration**: Test after version upgrades

## Security Notes

- Default passwords are for development only
- Change credentials in production
- Hash passwords before storing
- Implement proper authentication
- Remove test utilities in production builds

## Future Enhancements

Potential additions:
- Export database to file
- Import database from file
- View raw table data
- Execute custom SQL queries
- Performance benchmarks
- Data validation tests

## Related Files

- `lib/core/database/db_helper.dart` - Database helper
- `lib/core/database/db_test.dart` - Test utility
- `lib/core/database/tables.dart` - Table schemas
- `lib/views/debug/database_test_page.dart` - Test UI
- `lib/routes/app_routes.dart` - Route configuration

## Summary

The database test utility provides a comprehensive way to verify your SQLite database is working correctly. It includes:
- Automated test suite
- Visual statistics display
- Database reset functionality
- Default credentials reference
- Console logging for debugging

Use this tool during development to ensure your database is properly configured and functioning as expected.
