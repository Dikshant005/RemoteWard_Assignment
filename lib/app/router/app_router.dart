import 'package:flutter/material.dart';

import 'package:remoteward_feedback_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:remoteward_feedback_app/features/user_details/presentation/screens/user_details_screen.dart';

import 'package:remoteward_feedback_app/features/bug_description/presentation/screens/bug_description_screen.dart';
import 'package:remoteward_feedback_app/features/media_collection/presentation/screens/media_collection_screen.dart';

import 'package:remoteward_feedback_app/features/thank_you/presentation/screens/thank_you_screen.dart';

abstract final class AppRouter {
  static const String login = '/login';
  static const String userDetails = '/user-details';
  static const String home = '/home';
  static const String bugDescription = '/bug-description';
  static const String mediaCollection = '/media-collection';
  static const String thankYou = '/thank-you';

  static Widget get loginScreen => const LoginScreen();

  static Widget get userDetailsScreen => const UserDetailsScreen();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute<void>(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );

      case userDetails:
      case home:
        return MaterialPageRoute<void>(
          builder: (_) => const UserDetailsScreen(),
          settings: settings,
        );
      case bugDescription:
        return MaterialPageRoute<void>(
          builder: (_) => const BugDescriptionScreen(),
          settings: settings,
        );
      case mediaCollection:
        return MaterialPageRoute<void>(
          builder: (_) => const MediaCollectionScreen(),
          settings: settings,
        );

      case thankYou:
        return MaterialPageRoute<void>(
          builder: (_) => const ThankYouScreen(),
          settings: settings,
        );

      default:
        return MaterialPageRoute<void>(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
          settings: settings,
        );
    }
  }
}
