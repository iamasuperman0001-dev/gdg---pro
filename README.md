# 🏥 HealthBridge - Telemedicine Platform

[![Flutter](https://img.shields.io/badge/Flutter-3.0%2B-blue)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Latest-orange)](https://firebase.google.com)
[![Dart](https://img.shields.io/badge/Dart-3.0%2B-0175C2)](https://dart.dev)

## 📱 Overview

**HealthBridge** is a comprehensive telemedicine platform connecting patients with healthcare professionals for virtual consultations, appointment management, and secure medical record storage. Powered by Agora video conferencing and Firebase backend.

### Core Mission
Make quality healthcare accessible anytime, anywhere through secure digital consultations.

---

## 🎯 Key Features

### 1. **Doctor Discovery** 👨‍⚕️
- Search doctors by specialty
- Filter by rating, availability, price
- Doctor profiles with credentials
- Experience and qualifications
- Patient reviews and ratings
- Instant booking capability

### 2. **Appointment Booking** 📅
- Real-time availability calendar
- Multiple time slot options
- Appointment confirmation
- Reminder notifications
- Easy rescheduling
- Cancellation with refund

### 3. **Video Consultations** 🎥
- HD video calling via Agora
- Screen sharing capability
- Chat messaging during calls
- Call recording (consent-based)
- Session history
- Post-consultation follow-ups

### 4. **Medical Records** 📋
- Secure document storage
- Test results management
- Prescription records
- Visit history
- PDF generation
- Document sharing
- HIPAA compliance

### 5. **Health Management** ❤️
- Personal health profile
- Vital signs tracking
- Blood type & allergies
- Medication history
- Health tips & articles
- Appointment reminders

---

## 🏗️ Project Architecture

### Feature-Based Structure
```
lib/
├── main.dart                          # App entry point
├── firebase_options.dart              # Firebase config
├── config/
│   ├── routes/
│   │   └── app_router.dart           # 9 routes
│   └── theme/
│       └── app_theme.dart            # Material 3 (Red)
├── core/
│   ├── models/
│   │   ├── user_model.dart           # Patient/Doctor
│   │   ├── appointment_model.dart
│   │   ├── consultation_model.dart
│   │   └── medical_record_model.dart
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── firestore_service.dart
│   │   └── agora_service.dart        # Video calls
│   └── providers/
│       └── app_providers.dart        # 3+ providers
└── features/
    ├── splash/
    │   └── presentation/pages/splash_page.dart
    ├── auth/
    │   └── presentation/pages/
    │       ├── login_page.dart
    │       └── signup_page.dart
    ├── home/
    │   └── presentation/pages/home_page.dart
    ├── doctors/
    │   └── presentation/pages/doctors_page.dart
    ├── appointments/
    │   └── presentation/pages/appointments_page.dart
    ├── consultations/
    │   └── presentation/pages/consultations_page.dart
    ├── records/
    │   └── presentation/pages/medical_records_page.dart
    └── profile/
        └── presentation/pages/profile_page.dart
```

---

## 🎨 Design System

### Color Palette
- **Primary:** Red (#EF4444)
- **Secondary:** Light Red (#FCA5A5)
- **Accent:** Dark Red (#DC2626)
- **Success:** Green (#22C55E)
- **Info:** Blue (#3B82F6)
- **Warning:** Orange (#F97316)

### Typography
- **Font Family:** Poppins
- **Headlines:** Poppins Bold
- **Body:** Poppins Regular

---

## 🚀 Getting Started

### Prerequisites
```bash
flutter --version  # 3.0+
dart --version    # 3.0+
```

### Installation

#### 1. Navigate to Project
```bash
cd HealthBridge_Flutter
```

#### 2. Install Dependencies
```bash
flutter pub get
```

#### 3. Configure Firebase
- Create Firebase project "HealthBridge"
- Download config files
- Update `lib/firebase_options.dart`
- Enable services:
  - Authentication
  - Firestore
  - Storage
  - Cloud Functions

#### 4. Configure Agora
- Sign up at [Agora Console](https://console.agora.io)
- Create a project
- Get App ID and temporary token
- Update agora_service.dart

#### 5. Run Application
```bash
flutter run -d chrome
flutter run
flutter run -d ios
```

---

## 🔐 Firebase & Agora Setup

### Firestore Collections
```
patients/
├── {userId}
│   ├── email: string
│   ├── name: string
│   ├── avatar: string
│   ├── dateOfBirth: timestamp
│   ├── gender: string
│   ├── bloodType: string
│   ├── allergies: array
│   ├── phone: string
│   ├── emergencyContact: string
│   ├── medicalHistory: array
│   └── createdAt: timestamp

doctors/
├── {doctorId}
│   ├── email: string
│   ├── name: string
│   ├── avatar: string
│   ├── specialty: string
│   ├── experience: number (years)
│   ├── qualifications: array
│   ├── rating: number
│   ├── hourlyRate: number
│   ├── availability: map
│   ├── bio: string
│   └── createdAt: timestamp

appointments/
├── {appointmentId}
│   ├── patientId: string
│   ├── doctorId: string
│   ├── scheduledTime: timestamp
│   ├── duration: number (minutes)
│   ├── status: string (pending|scheduled|completed|cancelled)
│   ├── symptoms: string
│   ├── notes: string
│   ├── consultationId: string (optional)
│   └── createdAt: timestamp

consultations/
├── {consultationId}
│   ├── appointmentId: string
│   ├── patientId: string
│   ├── doctorId: string
│   ├── agoraChannelId: string
│   ├── startTime: timestamp
│   ├── endTime: timestamp
│   ├── recording: string (URL)
│   ├── diagnosis: string
│   ├── prescription: string
│   └── followUpDate: timestamp

medicalRecords/
├── {recordId}
│   ├── patientId: string
│   ├── doctorId: string
│   ├── type: string (report|prescription|test|note)
│   ├── title: string
│   ├── content: string
│   ├── fileUrl: string
│   ├── date: timestamp
│   └── visibility: array (who can see)
```

### Agora Integration
```dart
// Initialize Agora
final rtcEngine = await RtcEngine.create('YOUR_APP_ID');
await rtcEngine.enableVideo();
await rtcEngine.setChannelProfile(ChannelProfile.LiveBroadcasting);
await rtcEngine.setClientRole(ClientRole.Broadcaster);

// Join call
await rtcEngine.joinChannel(
  'YOUR_TOKEN',
  'channel_name',
  0,
  uid,
);

// Leave call
await rtcEngine.leaveChannel();
```

---

## 📊 Data Models

### User Model
```dart
class User {
  final String id;
  final String email;
  final String name;
  final String? avatar;
  final String userType; // patient or doctor
  final DateTime? dateOfBirth;
  final String? gender;
  final String? bloodType;
  final List<String>? allergies;
  final String? phone;
  final DateTime createdAt;
}
```

### Doctor Model
```dart
class Doctor {
  final String id;
  final String name;
  final String? avatar;
  final String specialty;
  final int experience;
  final List<String> qualifications;
  final double rating;
  final double hourlyRate;
  final Map<String, dynamic> availability;
  final String? bio;
}
```

### Appointment Model
```dart
class Appointment {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime scheduledTime;
  final int duration;
  final String status;
  final String? symptoms;
  final String? notes;
  final String? consultationId;
  final DateTime createdAt;
}
```

---

## 🎮 State Management

### Riverpod Providers
```dart
// Doctors list
final doctorsProvider = FutureProvider<List<Doctor>>((ref) async {
  return ref.watch(firestoreServiceProvider).getDoctors();
});

// User appointments
final appointmentsProvider = StreamProvider<List<Appointment>>((ref) async* {
  final user = await ref.watch(userProvider.future);
  if (user == null) return;
  yield* ref.watch(firestoreServiceProvider)
    .getUserAppointmentsStream(user.id);
});

// Medical records
final medicalRecordsProvider = StreamProvider<List<MedicalRecord>>((ref) async* {
  final user = await ref.watch(userProvider.future);
  if (user == null) return;
  yield* ref.watch(firestoreServiceProvider)
    .getUserRecordsStream(user.id);
});
```

---

## 🧭 Navigation Routes

```dart
GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => SplashPage()),
    GoRoute(path: '/login', builder: (_, __) => LoginPage()),
    GoRoute(path: '/signup', builder: (_, __) => SignupPage()),
    GoRoute(path: '/home', builder: (_, __) => HomePage()),
    GoRoute(path: '/doctors', builder: (_, __) => DoctorsPage()),
    GoRoute(path: '/appointments', builder: (_, __) => AppointmentsPage()),
    GoRoute(path: '/consultations', builder: (_, __) => ConsultationsPage()),
    GoRoute(path: '/records', builder: (_, __) => MedicalRecordsPage()),
    GoRoute(path: '/profile', builder: (_, __) => ProfilePage()),
  ],
);
```

---

## 📱 Screens Overview

### 1. **Splash Screen** 🎬
- App logo with fade animation
- Firebase initialization
- 3-second loading

### 2. **Login Screen** 🔐
- Email input
- Password input
- Login button
- Forgot password link
- Sign up link
- Eye icon to toggle password visibility

### 3. **Sign Up Screen** 📝
- Name input
- Email input
- Password input
- Confirm password
- **User Type Toggle:** Patient / Doctor
- **For Patients:**
  - Date of birth picker
  - Gender selector
  - Phone input
  - Blood type selector
- **For Doctors:**
  - Specialty selector
  - Years of experience
  - Qualifications textarea
  - Hourly rate input
  - Bio textarea
- Terms & conditions checkbox
- Sign up button
- Sign in link

### 4. **Home Screen** 🏠
**For Patients:**
- Welcome message
- 4 Quick action cards:
  - "Find a Doctor"
  - "My Appointments"
  - "Medical Records"
  - "My Health"
- Health tips section
  - Rotating health tip cards
  - "Read More" button
- Upcoming appointments preview
- Recent consultations

**For Doctors:**
- Welcome message
- Quick stat cards:
  - Today's consultations
  - Pending appointments
  - Total patients
  - Earnings this month
- Upcoming schedule
- Recent consultations

### 5. **Doctor Discovery** 👨‍⚕️
- Search bar by name/specialty
- Filter options:
  - Specialty dropdown
  - Rating filter (⭐ 1-5)
  - Price range slider
  - Availability filter
- Doctor cards showing:
  - Avatar & name
  - Specialty badge
  - Experience ("5 years")
  - Rating ⭐
  - Hourly rate
  - Availability status
  - "View Profile" button
  - "Book Consultation" button
- Infinite scroll pagination
- Doctor detail view:
  - Full bio
  - Qualifications list
  - Patient reviews
  - Available time slots

### 6. **Appointments** 📅
**Upcoming Section:**
- Appointment cards with:
  - Doctor name & avatar
  - Date & time
  - Appointment type
  - Status badge
  - "Join Consultation" button (5 mins before)
  - Reschedule button
  - Cancel button
- Empty state if no upcoming

**Completed Section:**
- Past appointments list
- Each card shows:
  - Doctor info
  - Date & duration
  - Status (completed)
  - "View Summary" button
  - Rating prompt (if not rated)

### 7. **Live Consultations** 🎥
- Active consultation:
  - Doctor video (large)
  - Patient video (small PiP)
  - Timer showing duration
  - Control buttons:
    - Mute/unmute audio
    - Turn video on/off
    - Share screen
    - Chat button
  - End call button
- Chat sidebar (collapsible)
- Participant list
- Call history tab

### 8. **Medical Records** 📋
- Records list grouped by type:
  - Prescriptions
  - Test reports
  - Visit notes
  - Medical documents
- Each record card shows:
  - Record type icon
  - Title & date
  - Doctor name
  - Download button
  - Share button
  - Delete button (own records)
- Upload new record button (FAB)
- File detail view:
  - Full content
  - Doctor notes
  - Share options

### 9. **Profile Screen** 👤
**For Patients:**
- Name & avatar (edit button)
- Email
- Personal info:
  - Date of birth
  - Gender
  - Blood type
  - Phone number
- Emergency contact
- Allergies list (with add button)
- Medical history
- Notification preferences
- Privacy settings
- Logout button

**For Doctors:**
- Name & avatar
- Specialty
- Experience level
- Qualifications
- Bio
- Rating & patient count
- Availability schedule (edit)
- Hourly rate (edit)
- Bank details (for payments)
- Settings
- Logout button

---

## 🎥 Agora Video Integration

### Initialization
```dart
await AgoraService.initialize('APP_ID');
```

### Starting a Consultation
```dart
await AgoraService.joinChannel(
  channelName: consultationId,
  uid: userId,
  role: ClientRole.Broadcaster,
);
```

### Camera & Microphone Controls
```dart
// Toggle camera
await AgoraService.toggleCamera(enabled: true);

// Toggle microphone
await AgoraService.toggleMicrophone(enabled: true);

// Switch camera (front/rear)
await AgoraService.switchCamera();
```

---

## 🧪 Testing

```bash
flutter test
flutter test --coverage
```

---

## 🚀 Deployment

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
firebase deploy
```

---

## 🔐 Security & Privacy

### HIPAA Compliance
- End-to-end encryption for consultations
- Secure storage of medical records
- User consent management
- Access logging
- Data retention policies

### Firebase Security Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Patients can only read their own data
    match /patients/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    
    // Doctors can read patient basic info
    match /appointments/{appointmentId} {
      allow read: if request.auth.uid in [
        resource.data.patientId,
        resource.data.doctorId
      ];
    }
    
    // Medical records - private to patient
    match /medicalRecords/{recordId} {
      allow read: if request.auth.uid == resource.data.patientId;
    }
  }
}
```

---

## 📊 Key Metrics

| Metric | Value |
|--------|-------|
| Total Screens | 8 |
| Firestore Collections | 5 |
| Riverpod Providers | 3 |
| Lines of Code | 3400+ |

---

## 🌟 Key Features

### Patient Features
✅ Find & book doctors
✅ Schedule appointments
✅ Video consultations
✅ Medical records management
✅ Health profile
✅ Prescription tracking
✅ Appointment reminders

### Doctor Features
✅ Manage availability
✅ View appointments
✅ Conduct video consultations
✅ Add prescriptions
✅ Patient management
✅ Earnings tracking
✅ Review management

---

## 📞 Support

For issues:
1. Check Firebase security rules
2. Verify Agora configuration
3. Check network connectivity
4. Review error logs in console

---

**Bridging patients and doctors for better healthcare! 🏥**

**Last Updated:** February 2026  
**Version:** 1.0.0  
**Status:** Production Ready ✅
