import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'tables.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('attendance.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
      onConfigure: _onConfigure,
    );
  }

  Future<void> _onConfigure(Database db) async {
    // Enable foreign key constraints
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add new columns to users table
      await db.execute('ALTER TABLE ${DatabaseTables.users} ADD COLUMN enrollment_number TEXT');
      await db.execute('ALTER TABLE ${DatabaseTables.users} ADD COLUMN phone TEXT');
    }
  }

  Future<void> _createDB(Database db, int version) async {
    // Create all tables
    for (String statement in DatabaseTables.createTableStatements) {
      await db.execute(statement);
    }

    // Create all indexes
    for (String statement in DatabaseTables.createIndexStatements) {
      await db.execute(statement);
    }

    // Insert default data
    await _insertDefaultData(db);
  }

  Future<void> _insertDefaultData(Database db) async {
    final now = DateTime.now().toIso8601String();

    // Insert default admin user
    await db.insert(DatabaseTables.users, {
      'id': 'admin_1',
      'name': 'Admin User',
      'email': 'admin@school.com',
      'password': 'admin123', // In production, use hashed passwords
      'role': 'admin',
      'created_at': now,
      'updated_at': now,
    });

    // Insert default faculty user
    await db.insert(DatabaseTables.users, {
      'id': 'faculty_1',
      'name': 'Dr. Jane Smith',
      'email': 'faculty@school.com',
      'password': 'faculty123',
      'role': 'faculty',
      'department': 'Computer Science',
      'created_at': now,
      'updated_at': now,
    });

    // Insert default class
    await db.insert(DatabaseTables.classes, {
      'id': 'class_1',
      'name': 'Computer Science - Year 1',
      'subject': 'Programming Fundamentals',
      'teacher_id': 'faculty_1',
      'total_students': 0,
      'description': 'Introduction to programming concepts',
      'created_at': now,
      'updated_at': now,
    });

    // Insert sample students
    final students = [
      {
        'id': 'student_1',
        'name': 'Alice Johnson',
        'roll_number': 'CS001',
        'email': 'alice@student.com',
        'phone': '1234567890',
        'class_id': 'class_1',
        'enrollment_date': now,
        'created_at': now,
        'updated_at': now,
      },
      {
        'id': 'student_2',
        'name': 'Bob Smith',
        'roll_number': 'CS002',
        'email': 'bob@student.com',
        'phone': '0987654321',
        'class_id': 'class_1',
        'enrollment_date': now,
        'created_at': now,
        'updated_at': now,
      },
      {
        'id': 'student_3',
        'name': 'Charlie Brown',
        'roll_number': 'CS003',
        'email': 'charlie@student.com',
        'class_id': 'class_1',
        'enrollment_date': now,
        'created_at': now,
        'updated_at': now,
      },
    ];

    for (var student in students) {
      await db.insert(DatabaseTables.students, student);
    }

    // Update class student count
    await db.update(
      DatabaseTables.classes,
      {'total_students': students.length},
      where: 'id = ?',
      whereArgs: ['class_1'],
    );
  }

  // Generic CRUD operations
  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert(table, data);
  }

  Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
    String? orderBy,
    int? limit,
  }) async {
    final db = await database;
    return await db.query(
      table,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
    );
  }

  Future<int> update(
    String table,
    Map<String, dynamic> data, {
    required String where,
    required List<dynamic> whereArgs,
  }) async {
    final db = await database;
    return await db.update(
      table,
      data,
      where: where,
      whereArgs: whereArgs,
    );
  }

  Future<int> delete(
    String table, {
    required String where,
    required List<dynamic> whereArgs,
  }) async {
    final db = await database;
    return await db.delete(
      table,
      where: where,
      whereArgs: whereArgs,
    );
  }

  Future<List<Map<String, dynamic>>> rawQuery(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawQuery(sql, arguments);
  }

  Future<int> rawInsert(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawInsert(sql, arguments);
  }

  Future<int> rawUpdate(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawUpdate(sql, arguments);
  }

  Future<int> rawDelete(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawDelete(sql, arguments);
  }

  // Transaction support
  Future<T> transaction<T>(Future<T> Function(Transaction txn) action) async {
    final db = await database;
    return await db.transaction(action);
  }

  // Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }

  // Delete database (for testing)
  Future<void> deleteDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'attendance.db');
    await databaseFactory.deleteDatabase(path);
    _database = null;
  }

  // Check if database exists
  Future<bool> databaseExists() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'attendance.db');
    return await databaseFactory.databaseExists(path);
  }
}
