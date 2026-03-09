import 'package:flutter/material.dart';
import 'package:speakrise/core/routes/app_routes.dart';
import 'package:speakrise/screen/splash_screen.dart';
import 'package:speakrise/screen/main_screen.dart';
import 'package:speakrise/core/services/recording_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RecordingService().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.main: (context) => const MainScreen(),
      },
    );
  }
}
