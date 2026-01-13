import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_theme.dart';
import 'config/app_routes.dart';
import 'controllers/auth_controller.dart';
import 'controllers/athlete_controller.dart';
import 'controllers/assessment_controller.dart';
import 'controllers/notification_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SavingTheAthleticElbowApp());
}

class SavingTheAthleticElbowApp extends StatelessWidget {
  const SavingTheAthleticElbowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => AthleteController()),
        ChangeNotifierProvider(create: (_) => AssessmentController()),
        ChangeNotifierProvider(create: (_) => NotificationController()),
      ],
      child: MaterialApp(
        title: 'Saving The Athletic Elbow',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.splash,
        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}