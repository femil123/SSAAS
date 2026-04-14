# Smart Attendance Assistant

A Flutter-based mobile application to help teachers and students manage attendance smartly.

## Features

### For Teachers
*   Login/Signup
*   Add and manage students.
*   Add subjects for each student.
*   Mark attendance for each subject.
*   View attendance reports for each student.

### For Students
*   Login/Signup
*   View their subjects.
*   View their attendance percentage for each subject.

## Tech Stack
*   **Framework:** Flutter
*   **Language:** Dart
*   **Local Storage:** Hive (for on-device storage of subjects) and `shared_preferences` (for user and student data).

## Getting Started

### Prerequisites
*   Flutter SDK installed.
*   An editor like VS Code or Android Studio.
*   An Android or iOS emulator/device.

### Installation & Setup
1.  Clone the repository.
2.  Navigate to the project directory.
3.  Install dependencies:
    ```bash
    flutter pub get
    ```
4.  Run the code generator for Hive:
    ```bash
    flutter packages pub run build_runner build --delete-conflicting-outputs
    ```
5.  Run the app:
    ```bash
    flutter run
    ```

## Project Structure

```
lib/
|-- models/       # Contains data models (Student, Subject, etc.)
|-- screens/      # Contains UI screens for different features
|-- services/     # Contains business logic and data services (Auth, Student, Subject)
|-- widgets/      # Contains reusable UI widgets
`-- main.dart     # Entry point of the application
```


# Screen Short:
<p align="center"> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.41%20PM.jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.42%20PM%20(1).jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.42%20PM.jpeg" width="220"/> </p> 
<p align="center"> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.43%20PM%20(1).jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.43%20PM%20(1).jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.43%20PM.jpeg" width="220"/> </p>
<p align="center"> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.44%20PM%20(1).jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.44%20PM%20(2).jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.44%20PM.jpeg" width="220"/> </p>
<p align="center"> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.45%20PM%20(1).jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.45%20PM.jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.46%20PM%20(1).jpeg" width="220"/> </p>
<p align="center"> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.46%20PM.jpeg" width="220"/> </p>
<p align="center"> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.46%20PM.jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.55%20PM.jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.47%20PM.jpeg" width="220"/> </p>
<p align="center"> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.55%20PM.jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.57%20PM.jpeg" width="220"/> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.56%20PM%20(1).jpeg" width="220"/> </p>
<p align="center"> <img src="https://github.com/femil123/SSAAS/blob/main/android/app/src/main/res/drawable/WhatsApp%20Image%202026-04-13%20at%204.30.56%20PM.jpeg" width="220"/> </p>
