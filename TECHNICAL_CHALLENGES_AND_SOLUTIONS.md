# RemoteWard Feedback Application — Technical Challenges and Solutions

This document records the implementation challenges encountered during development and the solutions used in the application.

## 1. Firebase and Google Sign-In configuration

**Challenge:** Configure Firebase Authentication for the Android application and integrate the Google Sign-In flow with the installed Google Sign-In package version.

**Solution:** A Firebase project and Android app registration were created using the package identifier `com.example.remoteward_feedback_app`. The Android Firebase configuration file was added, SHA fingerprints were registered, and the Google provider was enabled in Firebase Authentication. The app exchanges the Google account credentials for a Firebase credential and uses Firebase's authenticated session.

**Outcome:** Google authentication and session restoration were manually verified.

## 2. Keeping UI logic separate from application logic

**Challenge:** Form submission, validation, asynchronous operations, and navigation should not be tightly coupled to widget code.

**Solution:** `flutter_bloc` was used for feature state management. Events represent user actions, while states represent loading, success, and failure conditions. Repositories and services perform persistence and platform operations.

**Outcome:** The user-details, bug-description, and media-collection flows use explicit state transitions.

## 3. Relational local persistence

**Challenge:** A feedback submission can have multiple media attachments, and the submission and its attachment metadata should be stored consistently.

**Solution:** Drift and SQLite were used with separate owner, feedback-submission, and media-attachment tables. The database service saves a submission and its attachment metadata in a transaction. Foreign-key relationships connect attachments to submissions.

**Outcome:** Local database records were inspected during development, and feedback submissions and media metadata were verified.

## 4. Drift schema and SQL column naming

**Challenge:** A database constraint initially referenced Dart-style camelCase names while the generated SQLite columns used snake_case names. This caused a database creation failure.

**Solution:** The custom SQL constraints were updated to use the actual SQLite column names, including `media_type` and `file_size_bytes`. The Drift generated code was regenerated and the application rebuilt.

**Outcome:** Database initialization and persistence worked after the correction.

## 5. Device information plugin initialization

**Challenge:** A `MissingPluginException` occurred when device information was requested on the Android device.

**Solution:** Flutter dependencies and native plugin registration were refreshed by running the Flutter clean, dependency retrieval, and app rebuild workflow.

**Outcome:** Device information retrieval subsequently worked on the connected Android device.

## 6. Persisting selected media

**Challenge:** Media picker results may refer to temporary or externally managed files. Keeping only those paths could make attachments unavailable later.

**Solution:** Selected images and videos are copied into an application-controlled directory under the app's documents storage. The database stores the copied file path and attachment metadata.

**Outcome:** Media files remained available in app storage and their metadata was associated with feedback submissions.

## 7. Android Downloads export

**Challenge:** Saving files to a user-visible Downloads location requires handling Android's storage model rather than assuming an unrestricted filesystem path.

**Solution:** A method channel was added in the Android activity. The native implementation uses Android MediaStore to create CSV and media entries in `Download/RemoteWard` and `Download/RemoteWard/Media`. The Dart export service sends file names and bytes through the channel.

**Outcome:** CSV files and media files were manually verified in the Android Downloads interface.

## 8. Device authentication before export

**Challenge:** Exported feedback may contain user details and diagnostic information, so exporting should require an additional local authentication step.

**Solution:** `local_auth` is wrapped by `DeviceAuthService`. The export workflow requests device authentication before reading and exporting the owner's feedback. A cancelled authentication stops the export.

**Outcome:** Fingerprint or device credential authentication was manually exercised on the Android device.

## 9. Keeping CSV media references useful

**Challenge:** A CSV containing app-private media paths would not point to the separately exported files.

**Solution:** Media export is performed before CSV generation. `FeedbackMediaExportService` returns a mapping from original app-private paths to exported Downloads paths. `FeedbackCsvExportService` uses this mapping when constructing the media details column.

**Outcome:** The CSV media references were manually checked against the exported media filenames and locations.

## 10. CSV encoding and compatibility

**Challenge:** CSV data can contain commas, quotes, line breaks, and non-ASCII text. Spreadsheet applications can also interpret UTF-8 incorrectly if a byte-order mark is absent.

**Solution:** The `csv` package is used to encode rows, and the export service prefixes the encoded CSV with a UTF-8 BOM.

**Outcome:** CSV generation and opening the exported file were manually verified.

## 11. Dependency wiring

**Challenge:** Export functionality spans authentication, database access, local authentication, media copying, CSV generation, and Android file saving.

**Solution:** Responsibilities were separated into services and registered through `get_it`. `FeedbackExportService` coordinates the workflow while the underlying services handle individual tasks.

**Outcome:** The export action is invoked from the User Details screen through the registered workflow service.

## 12. Validation performed during development

The following workflows were manually exercised during implementation:

- Google sign-in and session restoration.
- Saving user details.
- Navigating from User Details to Bug Description.
- Navigating from Bug Description to Media Collection.
- Selecting media and submitting feedback.
- Persisting feedback and media metadata in SQLite.
- Thank You screen and automatic return to User Details.
- Exporting feedback after local device authentication.
- Saving CSV and media files to Downloads.
- Matching CSV media references to exported media files.

Automated unit, BLoC, and integration test coverage should be added as a separate quality-improvement task; this document does not claim that those tests have been completed.
