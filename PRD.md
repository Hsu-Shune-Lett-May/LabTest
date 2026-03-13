# Product Requirement Document
## Smart Class Check-in & Learning Reflection

**Document Version:** 1.0  
**Last Updated:** March 13, 2026  
**Platform:** iOS/Android (Flutter)

---

## Problem Statement

Educational institutions struggle to efficiently capture student attendance while simultaneously gathering meaningful learning data. Current attendance systems lack integration with student reflection, making it difficult to correlate attendance patterns with learning outcomes. Students have no structured opportunity to reflect on their learning during the class lifecycle, leading to:

- Inaccurate or manual attendance tracking
- Missed insights into student learning progress
- Lack of accountability and student engagement data
- Inability to track location-based class sessions
- No mechanism to capture student mood/emotional state during learning

**Solution:** A comprehensive mobile app that combines GPS-verified check-in with pre/post-class learning reflection, QR code verification, and mood tracking.

---

## Target Users

1. **Students** (Primary Users)
   - Ages 14+
   - Attending educational institutions with mobile access
   - Willing to engage in reflection activities

2. **Educators** (Secondary Users)
   - Classroom instructors managing attendance
   - University/school administrators tracking compliance
   - Learning analytics coordinators analyzing student data

3. **Institution Administrators**
   - Academic directors requiring attendance reports
   - Quality assurance teams monitoring engagement metrics

---

## Feature List

### Home Screen
- Welcome interface with clear navigation
- Two main actions: Check-in Before Class & Finish Class After Session
- Clean Material Design UI

### Check-in Before Class (Pre-Class)
- **Learning Expectations Capture**
  - Previous class topic (text input)
  - Expected topic today (text input)
  - Mood selection (5-point scale with emojis: 😡 to 😄)
  
- **Location & Verification**
  - GPS location capture with latitude/longitude
  - QR code scanning for attendance verification
  - Timestamp recording (automatic)

- **Data Submission**
  - Form validation and error handling
  - Success confirmation dialog
  - Console logging for debugging

### Finish Class After Session (Post-Class)
- **Learning Reflection Capture**
  - What I Learned Today (text area)
  - Feedback About the Class (text area)
  
- **Location & Verification (Repeat)**
  - GPS location capture at session end
  - QR code scan for exit verification
  - Timestamp recording

- **Data Storage**
  - Submit and save to local SQLite database
  - Success confirmation and home navigation

### QR Scanner Screen
- Real-time QR code detection using device camera
- Visual scan frame overlay with instructions
- Torch/flashlight toggle capability
- Scanned value confirmation before acceptance
- Ability to scan multiple codes with "Scan Again" option

---

## User Flow

```
Home Screen
    ↓
[Check-in Before Class] ──→ Check-in Screen
    │                              ↓
    │                    Enter Learning Expectations
    │                              ↓
    │                    Capture GPS Location
    │                              ↓
    │                    Scan QR Code
    │                              ↓
    │                    Submit & Save to Database
    │
[Finish Class After Session] ──→ Finish Class Screen
                                   ↓
                          Enter Learning Reflection
                                   ↓
                          Capture GPS Location
                                   ↓
                          Scan QR Code
                                   ↓
                          Submit & Save to Database
                                   ↓
                          Return to Home
```

---

## Data Fields

### AttendanceRecord (Core Data Structure)

| Field | Type | Description |
|-------|------|-------------|
| `id` | String | Unique record identifier (UUID) |
| `previousTopic` | String | Topic discussed in previous class |
| `expectedTopic` | String | Topic expected to be covered today |
| `mood` | Integer (1-5) | Student's mood rating (1=Very negative, 5=Very positive) |
| `learnedToday` | String | Text reflection on learning outcomes |
| `feedback` | String | Student feedback about the class |
| `latitude` | Double | GPS latitude coordinate |
| `longitude` | Double | GPS longitude coordinate |
| `qrCode` | String | Scanned QR code value/token |
| `checkInTime` | DateTime | Timestamp of pre-class check-in |
| `finishTime` | DateTime | Timestamp of post-class submission |

**Database Table:** `attendance_records` (SQLite)

---

## Technology Stack

### Frontend
- **Framework:** Flutter 3.0+
- **Language:** Dart
- **UI Library:** Material Design 3

### Backend/Services
- **Local Database:** SQLite (sqflite package)
- **GPS Services:** Geolocator 9.0+
- **QR Scanning:** mobile_scanner 3.5+
- **Date/Time:** intl 0.19+
- **Logging:** Dart developer package

### Platform Support
- **iOS:** 11.0+
- **Android:** API Level 21+
- **Development:** VS Code/Android Studio

### Architecture
- **Pattern:** Singleton services (GPS, Database)
- **State Management:** StatefulWidget with setState
- **Navigation:** Flutter Navigator.push()
- **Data Persistence:** SQLite local database

---

## Success Metrics

- User completion rate for check-in/reflection (Target: >95%)
- Average session duration (Target: 2-3 minutes)
- GPS accuracy within 50 meters
- QR scan success rate (Target: >98%)
- Zero data loss incidents
- Supporting 100+ concurrent users per institution

---

## Future Enhancements

1. Backend server integration for cloud sync
2. Attendance report generation (PDF/Excel)
3. Mood analytics dashboard for educators
4. Biometric authentication (fingerprint/face ID)
5. Multi-language support
6. Geofencing for classroom boundaries
7. Real-time attendance statistics
8. Deep learning analytics on reflection text
9. Push notifications for reminders
10. Offline mode with sync queue
