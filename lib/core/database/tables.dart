class DatabaseTables {
  // Table names
  static const String users = 'users';
  static const String students = 'students';
  static const String classes = 'classes';
  static const String attendance = 'attendance';

  // Users table
  static const String createUsersTable = '''
    CREATE TABLE $users (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      email TEXT UNIQUE NOT NULL,
      password TEXT NOT NULL,
      role TEXT NOT NULL,
      roll_number TEXT,
      enrollment_number TEXT,
      department TEXT,
      class_id TEXT,
      phone TEXT,
      profile_image TEXT,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )
  ''';

  // Students table
  static const String createStudentsTable = '''
    CREATE TABLE $students (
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
      FOREIGN KEY (class_id) REFERENCES $classes (id) ON DELETE CASCADE
    )
  ''';

  // Classes table
  static const String createClassesTable = '''
    CREATE TABLE $classes (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      subject TEXT NOT NULL,
      teacher_id TEXT NOT NULL,
      total_students INTEGER DEFAULT 0,
      description TEXT,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL,
      FOREIGN KEY (teacher_id) REFERENCES $users (id) ON DELETE CASCADE
    )
  ''';

  // Attendance table
  static const String createAttendanceTable = '''
    CREATE TABLE $attendance (
      id TEXT PRIMARY KEY,
      student_id TEXT NOT NULL,
      class_id TEXT NOT NULL,
      date TEXT NOT NULL,
      status TEXT NOT NULL,
      remarks TEXT,
      timestamp TEXT NOT NULL,
      created_at TEXT NOT NULL,
      FOREIGN KEY (student_id) REFERENCES $students (id) ON DELETE CASCADE,
      FOREIGN KEY (class_id) REFERENCES $classes (id) ON DELETE CASCADE,
      UNIQUE(student_id, date)
    )
  ''';

  // Indexes for better query performance
  static const String createUserEmailIndex = 
      'CREATE INDEX idx_users_email ON $users (email)';
  
  static const String createStudentRollNumberIndex = 
      'CREATE INDEX idx_students_roll_number ON $students (roll_number)';
  
  static const String createAttendanceDateIndex = 
      'CREATE INDEX idx_attendance_date ON $attendance (date)';
  
  static const String createAttendanceStudentIndex = 
      'CREATE INDEX idx_attendance_student_id ON $attendance (student_id)';

  // Get all create table statements
  static List<String> get createTableStatements => [
    createUsersTable,
    createClassesTable,
    createStudentsTable,
    createAttendanceTable,
  ];

  // Get all create index statements
  static List<String> get createIndexStatements => [
    createUserEmailIndex,
    createStudentRollNumberIndex,
    createAttendanceDateIndex,
    createAttendanceStudentIndex,
  ];
}
