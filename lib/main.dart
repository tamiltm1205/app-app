import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'ui/screens/splash_screen.dart';
import 'ui/screens/onboarding_screen.dart';
import 'ui/screens/auth_screen.dart';
import 'ui/screens/main_wrapper.dart';
import 'ui/screens/stay_details_screen.dart';
import 'models/stay.dart';

void main() {
  runApp(const ProviderScope(child: StayStoriesApp()));
}

class StayStoriesApp extends StatelessWidget {
  const StayStoriesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stay Stories',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/auth': (context) => const AuthScreen(),
        '/home': (context) => const MainWrapper(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/stay_details') {
          final stay = settings.arguments as Stay;
          return MaterialPageRoute(
            builder: (context) => StayDetailsScreen(stay: stay),
          );
        }
        return null;
      },
    );
  }
}
