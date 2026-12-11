# BarangayLink Flutter starter project

This is a starter implementation for the BarangayLink proposal: resident registration/login, complaint submission and GPS coordinates, live report lists, admin status updates, and resident replies.

## 1. Requirements
- Flutter SDK and Dart
- Android Studio / VS Code
- Firebase project
- Firebase CLI and FlutterFire CLI

## 2. Configure Firebase
From this folder:

```bash
npm install -g firebase-tools
firebase login
dart pub global activate flutterfire_cli
flutter pub get
flutterfire configure
```

Choose Android and iOS (and Web only if you need it). This generates `lib/firebase_options.dart`; do not create that file manually.

In Firebase Console:
1. Create/choose a Firebase project.
2. Enable Authentication > Email/Password.
3. Create a Cloud Firestore database.
4. Enable Firebase Storage.
5. Publish the supplied `firestore.rules` and `storage.rules` in their respective Rules tabs.

## 3. Add an administrator
Register a normal account in the app. In Firebase Console > Firestore Database > `users` > that user's document, change `role` from `resident` to `admin`. Do not add a public admin registration option. Keep admin role changes restricted to trusted project owners.

## 4. Platform permissions
For Android, add these inside the `<manifest>` element in `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

For iOS, add these keys and descriptions inside the top-level `<dict>` in `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<key>NSLocationWhenInUseUsageDescription</key>
<string>BarangayLink uses your location to identify where a concern happened.</string>
```

## 5. Run

```bash
flutter run
```

## Included functionality
- Resident registration and login
- Role-based routing (resident/admin)
- Create report with category, description, address and GPS coordinates
- Store reports in Cloud Firestore
- Resident live report history and admin live report list
- Admin status changes: Pending, Ongoing, Done
- Admin reply displayed in resident report details

## Important remaining production work
- Configure Firebase Cloud Messaging and a trusted server/Cloud Function to send push notifications. Never send privileged push notifications directly from an untrusted client.
- Add an announcements collection and admin announcement management screen if required by your final scope.
- Test Firestore indexes; Firestore may prompt you to create a composite index for resident report queries.
- Add stronger validation, privacy/consent notices, abuse reporting, rate limiting, and deployment testing.
- Review rules with the Firebase Emulator Suite before real deployment.

This is a working starter codebase, not a deployed or security-audited production system.
