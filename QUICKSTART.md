# Quick Start Guide

## Running the App

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the App**
   ```bash
   flutter run
   ```

3. **Build for Release**
   ```bash
   # Android
   flutter build apk --release
   
   # iOS
   flutter build ios --release
   ```

## Demo Credentials

The app uses mock authentication. You can login with any email and password:
- Email: `teacher@example.com`
- Password: `123456`

## Features Overview

### 1. Authentication
- Login with email/password
- Register new account
- Form validation

### 2. Dashboard (Home)
- Quick stats overview
- Total students count
- Today's attendance summary
- Quick action buttons

### 3. Student Management
- View all students
- Add new students
- Edit student details
- Delete students
- Student profile with avatar

### 4. Mark Attendance
- Select date
- Mark attendance for all students
- Three status options: Present, Late, Absent
- Visual status indicators
- Batch submission

### 5. Attendance History
- View past attendance records
- Monthly calendar view
- Attendance statistics
- Expandable daily details

### 6. Analytics
- Overall attendance metrics
- Today's status breakdown
- Weekly trend chart
- Insights and recommendations

## App Structure

```
lib/
├── main.dart                 # App entry point
├── theme/
│   └── app_theme.dart       # Theme configuration
├── models/                   # Data models
├── providers/                # State management
├── routes/
│   └── app_routes.dart      # Navigation routes
└── views/
    ├── auth/                # Login/Register
    ├── home/                # Dashboard
    ├── students/            # Student management
    ├── attendance/          # Attendance tracking
    ├── reports/             # Analytics
    └── widgets/             # Reusable components
```

## Customization

### Change Theme Colors
Edit `lib/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF6366F1);
static const Color secondaryColor = Color(0xFF8B5CF6);
static const Color accentColor = Color(0xFF10B981);
```

### Connect to Backend
Update the provider files in `lib/providers/` to connect to your API:
- `auth_provider.dart` - Authentication
- `student_provider.dart` - Student CRUD
- `attendance_provider.dart` - Attendance tracking
- `report_provider.dart` - Analytics data

### Add New Features
1. Create model in `lib/models/`
2. Create provider in `lib/providers/`
3. Create view in `lib/views/`
4. Add route in `lib/routes/app_routes.dart`

## Tips

- The app uses Provider for state management
- All data is currently mocked for demonstration
- Material Design 3 is used for UI components
- Supports both light and dark themes
- Responsive design works on all screen sizes

## Troubleshooting

**Issue**: Dependencies not resolving
```bash
flutter clean
flutter pub get
```

**Issue**: Build errors
```bash
flutter doctor
flutter pub upgrade
```

**Issue**: Hot reload not working
- Press 'r' in terminal for hot reload
- Press 'R' for hot restart

## Next Steps

1. Connect to a real backend API
2. Add user authentication with JWT
3. Implement local database with SQLite
4. Add push notifications
5. Export reports to PDF
6. Add biometric authentication
7. Implement offline mode

Enjoy building with Flutter!
