import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:safeher/core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        context.go('/onboarding');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // SafeHer Logo with Glow
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withOpacity(0.35),
                      blurRadius: 40,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Lottie.network(
                  'https://assets5.lottiefiles.com/packages/lf20_96py44vg.json', // Placeholder for safety/shield animation
                  width: 150,
                  height: 150,
                  fit: BoxFit.contain,
                ),
              ).animate().scale(delay: 500.ms, duration: 800.ms, curve: Curves.elasticOut).shimmer(delay: 1.5.s, duration: 1000.ms),
              const SizedBox(height: 30),
              // App Name
              Text(
                'SafeHer',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2.0,
                    ),
              ).animate().fadeIn(delay: 1.s, duration: 500.ms).moveY(begin: 10, end: 0),
              const SizedBox(height: 10),
              // Tagline
              Text(
                'Navigate with confidence',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                      letterSpacing: 0.5,
                    ),
              ).animate().fadeIn(delay: 1.5.s, duration: 500.ms),
            ],
          ),
        ),
      ),
    );
  }
}
