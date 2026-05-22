import 'package:flutter/material.dart';
import 'package:flutter_application_1/main_screen.dart';
import 'package:flutter_application_1/intro_screen.dart';
import 'launch_screen.dart';

// Splash Screens
//import 'splash/splash1.dart';

// Auth Screens
import 'auth/login_screen.dart';
import 'auth/SignupFullScreen.dart';



void main() {
  runApp(const ChemARApp());
}

class ChemARApp extends StatelessWidget {
  const ChemARApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ChemAR',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),

      // 👇 البداية الحقيقية للتطبيق
      home: const IntroScreen(),

      // 👇 علشان التنقل يكون سهل ومنظم
      routes: {
        '/launch': (context) => const LaunchScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupFullScreen(),
        '/home': (context) => const MainScreen(),
      },
    );
  }
}