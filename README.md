# Smart Attendance Assistant System

A modern Flutter application for managing student attendance with beautiful UI, role-based access control, and comprehensive features.

## Features

### Role-Based Access Control
- **Student Portal**: View personal attendance, statistics, and history
- **Faculty Portal**: Manage students, mark attendance, and generate reports
- **Secure Authentication**: Role-based login and registration

### Student Features
- View personal attendance percentage with visual indicators
- Check today's attendance status
- **My Attendance History** - Month-by-month attendance records with statistics
- **Class Schedule** - Weekly schedule with day-wise class view
- **Notifications** - Receive and manage important notifications
- **My Profile** - Comprehensive profile with attendance statistics
- Receive low attendance warnings
- Personal profile management

### Faculty Features
- **User Authentication**: Login and registration with role selection
- **Student Management**: Add, view, edit, and delete student records
- **Attendance Tracking**: Mark daily attendance with present/absent/late status
- **Attendance History**: View historical attendance records with statistics
- **Analytics Dashboard**: Visual reports and insights on attendance trends
- **Class Statistics**: Real-time metrics and performance indicators

### Design & UI
- **Responsive Design**: Beautiful, modern UI with light/dark theme support
- **Material Design 3**: Latest design components and patterns
- **Role-Specific Dashboards**: Customized interfaces for each user type
- **Visual Indicators**: Color-coded status and progress indicators
- **Smooth Animations**: Polished transitions and interactions

## Screenshots

The app includes:
- Login/Register screens with smooth animations
- Dashboard with quick stats and action cards
- Student list with search and filter options
- Interactive attendance marking interface
- Historical attendance view with calendar
- Analytics page with charts and insights

## Tech Stack

- **Flutter**: Cross-platform mobile framework
- **Provider**: State management
- **Material Design 3**: Modern UI components
- **Intl**: Date formatting and localization

## Getting Started

### Prerequisites

- Flutter SDK (3.10.4 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS emulator or physical device

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/           # Core utilities and services
├── models/         # Data models
├── providers/      # State management
├── routes/         # Navigation routes
├── theme/          # App theming
└── views/          # UI screens
    ├── auth/       # Login/Register
    ├── home/       # Dashboard
    ├── students/   # Student management
    ├── attendance/ # Attendance tracking
    ├── reports/    # Analytics
    └── widgets/    # Reusable components
```

## Usage

### Login
1. **Select Role**: Choose Student or Faculty
2. **Enter Credentials**: Use any email and password (demo mode)
3. **Access Dashboard**: Redirected to role-specific dashboard

### Demo Credentials
- **Student**: Any email + password (select Student role)
- **Faculty**: Any email + password (select Faculty role)

### Student Workflow
1. Login as Student
2. View attendance percentage on dashboard
3. Check today's status
4. Access attendance history
5. View notifications and schedule

### Faculty Workflow
1. Login as Faculty
2. View class statistics on dashboard
3. Mark attendance for students
4. Manage student records
5. Generate analytics reports

## Customization

- **Theme**: Modify `lib/theme/app_theme.dart` to customize colors
- **Mock Data**: Update providers to connect to real backend
- **Features**: Add new features in respective view folders

## License

This project is for educational purposes.
