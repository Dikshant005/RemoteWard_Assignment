import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:remoteward_feedback_app/app/app.dart';
import 'package:remoteward_feedback_app/di/injection_container.dart';
import 'package:remoteward_feedback_app/features/authentication/presentation/bloc/auth_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase using the native Android configuration.
  await Firebase.initializeApp();

  // Register application dependencies.
  await configureDependencies();

  runApp(
    BlocProvider<AuthBloc>(
      create: (_) => getIt<AuthBloc>()..add(const AuthStarted()),
      child: const RemoteWardApp(),
    ),
  );
}
