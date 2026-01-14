import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: AppTheme.seaGradientDecoration,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Placeholder for logo/illustration
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white24,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.temple_hindu_outlined,
                size: 80,
                color: AppTheme.primaryTeal,
              ),
            )
            .animate()
            .fade(duration: 800.ms)
            .scale(delay: 200.ms),
            
            const SizedBox(height: 24),
            
            Text(
              'Stay Stories',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    letterSpacing: 1.2,
                  ),
            )
            .animate()
            .fade(delay: 400.ms, duration: 800.ms)
            .slideY(begin: 0.2, end: 0),
            
            const SizedBox(height: 8),
            
            Text(
              'Where every stay becomes a story',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
            )
            .animate()
            .fade(delay: 800.ms, duration: 800.ms),
          ],
        ),
      ),
    );
  }
}
