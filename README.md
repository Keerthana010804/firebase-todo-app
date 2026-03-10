# Firebase To-Do List App

A complete task management application built with Flutter and Firebase, featuring user authentication and real-time task synchronization.

## 🚀 Features

### 🔐 User Authentication
- Sign up / log in with email & password
- Secure logout

### 📝 Task Management
- View, add, edit, complete, and delete tasks
- Real-time task updates with Firebase

### 🗄️ Database & State Management
- Firebase Realtime Database
- REST API calls for CRUD operations
- Provider for app state management

### 📱 Responsive Design
- Works on different screen sizes
- Mobile-first layout

## 🛠️ Tech Stack
- Flutter
- Firebase Authentication & Realtime Database
- Provider (State Management)
- HTTP (REST API calls)

## 🏗️ Project Structure

```
lib/
├── models/           # Data models
├── providers/        # State management
├── services/         # Business logic
├── screens/          # UI screens
├── widgets/          # Reusable UI components
├── main.dart         # App entry point
└── firebase_options.dart
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK installed
- Firebase project configured
- Android/iOS development environment

### Installation

1. Clone the repository

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Firebase:
   - Add your `google-services.json` (Android)
   - Update `firebase_options.dart` with your Firebase config

4. Run the app:
```bash
flutter run
```

## 📱 App Screens

1. **Login Screen** - User authentication
2. **Signup Screen** - New user registration  
3. **Home Screen** - Task management interface

## 👨‍💻 Author

Developed by Keerthana as part of an assignment submission.
