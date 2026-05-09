import 'package:flutter/material.dart';
import '../features/tier_list/view/tier_list_home_view.dart';
import '../features/tier_list/view/tier_chat_split_view.dart';
import '../features/profile/view/profile_view.dart';
import '../features/challenges/view/challenges_view.dart';

class AppRouter {
  static const String home = '/';
  static const String tierDetail = '/tier-detail';
  static const String profile = '/profile';
  static const String challenges = '/challenges';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const TierListHomeView(),
        );

      case tierDetail:
        final tierListId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => TierChatSplitView(tierListId: tierListId),
        );

      case profile:
        return MaterialPageRoute(
          builder: (_) => const ProfileView(),
        );

      case challenges:
        return MaterialPageRoute(
          builder: (_) => const ChallengesView(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
