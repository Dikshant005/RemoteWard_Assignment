# RemoteWard Feedback Application — Future Improvements

The current application provides an Android-first, local-first feedback collection workflow. The following improvements could strengthen reliability, usability, maintainability, and future scalability.

## 1. Automated test coverage

- Add unit tests for validation, CSV generation, media MIME-type mapping, and export workflow behavior.
- Add BLoC tests for loading, success, failure, and cancellation states.
- Add repository tests using an isolated test database.
- Add integration tests for the complete sign-in-to-feedback and export journeys.
- Add tests for account switching and owner-data isolation.

## 2. More resilient media export

- Detect missing or unreadable source files before starting the export.
- Define whether an export should stop or continue when one attachment fails.
- Avoid creating duplicate media files on repeated exports, for example by tracking export metadata or using deterministic conflict handling.
- Report partial export results clearly.
- Add configurable file-size limits and clearer handling for low storage.
- Consider an optional ZIP package containing the CSV and media files for easier sharing.

## 3. Stronger export data handling

- Handle the no-submission case with a clear message rather than creating a header-only export without explanation.
- Include stable submission identifiers in the CSV to make records easier to reconcile.
- Consider storing exported media identifiers or content URIs rather than relying only on display paths.
- Validate CSV output with spreadsheet applications and a range of special characters.
- Provide a clear export summary showing the number of submissions and attachments exported.

## 4. Account lifecycle and data isolation

- Define an explicit policy for what happens to locally stored data when the Google account changes or signs out.
- Keep owner-scoped data separated and verify access checks across all read and export paths.
- Provide a deliberate local-data retention or deletion option.
- Consider encrypting sensitive local database fields or using an encrypted database if the threat model requires it.
- Add a clear privacy notice explaining what is stored locally and what is written to Downloads.

## 5. Backup and synchronization

- Add optional encrypted backup and restore.
- If product requirements later require multi-device access, introduce a backend API and authenticated synchronization.
- Define conflict resolution and retry behavior before enabling synchronization.
- Keep offline submission available and synchronize queued records when connectivity returns.

## 6. User experience improvements

- Add progress indicators for large media copies and exports.
- Show attachment previews, file sizes, and clearer upload/export status.
- Add confirmation before deleting selected media or locally stored submissions.
- Improve accessibility with semantic labels, scalable text, and sufficient contrast.
- Review layouts on different Android screen sizes and orientations.
- Add localization if the application is intended for a wider user base.

## 7. Platform expansion

- Implement an iOS-specific export destination and file-sharing workflow.
- Verify local authentication behavior and fallback options separately on iOS.
- Keep platform-specific file operations behind service interfaces so the feature layer remains portable.

## 8. Operational and maintenance improvements

- Add structured, privacy-conscious diagnostic logging.
- Avoid logging personal details, feedback descriptions, authentication tokens, or private file contents.
- Document database migration procedures and test upgrades from previous schema versions.
- Add CI checks for formatting, static analysis, builds, and automated tests.
- Pin and periodically review dependency versions.
- Establish a clear data-retention policy for feedback and exported files.

## 9. Suggested prioritization

**Near term**
1. Automated tests for database, BLoC, and export behavior.
2. Account-switching and owner-isolation verification.
3. Missing-media and partial-export handling.
4. README, setup instructions, and release checklist.

**Medium term**
1. Progress reporting for large exports.
2. Encrypted backup and restore.
3. Improved export packaging and duplicate handling.

**Long term**
1. Optional backend synchronization.
2. iOS export support.
3. Administrative reporting and analytics, if required by product scope.
