import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/athlete_detail_screen.dart';
import '../screens/assessment_screen.dart';
import '../screens/summary_screen.dart';
import '../screens/notifications_screen.dart';
import '../models/athlete_model.dart';
import '../models/assessment_model.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String athleteDetail = '/athlete-detail';
  static const String assessment = '/assessment';
  static const String summary = '/summary';
  static const String notifications = '/notifications';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case athleteDetail:
        final athlete = settings.arguments as AthleteModel;
        return MaterialPageRoute(
          builder: (_) => AthleteDetailScreen(athlete: athlete),
        );
      case assessment:
        final athlete = settings.arguments as AthleteModel;
        return MaterialPageRoute(
          builder: (_) => AssessmentScreen(athlete: athlete),
        );
      case summary:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => SummaryScreen(
            assessment: args['assessment'] as AssessmentModel,
            athlete: args['athlete'] as AthleteModel,
          ),
        );
      case notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}