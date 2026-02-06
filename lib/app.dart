import 'package:flutter/material.dart';

import 'screens/auth/auth_screens.dart';
import 'screens/landing_screen.dart';
import 'screens/main/main_screen.dart';

class AppRouter extends StatelessWidget {
  const AppRouter({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const LandingScreen());
          case '/login':
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case '/welcome':
            return MaterialPageRoute(builder: (_) => const WelcomeScreen());
          case '/signup':
            return MaterialPageRoute(builder: (_) => const SignupScreen());
          case '/forgot-password':
            return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
          case '/create-password':
            return MaterialPageRoute(builder: (_) => const CreatePasswordScreen());
          case '/success':
            return MaterialPageRoute(builder: (_) => const SuccessScreen());
          case '/home':
            return MaterialPageRoute(builder: (_) => const MainScreen());
          default:
            return MaterialPageRoute(builder: (_) => const LandingScreen());
        }
      },
    );
  }
}
