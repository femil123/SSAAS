class ClassModel {
  final String id;
  final String name;
  final String subject;
  final String teacherId;
  final int totalStudents;
  final String? description;

  ClassModel({
    required this.id,
    required this.name,
    required this.subject,
    required this.teacherId,
    this.totalStudents = 0,
    this.description,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      subject: json['subject'] ?? '',
      teacherId: json['teacherId'] ?? '',
      totalStudents: json['totalStudents'] ?? 0,
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subject': subject,
      'teacherId': teacherId,
      'totalStudents': totalStudents,
      'description': description,
    };
  }
}
