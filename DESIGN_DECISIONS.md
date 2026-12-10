# RemoteWard Feedback Application — Design Decisions

## 1. Overview

RemoteWard Feedback is an Android-first Flutter application for collecting structured bug reports from an authenticated device owner. A feedback entry contains user details, a bug description, device information, and optional image or video attachments. Entries are stored locally and can be exported as a CSV file after device authentication.

The implementation is designed around local-first persistence, clear separation of responsibilities, and an architecture that can be extended later.

## 2. Platform and technology choices

| Area | Decision | Rationale |
|---|---|---|
| Client | Flutter and Dart | A single codebase supports the Android deliverable and leaves room for future iOS support. |
| Authentication | Firebase Authentication with Google Sign-In | Provides a familiar sign-in flow and a persistent authenticated session without building a custom authentication backend. |
| State management | `flutter_bloc` | Keeps UI rendering separate from application state and business logic, and makes state transitions explicit. |
| Local database | Drift with SQLite | Provides relational local persistence, typed queries, schema management, and transactions. |
| Dependency injection | `get_it` | Centralizes construction and wiring of services, repositories, and BLoCs. |
| Media selection | `image_picker` | Supports selecting images and videos from the device gallery. |
| Device details | `device_info_plus` | Captures platform and device information alongside each feedback submission. |
| Export format | CSV | Produces a portable, spreadsheet-friendly record of feedback submissions. |
| Device authentication | `local_auth` | Requires local device authentication before exporting feedback. |
| Android file export | MediaStore through a platform channel | Saves exported CSV and media into user-accessible Downloads locations using Android's scoped-storage model. |

## 3. Architecture decisions

### Feature-oriented organization

The application separates features and shared infrastructure. Feature code is organized into domain, data, and presentation responsibilities where applicable.

- **Presentation:** screens, BLoCs, events, and states.
- **Domain:** entities, repository contracts, and use cases.
- **Data:** repository implementations and integrations with persistence or platform services.
- **Core:** shared database, device, export, and security services.
- **Dependency injection:** registrations are centralized in `lib/di/injection_container.dart`.

This structure reduces coupling between widgets and infrastructure and makes individual responsibilities easier to change.

### BLoC state management

BLoC is used to make asynchronous operations explicit, including loading saved details, validating and submitting forms, selecting media, and saving feedback. Widgets respond to state changes rather than owning persistence and workflow logic.

### Local-first persistence

Feedback submissions and their media metadata are stored in SQLite. The database uses separate owner, submission, and media-attachment tables. Media files themselves are copied into app-controlled storage; SQLite stores their metadata and local paths.

The submission service uses a database transaction to save a submission and its attachment records together, preventing partially written relational records if the operation fails.

### Owner-scoped records

Submissions are associated with the authenticated Firebase user's UID. Repository and export operations check the current authenticated user and use that UID to scope data access. This is intended to prevent one signed-in account from exporting another account's records.

### Media storage

Selected media is copied into the application's private documents directory instead of relying on temporary picker paths. This gives the application a stable location for media referenced by local database records.

For export, media is copied to `Downloads/RemoteWard/Media`, and the CSV refers to the exported paths. The CSV is saved under `Downloads/RemoteWard`.

### Export workflow

The export flow is separated into focused services:

1. `DeviceAuthService` requests device authentication.
2. `FeedbackMediaExportService` copies the owner's media attachments to Downloads.
3. `FeedbackCsvExportService` reads the owner's submissions and generates CSV data.
4. `DownloadsExportService` communicates with Android MediaStore through a platform channel.
5. `FeedbackExportService` coordinates the overall workflow.

The order matters: media is exported before CSV generation so the CSV can contain the exported media locations.

## 4. Data model decisions

The local database contains three main tables:

- **DeviceOwners:** stores owner identity and user details such as email, display name, and contact number.
- **FeedbackSubmissions:** stores the owner reference, submitted user details, bug description, device information, and submission timestamp.
- **MediaAttachments:** stores the submission reference, file name, app-local path, media type, file size, and creation timestamp.

Media attachments reference their feedback submission. Deleting a submission cascades to its attachment metadata. The actual files are stored separately in app-controlled storage.

## 5. Authentication and privacy decisions

- Google Sign-In is used to establish the Firebase-authenticated user.
- The authenticated UID is used as the owner identifier.
- Export requires local device authentication, allowing biometric authentication or the device credential fallback supported by the configured `local_auth` flow.
- Media is kept in app-private storage until explicitly exported.
- Exported files are placed in a user-accessible Downloads directory.

The local device-authentication step is an additional export safeguard; it does not replace Firebase account authentication.

## 6. Platform scope

The current platform-specific export implementation uses Android MediaStore and the Android `MainActivity` method channel. The application is Android-first. Although Flutter and much of the application architecture are portable, an equivalent iOS export implementation and platform-specific authentication validation would be required before claiming full iOS support.

## 7. Trade-offs

- **Local database instead of a backend:** supports the assignment's local-persistence requirement and avoids introducing unnecessary server infrastructure. It also means data is not automatically synchronized across devices.
- **CSV instead of a remote reporting service:** keeps export simple and portable, but CSV is not designed to package binary media. Media is therefore exported separately and referenced by path.
- **Platform channel for MediaStore:** provides direct control over Android Downloads placement, but introduces Android-specific native code that needs platform-level build and device validation.
