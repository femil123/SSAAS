enum UserRole {
  student,
  faculty,
  admin;

  String get displayName {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.faculty:
        return 'Faculty';
      case UserRole.admin:
        return 'Admin';
    }
  }
}

class UserModel {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? profileImage;
  final String? rollNumber; // For students
  final String? enrollmentNumber; // For students
  final String? department; // For faculty
  final String? classId; // For students
  final String? phone; // Phone number

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.profileImage,
    this.rollNumber,
    this.enrollmentNumber,
    this.department,
    this.classId,
    this.phone,
  });

  bool get isStudent => role == UserRole.student;
  bool get isFaculty => role == UserRole.faculty;
  bool get isAdmin => role == UserRole.admin;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.student,
      ),
      profileImage: json['profileImage'],
      rollNumber: json['rollNumber'],
      enrollmentNumber: json['enrollmentNumber'],
      department: json['department'],
      classId: json['classId'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.name,
      'profileImage': profileImage,
      'rollNumber': rollNumber,
      'enrollmentNumber': enrollmentNumber,
      'department': department,
      'classId': classId,
      'phone': phone,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    UserRole? role,
    String? profileImage,
    String? rollNumber,
    String? enrollmentNumber,
    String? department,
    String? classId,
    String? phone,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      profileImage: profileImage ?? this.profileImage,
      rollNumber: rollNumber ?? this.rollNumber,
      enrollmentNumber: enrollmentNumber ?? this.enrollmentNumber,
      department: department ?? this.department,
      classId: classId ?? this.classId,
      phone: phone ?? this.phone,
    );
  }
}
