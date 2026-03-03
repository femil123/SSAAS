# Profile Edit Feature Guide

## Overview
Students can now edit their profile information directly from the app. The enrollment date field has been replaced with an enrollment number field for better identification.

## Changes Made

### 1. User Model Updates
- Added `enrollmentNumber` field (String?)
- Added `phone` field (String?)
- Added `copyWith()` method for easy updates
- Removed dependency on enrollment date

### 2. Database Schema Updates
- Added `enrollment_number` column to users table
- Added `phone` column to users table
- Database version upgraded to v2 with automatic migration
- Existing databases will be migrated automatically

### 3. New Edit Profile Page
**Location**: `lib/views/students/edit_profile_page.dart`

**Features**:
- Edit full name
- Edit email address
- Edit phone number (optional)
- Edit roll number
- Edit enrollment number
- Form validation
- Loading states
- Success/error feedback

**Fields for Students**:
- Full Name (required)
- Email (required)
- Phone Number (optional)
- Roll Number (required)
- Enrollment Number (required)

### 4. Updated Profile Display
**Location**: `lib/views/students/student_profile_page.dart`

**Changes**:
- Removed "Enrollment Date" field
- Added "Enrollment Number" field
- Added "Phone" field
- Edit button now opens the edit profile page
- Profile updates reflect immediately

### 5. Repository & Provider Updates
- `UserRepository.updateUser()` - handles new fields
- `AuthProvider.updateProfile()` - manages profile updates
- Automatic state management with Provider

## How to Use

### For Students

1. **Navigate to Profile**:
   - From student home, tap "My Profile"

2. **Edit Profile**:
   - Tap the edit icon (✏️) in the app bar
   - Update any fields you want to change
   - Tap the checkmark (✓) or "Save Changes" button

3. **View Changes**:
   - Changes are saved to the database
   - Profile page updates automatically
   - Success message confirms the update

### Field Validation

- **Name**: Cannot be empty
- **Email**: Must be valid email format
- **Phone**: Optional, no validation
- **Roll Number**: Required for students
- **Enrollment Number**: Required for students

## Database Migration

The app automatically handles database migration:

```dart
// Old database (v1) → New database (v2)
// Adds: enrollment_number, phone columns
```

**Migration is automatic** - no user action required!

## API Reference

### AuthProvider Methods

```dart
// Update user profile
Future<bool> updateProfile(UserModel updatedUser)
```

### UserModel Methods

```dart
// Create a copy with updated fields
UserModel copyWith({
  String? name,
  String? email,
  String? phone,
  String? rollNumber,
  String? enrollmentNumber,
  // ... other fields
})
```

## Example Usage

```dart
// Get current user
final user = authProvider.currentUser!;

// Create updated user
final updatedUser = user.copyWith(
  name: 'New Name',
  phone: '1234567890',
  enrollmentNumber: 'EN2024001',
);

// Save changes
final success = await authProvider.updateProfile(updatedUser);
```

## UI Components

### Edit Profile Page
- Clean, modern design
- Profile picture placeholder
- Form validation
- Loading indicators
- Info card with helpful tips

### Profile Display
- Gradient header with avatar
- Attendance statistics
- Personal information section
- Quick actions section

## Security Notes

1. Email validation prevents invalid formats
2. Required fields ensure data integrity
3. Database transactions ensure atomic updates
4. Error handling prevents data corruption

## Future Enhancements

Potential additions:
- Profile picture upload
- Email verification
- Phone number verification
- Password change from profile
- Two-factor authentication

## Troubleshooting

### Profile not updating?
- Check internet connection (if using remote DB)
- Verify all required fields are filled
- Check for validation errors

### Database migration issues?
- App automatically migrates on first launch
- If issues persist, reinstall the app
- Contact support for data recovery

## Related Files

- `lib/models/user_model.dart` - User data model
- `lib/views/students/edit_profile_page.dart` - Edit UI
- `lib/views/students/student_profile_page.dart` - Display UI
- `lib/providers/auth_provider.dart` - State management
- `lib/core/database/repositories/user_repository.dart` - Database operations
- `lib/core/database/db_helper.dart` - Database helper with migration
- `lib/core/database/tables.dart` - Table schemas

## Summary

The profile edit feature provides students with full control over their personal information. The enrollment number field replaces the enrollment date for better identification, and the phone field adds an additional contact method. All changes are validated, saved to the database, and reflected immediately in the UI.
