# Faculty Profile Feature Guide

## Overview
Faculty members now have a dedicated profile page with full edit functionality, similar to the student profile feature. Faculty can view their teaching statistics and update their personal information.

## New Features

### 1. Faculty Profile Page
**Location**: `lib/views/faculty/faculty_profile_page.dart`

**Features**:
- Gradient header with profile avatar
- Teaching statistics (Classes, Students, Weekly sessions, Average attendance)
- Personal information display
- Quick actions section
- Edit profile button in app bar

**Sections**:
1. **Profile Header**
   - Profile avatar with initial
   - Full name
   - Email address
   - Department badge
   - Verified status icon

2. **Teaching Statistics**
   - Total classes taught
   - Total students
   - Sessions this week
   - Average attendance percentage

3. **Personal Information**
   - Email
   - Phone number
   - Department
   - Role (Faculty Member)
   - Status (Active)

4. **Quick Actions**
   - Change Password (coming soon)
   - Notification Settings (coming soon)
   - Help & Support (coming soon)
   - About

### 2. Edit Faculty Profile Page
**Location**: `lib/views/faculty/edit_faculty_profile_page.dart`

**Editable Fields**:
- Full Name (required)
- Email (required)
- Phone Number (optional)
- Department (required)

**Features**:
- Form validation
- Loading states
- Success/error feedback
- Profile picture placeholder
- Info card with helpful tips
- Save button in app bar

### 3. Faculty Home Page Updates
**Location**: `lib/views/home/faculty_home_page.dart`

**Changes**:
- Added profile icon button in app bar
- Added "My Profile" card in quick actions grid
- Added "Add Student" card in quick actions grid
- Import for FacultyProfilePage

## How to Access

### From Faculty Dashboard

**Option 1: App Bar Icon**
1. Login as faculty
2. Click the person icon (👤) in the app bar
3. View your profile

**Option 2: Quick Actions**
1. Login as faculty
2. Scroll to "Quick Actions" section
3. Tap "My Profile" card

## How to Edit Profile

1. **Open Profile**:
   - Navigate to profile using either method above

2. **Start Editing**:
   - Tap the edit icon (✏️) in the app bar

3. **Update Information**:
   - Modify any fields you want to change
   - All fields are validated

4. **Save Changes**:
   - Tap the checkmark (✓) in the app bar
   - Or tap "Save Changes" button at the bottom

5. **Confirmation**:
   - Success message appears
   - Profile page updates automatically
   - Changes saved to database

## Field Validation

### Required Fields
- **Full Name**: Cannot be empty
- **Email**: Must be valid email format (contains @)
- **Department**: Cannot be empty

### Optional Fields
- **Phone Number**: No validation, can be left empty

## UI Components

### Profile Display
- **Gradient Header**: Purple to blue gradient with white text
- **Avatar**: Circle with first letter of name
- **Stat Boxes**: Color-coded statistics with icons
- **Info Tiles**: Two-line layout with icon, label, and value
- **Action Tiles**: List items with icons and chevron

### Edit Profile Form
- **Profile Picture**: Placeholder with camera icon
- **Text Fields**: Material Design 3 styled inputs
- **Info Card**: Light blue background with helpful tips
- **Save Button**: Full-width elevated button

## Statistics Displayed

Currently showing sample data:
- **Classes**: 3
- **Students**: 85
- **This Week**: 12 sessions
- **Avg Attendance**: 92%

These can be connected to real data from the database in future updates.

## Database Integration

Uses the same user model and repository as students:
- `UserModel` with `department` field
- `UserRepository.updateUser()` method
- `AuthProvider.updateProfile()` method
- Automatic state management with Provider

## Navigation Flow

```
Faculty Dashboard
    ↓
Faculty Profile Page
    ↓
Edit Faculty Profile Page
    ↓
Save → Back to Profile Page
```

## Code Structure

### Faculty Profile Page
```dart
FacultyProfilePage (StatelessWidget)
├── Profile Header (Gradient Container)
├── Teaching Statistics (Card with StatBoxes)
├── Personal Information (Card with InfoTiles)
└── Quick Actions (Card with ActionTiles)
```

### Edit Faculty Profile Page
```dart
EditFacultyProfilePage (StatefulWidget)
├── Profile Picture (CircleAvatar with camera icon)
├── Form Fields (TextFormFields)
├── Info Card (Helpful tips)
└── Save Button (ElevatedButton)
```

## Comparison: Student vs Faculty Profile

| Feature | Student | Faculty |
|---------|---------|---------|
| Profile Display | ✓ | ✓ |
| Edit Functionality | ✓ | ✓ |
| Statistics Section | Attendance Stats | Teaching Stats |
| Roll Number | ✓ | ✗ |
| Enrollment Number | ✓ | ✗ |
| Department | ✗ | ✓ |
| Phone Number | ✓ | ✓ |
| Quick Actions | ✓ | ✓ |

## Future Enhancements

Potential additions:
- Profile picture upload
- Real-time teaching statistics
- Class schedule view
- Student feedback/ratings
- Teaching history
- Certificates and qualifications
- Office hours management
- Email signature generator

## Related Files

- `lib/views/faculty/faculty_profile_page.dart` - Profile display
- `lib/views/faculty/edit_faculty_profile_page.dart` - Edit form
- `lib/views/home/faculty_home_page.dart` - Dashboard with profile access
- `lib/models/user_model.dart` - User data model
- `lib/providers/auth_provider.dart` - State management
- `lib/core/database/repositories/user_repository.dart` - Database operations

## Testing

### Test Cases
1. ✓ View faculty profile
2. ✓ Edit profile with valid data
3. ✓ Validate required fields
4. ✓ Save changes to database
5. ✓ Display updated information
6. ✓ Handle validation errors
7. ✓ Navigate between pages

### Default Faculty Account
- **Email**: faculty@school.com
- **Password**: faculty123
- **Department**: Computer Science

## Troubleshooting

### Profile not updating?
- Check all required fields are filled
- Verify email format is valid
- Check database connection
- Look for error messages

### Can't access profile?
- Ensure you're logged in as faculty
- Check role is set to 'faculty'
- Verify navigation is working

### Statistics not showing?
- Currently showing sample data
- Will be connected to real data in future updates

## Summary

Faculty members now have a complete profile management system with:
- Beautiful profile display with teaching statistics
- Full edit functionality for personal information
- Easy access from dashboard (app bar icon + quick action card)
- Form validation and error handling
- Seamless database integration
- Consistent UI/UX with student profile

The faculty profile feature provides teachers with a professional way to manage their information and view their teaching statistics at a glance.
