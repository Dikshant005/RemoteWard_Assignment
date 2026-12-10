import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:remoteward_feedback_app/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/use_cases/sign_in_with_google.dart';
import 'package:remoteward_feedback_app/features/authentication/domain/use_cases/sign_out.dart';
import 'package:remoteward_feedback_app/features/authentication/presentation/bloc/auth_bloc.dart';

import 'package:remoteward_feedback_app/core/database/app_database.dart';
import 'package:remoteward_feedback_app/core/database/database_service.dart';

import 'package:remoteward_feedback_app/features/user_details/data/repositories/user_details_repository_impl.dart';
import 'package:remoteward_feedback_app/features/user_details/domain/repositories/user_details_repository.dart';
import 'package:remoteward_feedback_app/features/user_details/domain/use_cases/save_user_details.dart';
import 'package:remoteward_feedback_app/features/user_details/presentation/bloc/user_details_bloc.dart';

import 'package:remoteward_feedback_app/features/media_collection/data/repositories/media_collection_repository_impl.dart';
import 'package:remoteward_feedback_app/features/media_collection/domain/repositories/media_collection_repository.dart';
import 'package:remoteward_feedback_app/features/media_collection/presentation/bloc/media_collection_bloc.dart';

import 'package:remoteward_feedback_app/core/device/device_info_service.dart';

import 'package:remoteward_feedback_app/features/media_collection/data/repositories/feedback_submission_repository_impl.dart';
import 'package:remoteward_feedback_app/features/media_collection/domain/repositories/feedback_submission_repository.dart';

import 'package:remoteward_feedback_app/core/export/csv_export_service.dart';
import 'package:remoteward_feedback_app/core/export/feedback_csv_export_service.dart';

import 'package:remoteward_feedback_app/core/security/device_auth_service.dart';
import 'package:remoteward_feedback_app/core/export/downloads_export_service.dart';
import 'package:remoteward_feedback_app/core/export/feedback_export_service.dart';
import 'package:remoteward_feedback_app/core/export/feedback_media_export_service.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // External dependencies
  final googleSignIn = GoogleSignIn.instance;

  await googleSignIn.initialize();

  getIt.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  getIt.registerSingleton<GoogleSignIn>(googleSignIn);

  // Authentication repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      firebaseAuth: getIt<FirebaseAuth>(),
      googleSignIn: getIt<GoogleSignIn>(),
    ),
  );

  // Authentication use cases
  getIt.registerLazySingleton<SignInWithGoogle>(
    () => SignInWithGoogle(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<SignOut>(() => SignOut(getIt<AuthRepository>()));

  // Authentication BLoC
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      authRepository: getIt<AuthRepository>(),
      signInWithGoogle: getIt<SignInWithGoogle>(),
      signOut: getIt<SignOut>(),
    ),
  );

  // Database
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  getIt.registerLazySingleton<DatabaseService>(
    () => DatabaseService(getIt<AppDatabase>()),
  );

  // User Details repository
  getIt.registerLazySingleton<UserDetailsRepository>(
    () => UserDetailsRepositoryImpl(getIt<DatabaseService>()),
  );

  // User Details use case
  getIt.registerLazySingleton<SaveUserDetails>(
    () => SaveUserDetails(getIt<UserDetailsRepository>()),
  );

  // User Details BLoC
  getIt.registerFactory<UserDetailsBloc>(
    () => UserDetailsBloc(
      repository: getIt<UserDetailsRepository>(),
      saveUserDetails: getIt<SaveUserDetails>(),
    ),
  );
  // Media Collection
  getIt.registerLazySingleton<MediaCollectionRepository>(
    () => MediaCollectionRepositoryImpl(),
  );

  getIt.registerFactory<MediaCollectionBloc>(
    () => MediaCollectionBloc(
      repository: getIt<MediaCollectionRepository>(),
      submissionRepository: getIt<FeedbackSubmissionRepository>(),
    ),
  );
  // Device Information
  getIt.registerLazySingleton<DeviceInfoService>(() => DeviceInfoService());

  getIt.registerLazySingleton<FeedbackSubmissionRepository>(
    () => FeedbackSubmissionRepositoryImpl(
      firebaseAuth: getIt<FirebaseAuth>(),
      databaseService: getIt<DatabaseService>(),
      deviceInfoService: getIt<DeviceInfoService>(),
    ),
  );
  getIt.registerLazySingleton<CsvExportService>(() => CsvExportService());

  getIt.registerLazySingleton<FeedbackCsvExportService>(
    () => FeedbackCsvExportService(
      databaseService: getIt<DatabaseService>(),
      csvExportService: getIt<CsvExportService>(),
      firebaseAuth: getIt<FirebaseAuth>(),
    ),
  );
  getIt.registerLazySingleton<DeviceAuthService>(() => DeviceAuthService());
  getIt.registerLazySingleton<DownloadsExportService>(
    () => DownloadsExportService(),
  );
  getIt.registerLazySingleton<FeedbackExportService>(
    () => FeedbackExportService(
      deviceAuthService: getIt<DeviceAuthService>(),
      csvExportService: getIt<FeedbackCsvExportService>(),
      mediaExportService: getIt<FeedbackMediaExportService>(),
      downloadsExportService: getIt<DownloadsExportService>(),
      firebaseAuth: getIt<FirebaseAuth>(),
    ),
  );
  getIt.registerLazySingleton<FeedbackMediaExportService>(
    () => FeedbackMediaExportService(
      databaseService: getIt<DatabaseService>(),
      downloadsExportService: getIt<DownloadsExportService>(),
    ),
  );
}
