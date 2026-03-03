class AttendanceModel {
  final String id;
  final String studentId;
  final String classId;
  final DateTime date;
  final String status; // 'present', 'absent', 'late'
  final String? remarks;
  final DateTime timestamp;

  AttendanceModel({
    required this.id,
    required this.studentId,
    required this.classId,
    required this.date,
    required this.status,
    this.remarks,
    required this.timestamp,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      id: json['id'] ?? '',
      studentId: json['studentId'] ?? '',
      classId: json['classId'] ?? '',
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
      status: json['status'] ?? 'absent',
      remarks: json['remarks'],
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentId': studentId,
      'classId': classId,
      'date': date.toIso8601String(),
      'status': status,
      'remarks': remarks,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
