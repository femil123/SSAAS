class StudentModel {
  final String id;
  final String name;
  final String rollNumber;
  final String email;
  final String? phone;
  final String classId;
  final String? profileImage;
  final DateTime enrollmentDate;

  StudentModel({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.email,
    this.phone,
    required this.classId,
    this.profileImage,
    required this.enrollmentDate,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      rollNumber: json['rollNumber'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      classId: json['classId'] ?? '',
      profileImage: json['profileImage'],
      enrollmentDate: json['enrollmentDate'] != null
          ? DateTime.parse(json['enrollmentDate'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'rollNumber': rollNumber,
      'email': email,
      'phone': phone,
      'classId': classId,
      'profileImage': profileImage,
      'enrollmentDate': enrollmentDate.toIso8601String(),
    };
  }
}
