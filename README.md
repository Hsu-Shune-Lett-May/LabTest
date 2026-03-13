# Smart Class Check-in & Learning Reflection

A Flutter mobile application that enables students to check in to class using QR code scanning and GPS location verification, while capturing their learning reflection at the end of class.

---

## Project Overview

**Smart Class Check-in & Learning Reflection** is a mobile application designed to streamline student attendance tracking while integrating meaningful learning reflection. Students verify their attendance through QR code scanning and GPS location confirmation, then complete a structured reflection form after class to capture their learning outcomes.

This app is ideal for:
- University lecture halls and classrooms
- Hybrid learning environments
- Lab sessions and practical classes
- Educational research on student engagement

**Key Value Propositions:**
- Eliminates manual attendance taking
- Captures location-verified attendance data
- Enables structured student reflection on learning
- Provides mood/engagement indicators
- Stores all data locally for privacy

---

## Features

### ✅ Pre-Class Check-in
- Record previous class topic (text input)
- Enter expected topic for today (text input)
- Select mood/emotional state (5-point scale with emojis: 😡 to 😄)
- Capture GPS location (latitude/longitude)
- Scan QR code for attendance verification
- Automatic timestamp recording

### ✅ Post-Class Reflection
- Write learning reflection ("What I Learned Today")
- Provide class feedback ("Feedback About the Class")
- Re-capture GPS location at class end
- Scan QR code for exit verification
- Automatic timestamp recording

### ✅ Data Management
- Local SQLite database storage
- Mood tracking with emoji indicators
- Complete student learning journey data
- Console logging for debugging

### ✅ User Experience
- Clean Material Design 3 interface
- Intuitive navigation between screens
- Form validation with error messages
- Real-time QR code scanning with camera overlay
- Success dialogs and feedback

---

## Screens in the App

### 1. **Home Screen**
Main entry point with two action cards:
- **Check-in Before Class** (Blue button) → Navigation to CheckInScreen
- **Finish Class After Session** (Green button) → Navigation to FinishClassScreen
- Welcome message and instructions
- Centered card-based UI layout

### 2. **Check-in Screen** (Before Class)
Students record pre-class information:
- Text input: Previous class topic
- Text input: Expected topic today
- Mood dropdown selector (1-5 with emojis)
- GPS location capture button
- QR code scanner button
- Submit button that validates all fields
- Displays captured data (location, QR code)

### 3. **Finish Class Screen** (After Class)
Students complete learning reflection:
- Text area: What they learned today
- Text area: Feedback about the class
- GPS location capture button (end verification)
- QR code scanner button (exit verification)
- Submit button to save all data
- Returns to Home screen after submission

### 4. **QR Scanner Screen**
Real-time QR code scanning interface:
- Camera view with scanning frame overlay
- Green border highlighting scan area
- Semi-transparent overlay outside scan zone
- Instruction text at bottom
- Torch/flashlight toggle in AppBar
- Success dialog showing scanned value
- "Scan Again" option for multiple scans

---

## Technology Stack

### **Frontend Framework**
- **Flutter** 3.0+ - Cross-platform mobile framework
- **Dart** - Programming language
- **Material Design 3** - UI/UX design system

### **Libraries & Packages**
| Package | Version | Purpose |
|---------|---------|---------|
| `geolocator` | 9.0.2 | GPS location services |
| `mobile_scanner` | 3.5.0 | QR code scanning |
| `sqflite` | 2.3.0 | Local SQLite database |
| `path` | 1.8.3 | File path utilities |
| `intl` | 0.19.0 | Date/time formatting |

### **Local Database**
- **SQLite** (sqflite) - Persistent local storage
- Table: `attendance_records`
- 11 columns for complete student journey data

### **Architecture Patterns**
- **Singleton Pattern** - Database and Location services
- **StatefulWidget** - Screen state management
- **Material Navigation** - Navigator.push() for transitions
- **Form Validation** - Client-side validation before submission

### **Platform Support**
- **iOS** 11.0+
- **Android** API Level 21+

### **Development Tools**
- VS Code / Android Studio
- Flutter CLI
- Dart analyzer
- DevTools debugger

---

## How to Run the Project

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (included with Flutter)
- Android Studio or Xcode (for emulators)
- Git

### Installation Steps

1. **Clone the Repository**
   ```bash
   git clone <repository-url>
   cd LabTest
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Check Flutter Setup**
   ```bash
   flutter doctor
   ```
   Ensure all required dependencies are installed.

4. **Run the App**
   ```bash
   flutter run
   ```
   This launches the app on your default emulator or connected device.

5. **Run Specific Platform**
   ```bash
   # For iOS
   flutter run -d ios
   
   # For Android
   flutter run -d android
   ```

6. **Run in Debug Mode with Logging**
   ```bash
   flutter run --verbose
   ```

### Testing the App

1. **Check-in Flow:**
   - Tap "Check-in Before Class"
   - Enter previous topic and expected topic
   - Select mood from dropdown
   - Tap "Get GPS Location" → Allow permissions
   - Tap "Scan QR Code" (simulated in debug)
   - Fill in all fields and submit

2. **Reflection Flow:**
   - Tap "Finish Class After Session"
   - Enter what you learned and feedback
   - Capture GPS location
   - Scan QR code
   - Submit to save to database

3. **View Stored Data:**
   - Check Flutter console output for logged data
   - Database queries: `DatabaseService().getAllRecords()`

---

## How to Deploy the Web Version

### Prerequisites for Web Deployment
- Firebase account (free tier available)
- Firebase CLI installed
- Flutter web support enabled

### Setup & Deployment Steps

1. **Enable Flutter Web**
   ```bash
   flutter channel beta
   flutter upgrade
   flutter config --enable-web
   ```

2. **Build Web Version**
   ```bash
   flutter build web --release
   ```
   This creates optimized web files in `build/web/` directory.

3. **Initialize Firebase Project**
   ```bash
   firebase login
   firebase init hosting
   ```
   Select existing or create new Firebase project.

4. **Configure Firebase Hosting**
   Update `firebase.json`:
   ```json
   {
     "hosting": {
       "public": "build/web",
       "ignore": ["firebase.json", "**/.*", "**/node_modules/**"],
       "rewrites": [
         {
           "source": "**",
           "destination": "/index.html"
         }
       ]
     }
   }
   ```

5. **Deploy to Firebase Hosting**
   ```bash
   firebase deploy
   ```

6. **Access Your App**
   Your app will be available at: `https://<project-id>.firebaseapp.com`

### Post-Deployment Verification
- Test check-in and reflection flows in web browser
- Verify GPS and camera permissions work in browser
- Check console logs for any errors
- Monitor Firebase hosting dashboard

---

## Project Structure

```
LabTest/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── screens/
│   │   ├── home_screen.dart               # Home navigation screen
│   │   ├── checkin_screen.dart            # Pre-class check-in form
│   │   ├── finish_class_screen.dart       # Post-class reflection form
│   │   └── qr_scanner_screen.dart         # QR code scanning interface
│   ├── services/
│   │   ├── attendance_service.dart        # Deprecated service (for reference)
│   │   ├── database_service.dart          # SQLite database management
│   │   └── location_service.dart          # GPS location services
│   └── models/
│       └── attendance.dart                # AttendanceRecord data model
├── pubspec.yaml                           # Project dependencies
├── README.md                              # This file
├── PRD.md                                 # Product Requirements Document
└── build/
    └── web/                               # Web build output (for deployment)
```

### Key Files Description

| File | Purpose |
|------|---------|
| `main.dart` | Flutter app initialization with Material theme |
| `home_screen.dart` | Navigation hub with two action buttons |
| `checkin_screen.dart` | Pre-class data capture form with validation |
| `finish_class_screen.dart` | Post-class reflection form |
| `qr_scanner_screen.dart` | Real-time QR code scanning with camera |
| `database_service.dart` | SQLite CRUD operations for attendance records |
| `location_service.dart` | GPS permission handling and position retrieval |
| `attendance.dart` | AttendanceRecord model with JSON serialization |
| `pubspec.yaml` | Flutter project dependencies and configuration |

---

## Data Model

### AttendanceRecord Structure
```dart
class AttendanceRecord {
  String id;                    // Unique identifier
  String previousTopic;         // Previous class topic
  String expectedTopic;         // Expected topic for today
  int mood;                     // 1-5 mood scale
  String learnedToday;          // Learning reflection
  String feedback;              // Class feedback
  double latitude;              // GPS latitude
  double longitude;             // GPS longitude
  String qrCode;                // Scanned QR code value
  DateTime checkInTime;         // Pre-class timestamp
  DateTime finishTime;          // Post-class timestamp
}
```

---

## Usage Example

```dart
// Capture location
final locationService = LocationService();
final location = await locationService.getCurrentLocation();
print('Location: $location');

// Save attendance record to database
final databaseService = DatabaseService();
final record = AttendanceRecord(
  id: 'ATT-001',
  previousTopic: 'Dart Basics',
  expectedTopic: 'Flutter Widgets',
  mood: 4,
  learnedToday: 'Learned about Material Design',
  feedback: 'Great class!',
  latitude: 40.7128,
  longitude: -74.0060,
  qrCode: 'QR-12345',
  checkInTime: DateTime.now(),
  finishTime: DateTime.now(),
);
await databaseService.insertRecord(record);

// Retrieve all records
final records = await databaseService.getAllRecords();
print('Total records: ${records.length}');
```

---

## Troubleshooting

### Common Issues

**GPS Permission Denied**
- Android: Check manifest permissions in `android/app/src/main/AndroidManifest.xml`
- iOS: Update `ios/Runner/Info.plist` with location usage descriptions

**QR Scanner Not Working**
- Ensure camera permissions are granted
- Check mobile_scanner package compatibility with Flutter version
- Verify camera hardware support

**Database Not Persisting**
- Check file system permissions
- Verify sqflite version compatibility
- Clear app data and reinstall

**Firebase Deployment Failed**
- Run `firebase login` again
- Check project credentials
- Verify `build/web/` directory exists

---

## Future Enhancements

1. **Cloud Sync** - Firebase backend integration
2. **Analytics Dashboard** - Mood trends and attendance reports
3. **Offline Mode** - Sync queue when network returns
4. **Biometric Auth** - Fingerprint/face recognition
5. **Multi-language** - Localization support
6. **Geofencing** - Virtual classroom boundaries
7. **Notifications** - Reminders for check-in
8. **Export Reports** - PDF/Excel attendance summaries

---

## License

This project is open source and available for educational use.

---

## Support & Questions

For issues, questions, or suggestions:
- Check the PRD.md for detailed requirements
- Review console logs in Flutter DevTools
- Consult package documentation (geolocator, mobile_scanner, sqflite)

---

**Version:** 1.0  
**Last Updated:** March 13, 2026  
**Platform:** Flutter 3.0+ (iOS 11+, Android API 21+)
