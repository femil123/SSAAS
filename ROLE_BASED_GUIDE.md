# Role-Based Access Control Guide

## Overview

The Smart Attendance Assistant System now supports role-based access with two distinct user types:
- **Students**: View their own attendance records and statistics
- **Faculty**: Manage students and mark attendance

## User Roles

### 1. Student Role
Students have limited access focused on viewing their own information:

**Features:**
- View personal attendance percentage
- Check today's attendance status
- View attendance history
- Access class schedule
- Receive notifications
- Update profile

**Dashboard Components:**
- Personal profile card with roll number
- Circular progress indicator showing attendance percentage
- Warning alerts if attendance falls below 75%
- Today's attendance status
- Quick action cards for common tasks

**Login:**
```
Email: student@example.com
Password: 123456
Role: Student
```

### 2. Faculty Role
Faculty members have full access to manage students and attendance:

**Features:**
- Mark attendance for all students
- Add, edit, and delete students
- View student lists
- Access attendance history
- Generate analytics and reports
- View class statistics

**Dashboard Components:**
- Welcome card with department info
- Quick stats (total students, present/absent counts, attendance rate)
- Action cards for marking attendance, viewing students, history, and analytics
- Tips and insights

**Login:**
```
Email: faculty@example.com
Password: 123456
Role: Faculty
```

## Implementation Details

### User Model
```dart
enum UserRole {
  student,
  faculty,
  admin
}

class UserModel {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? rollNumber;    // For students
  final String? department;    // For faculty
  final String? classId;       // For students
}
```

### Authentication Flow

1. **Login Page**
   - User selects role (Student/Faculty)
   - Enters credentials
   - System validates and creates session

2. **Registration Page**
   - User selects role
   - Fills role-specific fields:
     - Students: Roll Number
     - Faculty: Department
   - Creates account with appropriate permissions

3. **Home Page Routing**
   - Checks user role from AuthProvider
   - Routes to StudentHomePage or FacultyHomePage
   - Displays role-appropriate interface

### Permission Checks

```dart
// In AuthProvider
bool get isStudent => _currentUser?.isStudent ?? false;
bool get isFaculty => _currentUser?.isFaculty ?? false;
bool get isAdmin => _currentUser?.isAdmin ?? false;
```

## UI Differences

### Student Dashboard
- **Focus**: Personal attendance tracking
- **Color Scheme**: Emphasis on status indicators (green for good, red for low attendance)
- **Actions**: View-only operations
- **Stats**: Personal metrics only

### Faculty Dashboard
- **Focus**: Class management and attendance marking
- **Color Scheme**: Professional with action-oriented colors
- **Actions**: Full CRUD operations
- **Stats**: Class-wide metrics

## Navigation Structure

```
Login
  ├─ Student Login → Student Home
  │   ├─ My Attendance History
  │   ├─ Class Schedule
  │   ├─ Notifications
  │   └─ My Profile
  │
  └─ Faculty Login → Faculty Home
      ├─ Mark Attendance
      ├─ View Students
      │   ├─ Add Student
      │   ├─ Edit Student
      │   └─ Delete Student
      ├─ Attendance History
      └─ Analytics
```

## Security Considerations

### Current Implementation (Demo)
- Mock authentication for demonstration
- Role stored in user session
- No backend validation

### Production Recommendations
1. **Backend Authentication**
   - JWT tokens for session management
   - Role-based API endpoints
   - Secure password hashing

2. **Route Guards**
   - Middleware to check user role
   - Redirect unauthorized access
   - Session timeout handling

3. **Data Access**
   - Students can only access their own data
   - Faculty can access their class data
   - Admin has full system access

## Extending the System

### Adding New Roles

1. **Update UserRole enum**
```dart
enum UserRole {
  student,
  faculty,
  admin,
  parent  // New role
}
```

2. **Create role-specific home page**
```dart
class ParentHomePage extends StatelessWidget {
  // Parent-specific UI
}
```

3. **Update routing logic**
```dart
if (authProvider.isParent) {
  return const ParentHomePage();
}
```

### Adding Role-Specific Features

1. **Check role in widget**
```dart
if (authProvider.isFaculty) {
  // Show faculty-only button
  ElevatedButton(
    onPressed: () => markAttendance(),
    child: Text('Mark Attendance'),
  )
}
```

2. **Conditional navigation**
```dart
onTap: () {
  if (authProvider.isStudent) {
    Navigator.pushNamed(context, '/student-profile');
  } else {
    Navigator.pushNamed(context, '/faculty-dashboard');
  }
}
```

## Testing Different Roles

### Test Accounts

**Student Account:**
- Email: `student@test.com`
- Password: `123456`
- Features: View attendance, personal stats

**Faculty Account:**
- Email: `faculty@test.com`
- Password: `123456`
- Features: Full access to all features

### Testing Checklist

- [ ] Student can login and see personal dashboard
- [ ] Student cannot access faculty features
- [ ] Faculty can login and see management dashboard
- [ ] Faculty can mark attendance
- [ ] Faculty can manage students
- [ ] Role persists across app restarts
- [ ] Logout clears role and redirects to login

## Best Practices

1. **Always check role before showing UI elements**
2. **Use role-based routing for navigation**
3. **Validate permissions on backend (in production)**
4. **Provide clear role indicators in UI**
5. **Handle role changes gracefully**
6. **Log role-based actions for audit trail**

## Future Enhancements

1. **Multi-role Support**: Users with multiple roles (e.g., faculty who is also a student)
2. **Dynamic Permissions**: Configurable permissions per role
3. **Role Hierarchy**: Admin > Faculty > Student
4. **Temporary Role Elevation**: Faculty acting as admin temporarily
5. **Role-based Notifications**: Different notification types per role
6. **Audit Logs**: Track all role-based actions

## Troubleshooting

**Issue**: User sees wrong dashboard after login
- **Solution**: Check role assignment in AuthProvider.login()

**Issue**: Role not persisting after app restart
- **Solution**: Implement local storage for user session

**Issue**: Student accessing faculty features
- **Solution**: Add route guards and permission checks

**Issue**: Role selection not working on login
- **Solution**: Verify SegmentedButton state management

## Demo Credentials Summary

| Role    | Email                | Password | Features                          |
|---------|---------------------|----------|-----------------------------------|
| Student | student@example.com | 123456   | View attendance, personal stats   |
| Faculty | faculty@example.com | 123456   | Full management access            |

Use any email/password combination - the system will create a mock user based on the selected role.
