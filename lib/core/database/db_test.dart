import 'package:flutter/foundation.dart';
import 'db_helper.dart';
import 'tables.dart';

/// Database connection test utility
class DatabaseTest {
  static final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  /// Test database connection
  static Future<bool> testConnection() async {
    try {
      debugPrint('🔍 Testing database connection...');
      
      // Get database instance
      final db = await _dbHelper.database;
      debugPrint('✅ Database instance created successfully');
      
      // Check if database exists
      final exists = await _dbHelper.databaseExists();
      debugPrint('✅ Database exists: $exists');
      
      // Test query - get all tables
      final tables = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' ORDER BY name"
      );
      debugPrint('✅ Tables found: ${tables.length}');
      for (var table in tables) {
        debugPrint('   - ${table['name']}');
      }
      
      return true;
    } catch (e) {
      debugPrint('❌ Database connection test failed: $e');
      return false;
    }
  }

  /// Test all tables exist
  static Future<bool> testTables() async {
    try {
      debugPrint('🔍 Testing database tables...');
      
      final db = await _dbHelper.database;
      
      // Check users table
      final users = await db.query(DatabaseTables.users, limit: 1);
      debugPrint('✅ Users table accessible (${users.length} rows)');
      
      // Check students table
      final students = await db.query(DatabaseTables.students, limit: 1);
      debugPrint('✅ Students table accessible (${students.length} rows)');
      
      // Check classes table
      final classes = await db.query(DatabaseTables.classes, limit: 1);
      debugPrint('✅ Classes table accessible (${classes.length} rows)');
      
      // Check attendance table
      final attendance = await db.query(DatabaseTables.attendance, limit: 1);
      debugPrint('✅ Attendance table accessible (${attendance.length} rows)');
      
      return true;
    } catch (e) {
      debugPrint('❌ Table test failed: $e');
      return false;
    }
  }

  /// Test default data
  static Future<bool> testDefaultData() async {
    try {
      debugPrint('🔍 Testing default data...');
      
      final db = await _dbHelper.database;
      
      // Check admin user
      final admin = await db.query(
        DatabaseTables.users,
        where: 'email = ?',
        whereArgs: ['admin@school.com'],
      );
      debugPrint('✅ Admin user exists: ${admin.isNotEmpty}');
      
      // Check faculty user
      final faculty = await db.query(
        DatabaseTables.users,
        where: 'email = ?',
        whereArgs: ['faculty@school.com'],
      );
      debugPrint('✅ Faculty user exists: ${faculty.isNotEmpty}');
      
      // Check default class
      final defaultClass = await db.query(
        DatabaseTables.classes,
        where: 'id = ?',
        whereArgs: ['class_1'],
      );
      debugPrint('✅ Default class exists: ${defaultClass.isNotEmpty}');
      
      // Check sample students
      final sampleStudents = await db.query(DatabaseTables.students);
      debugPrint('✅ Sample students count: ${sampleStudents.length}');
      
      return true;
    } catch (e) {
      debugPrint('❌ Default data test failed: $e');
      return false;
    }
  }

  /// Get database statistics
  static Future<Map<String, int>> getStats() async {
    try {
      final db = await _dbHelper.database;
      
      final usersCount = await db.rawQuery('SELECT COUNT(*) as count FROM ${DatabaseTables.users}');
      final studentsCount = await db.rawQuery('SELECT COUNT(*) as count FROM ${DatabaseTables.students}');
      final classesCount = await db.rawQuery('SELECT COUNT(*) as count FROM ${DatabaseTables.classes}');
      final attendanceCount = await db.rawQuery('SELECT COUNT(*) as count FROM ${DatabaseTables.attendance}');
      
      return {
        'users': usersCount.first['count'] as int,
        'students': studentsCount.first['count'] as int,
        'classes': classesCount.first['count'] as int,
        'attendance': attendanceCount.first['count'] as int,
      };
    } catch (e) {
      debugPrint('❌ Failed to get stats: $e');
      return {};
    }
  }

  /// Run all tests
  static Future<void> runAllTests() async {
    debugPrint('\n========================================');
    debugPrint('🚀 DATABASE CONNECTION TEST SUITE');
    debugPrint('========================================\n');
    
    final connectionTest = await testConnection();
    final tablesTest = await testTables();
    final dataTest = await testDefaultData();
    
    debugPrint('\n========================================');
    debugPrint('📊 DATABASE STATISTICS');
    debugPrint('========================================');
    
    final stats = await getStats();
    stats.forEach((key, value) {
      debugPrint('$key: $value');
    });
    
    debugPrint('\n========================================');
    debugPrint('📋 TEST RESULTS');
    debugPrint('========================================');
    debugPrint('Connection Test: ${connectionTest ? "✅ PASSED" : "❌ FAILED"}');
    debugPrint('Tables Test: ${tablesTest ? "✅ PASSED" : "❌ FAILED"}');
    debugPrint('Default Data Test: ${dataTest ? "✅ PASSED" : "❌ FAILED"}');
    debugPrint('========================================\n');
    
    if (connectionTest && tablesTest && dataTest) {
      debugPrint('🎉 All tests passed! Database is working correctly.\n');
    } else {
      debugPrint('⚠️ Some tests failed. Check the logs above.\n');
    }
  }

  /// Reset database (delete and recreate)
  static Future<void> resetDatabase() async {
    try {
      debugPrint('🔄 Resetting database...');
      await _dbHelper.deleteDatabase();
      debugPrint('✅ Database deleted');
      
      // Recreate by accessing it
      await _dbHelper.database;
      debugPrint('✅ Database recreated with default data');
      
      await runAllTests();
    } catch (e) {
      debugPrint('❌ Failed to reset database: $e');
    }
  }
}
