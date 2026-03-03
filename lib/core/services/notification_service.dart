class NotificationService {
  Future<void> sendAbsenceNotification(String studentId, DateTime date) async {
    await Future.delayed(const Duration(seconds: 1));
    // Logic to trigger SMS or Email to parents
    print('Notification sent for student $studentId on $date');
  }
}
