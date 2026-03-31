import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/core/widgets/glass_card.dart';
import 'package:safeher/core/widgets/glass_button.dart';
import 'package:safeher/core/widgets/glass_text_form_field.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 100),
                Text(
                  'Welcome Back',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ).animate().fadeIn(delay: 200.ms).moveY(begin: 20, end: 0),
                const SizedBox(height: 8),
                Text(
                  'Sign in to continue your safe journey',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 60),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      GlassTextFormField(
                        controller: _emailController,
                        labelText: 'Email Address',
                        prefixIcon: LucideIcons.mail,
                        keyboardType: TextInputType.emailAddress,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ).animate().fadeIn(delay: 400.ms),
                      const SizedBox(height: 20),
                      GlassTextFormField(
                        controller: _passwordController,
                        labelText: 'Password',
                        prefixIcon: LucideIcons.lock,
                        obscureText: true,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ).animate().fadeIn(delay: 500.ms),
                      const SizedBox(height: 48),
                      GlassButton(
                        onPressed: () => context.go('/home'),
                        baseColor: AppColors.accent,
                        child: const Text('Sign In', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ).animate().fadeIn(delay: 600.ms),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () => context.push('/signup'),
                        child: const Text(
                          "Don't have an account? Sign Up",
                          style: TextStyle(color: Colors.white54),
                        ),
                      ).animate().fadeIn(delay: 700.ms),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
