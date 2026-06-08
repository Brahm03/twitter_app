import 'package:flutter/material.dart';

import '../../feature/home/screens/home_screen.dart';
import '../../feature/home/screens/tweet_details_screen.dart';

class AppRouter {
  const AppRouter._();

  static const String home = '/';
  static const String tweetDetails = '/tweet-details';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return _buildRoute(
          settings: settings,
          child: const HomeScreen(),
        );
      case tweetDetails:
        final tweet = settings.arguments as Map<String, dynamic>? ?? {};
        return _buildRoute(
          settings: settings,
          child: TweetDetailsScreen(tweet: tweet),
        );
      default:
        return _buildRoute(
          settings: settings,
          child: const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }

  static PageRouteBuilder<dynamic> _buildRoute({
    required RouteSettings settings,
    required Widget child,
  }) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      pageBuilder: (_, __, ___) => child,
    );
  }
}
