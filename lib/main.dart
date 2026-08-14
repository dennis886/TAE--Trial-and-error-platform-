import 'package:flutter/material.dart';
import 'package:tae_app/features/auth/screens/onboarding_screen.dart';
import 'package:tae_app/features/dashboard/screens/dashboard_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TAE – Trial & Error',
      theme: ThemeData(
        primaryColor: const Color(0xFF1F4E79),
        useMaterial3: true,
      ),
      home: const AppNavigator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AppNavigator extends StatefulWidget {
  const AppNavigator({Key? key}) : super(key: key);

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  bool isLoggedIn = false; // TODO: Connect to Firebase Auth

  @override
  Widget build(BuildContext context) {
    return isLoggedIn ? const DashboardScreen() : const OnboardingScreen();
  }
}

