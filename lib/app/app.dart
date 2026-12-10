import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:remoteward_feedback_app/app/router/app_router.dart';
import 'package:remoteward_feedback_app/app/theme/app_theme.dart';
import 'package:remoteward_feedback_app/features/authentication/presentation/bloc/auth_bloc.dart';

class RemoteWardApp extends StatelessWidget {
  const RemoteWardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RemoteWard Feedback',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      onGenerateRoute: AppRouter.onGenerateRoute,
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthInitial || state is AuthSignOutInProgress) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is Authenticated) {
          return AppRouter.userDetailsScreen;
        }

        return AppRouter.loginScreen;
      },
    );
  }
}
