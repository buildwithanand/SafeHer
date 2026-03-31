import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:safeher/features/onboarding/presentation/views/splash_screen.dart';
import 'package:safeher/features/onboarding/presentation/views/welcome_screen.dart';
import 'package:safeher/features/auth/presentation/views/signup_screen.dart';
import 'package:safeher/features/auth/presentation/views/login_screen.dart';
import 'package:safeher/features/home/presentation/views/home_screen.dart';
import 'package:safeher/features/reviews/presentation/views/route_review_screen.dart';
import 'package:safeher/features/map/presentation/views/route_safety_detail_screen.dart';
import 'package:safeher/features/sos/presentation/views/sos_screen.dart';
import 'package:safeher/features/sos/presentation/views/emergency_contacts_screen.dart';
import 'package:safeher/features/profile/presentation/views/profile_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/route-review',
        builder: (context, state) => const RouteReviewScreen(),
      ),
      GoRoute(
        path: '/safety-detail',
        builder: (context, state) => const RouteSafetyDetailScreen(),
      ),
      GoRoute(
        path: '/sos',
        builder: (context, state) => const SOSScreen(),
      ),
      GoRoute(
        path: '/contacts',
        builder: (context, state) => const EmergencyContactsScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
