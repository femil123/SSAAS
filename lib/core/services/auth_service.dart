import '../../models/user_model.dart';

class AuthService {
  // Simulate an API call
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2)); // Simulate network delay

    if (email == 'admin@school.com' && password == 'password123') {
      return UserModel(
        id: '1',
        name: 'School Admin',
        email: email,
        role: UserRole.admin,
      );
    } else if (email == 'teacher@school.com' && password == 'password123') {
      return UserModel(
        id: '2',
        name: 'John Teacher',
        email: email,
        role: UserRole.faculty,
      );
    } else {
      throw Exception('Invalid email or password');
    }
  }

  Future<void> logout() async {
    // Clear tokens or local storage here
    await Future.delayed(const Duration(seconds: 1));
  }
}
