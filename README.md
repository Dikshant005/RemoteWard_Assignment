# RemoteWard Feedback Application

A Flutter application for collecting structured bug reports with user details, device information, and optional image or video attachments. Feedback is stored locally using SQLite and can be exported as a CSV file after device authentication.

## Features

- Google Sign-In using Firebase Authentication.
- User details collection: name, email, and contact number.
- Bug or issue description capture.
- Image and video selection from the device gallery.
- Copies selected media into app-controlled storage.
- Captures Android device information with each submission.
- Local relational persistence using Drift and SQLite.
- BLoC-based state management.
- Dependency injection using `get_it`.
- Device authentication before exporting feedback.
- CSV export to `Downloads/RemoteWard`.
- Media export to `Downloads/RemoteWard/Media`.
- CSV media references point to the exported media files.

## Application flow

1. Sign in with Google.
2. Enter or review user details.
3. Describe the bug or issue.
4. Optionally attach images or videos.
5. Submit the feedback.
6. View the Thank You screen.
7. The application returns to User Details for the next entry.
8. Export feedback from User Details after fingerprint or device credential authentication.

## Technology stack

| Technology | Purpose |
|---|---|
| Flutter / Dart | Cross-platform application framework |
| Firebase Authentication | Google-based user authentication |
| `google_sign_in` | Google account sign-in |
| `flutter_bloc` | State management |
| Drift / SQLite | Local relational database |
| `get_it` | Dependency injection |
| `image_picker` | Image and video selection |
| `device_info_plus` | Device information |
| `local_auth` | Local device authentication before export |
| `csv` | CSV generation |
| Android MediaStore | Saving exports to Downloads |

## Architecture

The project follows a feature-oriented structure with separation between presentation, domain, data, and shared infrastructure.

```text
lib/
├── app/
│   ├── router/
│   └── theme/
├── core/
│   ├── constants/
│   ├── database/
│   │   └── tables/
│   ├── device/
│   ├── errors/
│   ├── export/
│   └── security/
├── di/
└── features/
    ├── auth/
    ├── user_details/
    ├── bug_description/
    ├── media_collection/
    └── thank_you/
```

The exact contents may evolve as the application develops. Shared services are registered in `lib/di/injection_container.dart`.

## Requirements

- Flutter SDK compatible with the project's installed dependencies.
- Dart SDK compatible with the Flutter SDK.
- Android development toolchain and Android SDK.
- A Firebase project with Firebase Authentication enabled.
- Google sign-in provider enabled in Firebase Authentication.
- An Android Firebase app registered with the same application ID as the project.

The Android MediaStore export implementation currently targets Android 10 (API 29) or later.

## Firebase setup

1. Create or select a Firebase project.
2. Add an Android app using the package identifier:

   `com.example.remoteward_feedback_app`

3. Register the SHA-1 and SHA-256 signing certificate fingerprints required by your Firebase/Google Sign-In configuration.
4. Enable the Google provider under Firebase Authentication.
5. Download the Android `google-services.json` file.
6. Place it at:

   `android/app/google-services.json`

7. Confirm the Android Gradle configuration includes the Google Services plugin as required by the FlutterFire/Firebase setup used in this repository.

Do not commit private service credentials or signing keys. Review Firebase project security settings before sharing the repository.

## Getting started

Clone the repository:

```bash
git clone https://github.com/Dikshant005/RemoteWard_Assignment.git
cd remoteward_feedback_app
```

Install dependencies:

```bash
flutter pub get
```

Generate Drift code if generated files need to be rebuilt:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Check formatting and static analysis:

```bash
dart format .
flutter analyze
```

Run on a connected Android device or emulator:

```bash
flutter run
```

Build a debug APK:

```bash
flutter build apk --debug
```

## Local data and exported files

The application stores its SQLite database and copied media in app-controlled storage.

The database contains:
- Device owner records.
- Feedback submission records.
- Media attachment metadata.

The media binaries are stored separately from SQLite. On Android, the export workflow creates:

```text
Downloads/
└── RemoteWard/
    ├── RemoteWard_Feedback_<timestamp>.csv
    └── Media/
        ├── <image-or-video-file>
        └── ...
```

The CSV includes submission details and references to the exported media paths. Export requires the currently authenticated Firebase account and successful local device authentication.

## Privacy and security notes

- Feedback records are scoped to the authenticated Firebase UID in application services.
- Local device authentication is required before export.
- Media is copied to app-private storage when selected.
- Exported files are placed in user-accessible Downloads storage.
- The CSV and exported media may contain personal or diagnostic information. Handle and share them carefully.
- The current implementation is local-first; it does not provide cloud synchronization of feedback submissions.

## Documentation

Additional project documents:

- [Design Decisions](DESIGN_DECISIONS.md)
- [Technical Challenges and Solutions](TECHNICAL_CHALLENGES_AND_SOLUTIONS.md)
- [Future Improvements](FUTURE_IMPROVEMENTS.md)

## Testing status

The primary application flows have been manually exercised during development, including authentication, feedback submission, local persistence, media selection, and CSV/media export on Android.

Automated unit, BLoC, and integration tests are not represented as completed in this repository unless and until they are added and run.

## Platform scope

The current deliverable is Android-first. Flutter provides a path to broader platform support, but the Downloads export implementation uses Android MediaStore and requires a separate iOS implementation before iOS can be considered supported.

## License

Add the license required by the project owner or assignment before making the repository public.
