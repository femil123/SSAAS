import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';

class ClassSchedulePage extends StatefulWidget {
  const ClassSchedulePage({super.key});

  @override
  State<ClassSchedulePage> createState() => _ClassSchedulePageState();
}

class _ClassSchedulePageState extends State<ClassSchedulePage> {
  int _selectedDay = DateTime.now().weekday - 1;

  final List<String> _weekDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];

  // Mock schedule data
  final Map<String, List<Map<String, String>>> _schedule = {
    'Monday': [
      {
        'subject': 'Programming Fundamentals',
        'time': '09:00 AM - 10:30 AM',
        'room': 'Lab 101',
        'teacher': 'Dr. Jane Smith',
      },
      {
        'subject': 'Data Structures',
        'time': '11:00 AM - 12:30 PM',
        'room': 'Room 205',
        'teacher': 'Prof. John Doe',
      },
      {
        'subject': 'Database Systems',
        'time': '02:00 PM - 03:30 PM',
        'room': 'Lab 102',
        'teacher': 'Dr. Sarah Johnson',
      },
    ],
    'Tuesday': [
      {
        'subject': 'Web Development',
        'time': '09:00 AM - 10:30 AM',
        'room': 'Lab 103',
        'teacher': 'Prof. Mike Wilson',
      },
      {
        'subject': 'Algorithms',
        'time': '11:00 AM - 12:30 PM',
        'room': 'Room 301',
        'teacher': 'Dr. Emily Brown',
      },
    ],
    'Wednesday': [
      {
        'subject': 'Programming Fundamentals',
        'time': '09:00 AM - 10:30 AM',
        'room': 'Lab 101',
        'teacher': 'Dr. Jane Smith',
      },
      {
        'subject': 'Software Engineering',
        'time': '01:00 PM - 02:30 PM',
        'room': 'Room 204',
        'teacher': 'Prof. David Lee',
      },
    ],
    'Thursday': [
      {
        'subject': 'Data Structures',
        'time': '10:00 AM - 11:30 AM',
        'room': 'Room 205',
        'teacher': 'Prof. John Doe',
      },
      {
        'subject': 'Database Systems',
        'time': '02:00 PM - 03:30 PM',
        'room': 'Lab 102',
        'teacher': 'Dr. Sarah Johnson',
      },
    ],
    'Friday': [
      {
        'subject': 'Web Development',
        'time': '09:00 AM - 10:30 AM',
        'room': 'Lab 103',
        'teacher': 'Prof. Mike Wilson',
      },
      {
        'subject': 'Project Work',
        'time': '11:00 AM - 01:00 PM',
        'room': 'Lab 104',
        'teacher': 'All Faculty',
      },
    ],
    'Saturday': [
      {
        'subject': 'Extra Classes',
        'time': '10:00 AM - 12:00 PM',
        'room': 'Room 301',
        'teacher': 'Various',
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final todayClasses = _schedule[_weekDays[_selectedDay]] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Schedule'),
      ),
      body: Column(
        children: [
          // Week Day Selector
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: _weekDays.length,
              itemBuilder: (context, index) {
                final isSelected = index == _selectedDay;
                final isToday = index == DateTime.now().weekday - 1;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDay = index;
                    });
                  },
                  child: Container(
                    width: 70,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppTheme.primaryColor
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                      border: isToday
                          ? Border.all(color: AppTheme.accentColor, width: 2)
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _weekDays[index].substring(0, 3),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        if (isToday)
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.white : AppTheme.accentColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Current Date
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.calendar_today, color: AppTheme.primaryColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  DateFormat('EEEE, MMMM dd, yyyy').format(DateTime.now()),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Classes List
          Expanded(
            child: todayClasses.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.event_busy,
                          size: 80,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No classes scheduled',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Enjoy your day off!',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: todayClasses.length,
                    itemBuilder: (context, index) {
                      final classInfo = todayClasses[index];
                      return _ClassCard(
                        subject: classInfo['subject']!,
                        time: classInfo['time']!,
                        room: classInfo['room']!,
                        teacher: classInfo['teacher']!,
                        index: index,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  final String subject;
  final String time;
  final String room;
  final String teacher;
  final int index;

  const _ClassCard({
    required this.subject,
    required this.time,
    required this.room,
    required this.teacher,
    required this.index,
  });

  Color _getColor() {
    final colors = [
      AppTheme.primaryColor,
      AppTheme.secondaryColor,
      AppTheme.accentColor,
      AppTheme.warningColor,
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border(
            left: BorderSide(color: color, width: 4),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.book, color: color, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          subject,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text(
                              time,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.location_on, size: 18, color: Colors.grey[600]),
                  const SizedBox(width: 8),
                  Text(
                    room,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 14,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.person, size: 18, color: Colors.grey[600]),
                  const SizedBox(width: 8),
                  Text(
                    teacher,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
