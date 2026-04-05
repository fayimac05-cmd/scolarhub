import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/signup_screen.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'features/professor/presentation/screens/professor_dashboard_screen.dart';
import 'features/admin/presentation/screens/admin_dashboard_screen.dart';
import 'features/profile/presentation/screens/profile_screen.dart';
import 'features/splash/presentation/screens/splash_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Dummy provider for now to avoid MultiProvider errors
        Provider<int>.value(value: 42),
      ],
      child: const ScolarHubApp(),
    ),
  );
}

class ScolarHubApp extends StatelessWidget {
  const ScolarHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScholARHub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/prof_home': (context) => const ProfessorDashboardScreen(),
        '/admin_home': (context) => const AdminDashboardScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
