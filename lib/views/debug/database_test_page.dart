import 'package:flutter/material.dart';
import '../../core/database/db_test.dart';
import '../../theme/app_theme.dart';

class DatabaseTestPage extends StatefulWidget {
  const DatabaseTestPage({super.key});

  @override
  State<DatabaseTestPage> createState() => _DatabaseTestPageState();
}

class _DatabaseTestPageState extends State<DatabaseTestPage> {
  bool _isLoading = false;
  String _testResults = 'Tap "Run Tests" to check database connection';
  Map<String, int> _stats = {};

  Future<void> _runTests() async {
    setState(() {
      _isLoading = true;
      _testResults = 'Running tests...';
    });

    try {
      // Run all tests
      await DatabaseTest.runAllTests();
      
      // Get stats
      final stats = await DatabaseTest.getStats();
      
      setState(() {
        _stats = stats;
        _testResults = 'All tests completed! Check console for details.';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _testResults = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _resetDatabase() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Database?'),
        content: const Text(
          'This will delete all data and recreate the database with default data. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        _isLoading = true;
        _testResults = 'Resetting database...';
      });

      try {
        await DatabaseTest.resetDatabase();
        
        // Get new stats
        final stats = await DatabaseTest.getStats();
        
        setState(() {
          _stats = stats;
          _testResults = 'Database reset successfully!';
          _isLoading = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Database reset successfully!'),
              backgroundColor: AppTheme.accentColor,
            ),
          );
        }
      } catch (e) {
        setState(() {
          _testResults = 'Reset failed: $e';
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Database Test'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info Card
            Card(
              color: AppTheme.primaryColor.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppTheme.primaryColor,
                      size: 32,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Database Connection Test',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Test your SQLite database connection and view statistics.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Test Results
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.assessment, color: AppTheme.primaryColor),
                        const SizedBox(width: 8),
                        Text(
                          'Test Results',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _testResults,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Statistics
            if (_stats.isNotEmpty) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.bar_chart, color: AppTheme.primaryColor),
                          const SizedBox(width: 8),
                          Text(
                            'Database Statistics',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _StatRow(
                        icon: Icons.people,
                        label: 'Users',
                        value: '${_stats['users'] ?? 0}',
                        color: AppTheme.primaryColor,
                      ),
                      const SizedBox(height: 12),
                      _StatRow(
                        icon: Icons.school,
                        label: 'Students',
                        value: '${_stats['students'] ?? 0}',
                        color: AppTheme.secondaryColor,
                      ),
                      const SizedBox(height: 12),
                      _StatRow(
                        icon: Icons.class_,
                        label: 'Classes',
                        value: '${_stats['classes'] ?? 0}',
                        color: AppTheme.accentColor,
                      ),
                      const SizedBox(height: 12),
                      _StatRow(
                        icon: Icons.check_circle,
                        label: 'Attendance Records',
                        value: '${_stats['attendance'] ?? 0}',
                        color: AppTheme.warningColor,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Action Buttons
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _runTests,
              icon: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.play_arrow),
              label: const Text('Run Tests'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _isLoading ? null : _resetDatabase,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Database'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.errorColor,
              ),
            ),
            const SizedBox(height: 24),

            // Default Credentials
            Card(
              color: Colors.grey[100],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Default Login Credentials',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _CredentialRow(
                      role: 'Admin',
                      email: 'admin@school.com',
                      password: 'admin123',
                    ),
                    const Divider(height: 24),
                    _CredentialRow(
                      role: 'Faculty',
                      email: 'faculty@school.com',
                      password: 'faculty123',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _CredentialRow extends StatelessWidget {
  final String role;
  final String email;
  final String password;

  const _CredentialRow({
    required this.role,
    required this.email,
    required this.password,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          role,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text('Email: $email'),
        Text('Password: $password'),
      ],
    );
  }
}
