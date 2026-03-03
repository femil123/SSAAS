import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import 'student_home_page.dart';
import 'faculty_home_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    
    if (authProvider.isStudent) {
      return const StudentHomePage();
    } else if (authProvider.isFaculty || authProvider.isAdmin) {
      return const FacultyHomePage();
    }
    
    // Fallback
    return const FacultyHomePage();
  }
}
