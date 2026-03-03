import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';

class AttendanceDetailPage extends StatelessWidget {
  final String studentId;
  final String studentName;

  const AttendanceDetailPage({
    super.key,
    required this.studentId,
    required this.studentName,
  });

  @override
  Widget build(BuildContext context) {
    // Mock data for demonstration
    final List<Map<String, dynamic>> attendanceRecords = [
      {'date': DateTime.now(), 'status': 'present'},
      {'date': DateTime.now().subtract(const Duration(days: 1)), 'status': 'present'},
      {'date': DateTime.now().subtract(const Duration(days: 2)), 'status': 'late'},
      {'date': DateTime.now().subtract(const Duration(days: 3)), 'status': 'present'},
      {'date': DateTime.now().subtract(const Duration(days: 4)), 'status': 'absent'},
    ];

    final presentCount = attendanceRecords.where((r) => r['status'] == 'present').length;
    final percentage = ((presentCount / attendanceRecords.length) * 100).toStringAsFixed(1);

    return Scaffold(
      appBar: AppBar(
        title: Text(studentName),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                      child: Text(
                        studentName[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      studentName,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Overall Attendance: $percentage%',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.accentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Attendance Records',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: attendanceRecords.length,
              itemBuilder: (context, index) {
                final record = attendanceRecords[index];
                final date = record['date'] as DateTime;
                final status = record['status'] as String;

                Color statusColor;
                IconData statusIcon;
                switch (status) {
                  case 'present':
                    statusColor = AppTheme.accentColor;
                    statusIcon = Icons.check_circle;
                    break;
                  case 'late':
                    statusColor = AppTheme.warningColor;
                    statusIcon = Icons.schedule;
                    break;
                  default:
                    statusColor = AppTheme.errorColor;
                    statusIcon = Icons.cancel;
                }

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(statusIcon, color: statusColor, size: 32),
                    title: Text(DateFormat('EEEE, MMM dd, yyyy').format(date)),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status.toUpperCase(),
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
