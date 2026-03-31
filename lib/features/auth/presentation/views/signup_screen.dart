import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/core/widgets/glass_card.dart';
import 'package:safeher/core/widgets/glass_button.dart';
import 'package:safeher/core/widgets/glass_text_form_field.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _aadhaarController = TextEditingController();
  final _genderController = TextEditingController(text: 'Female');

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
                const SizedBox(height: 20),
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(LucideIcons.chevronLeft, color: Colors.white, size: 30),
                ).animate().fadeIn().moveX(begin: -20, end: 0),
                const SizedBox(height: 20),
                Text(
                  'Join SafeHer',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ).animate().fadeIn(delay: 200.ms).moveY(begin: 20, end: 0),
                const SizedBox(height: 8),
                Text(
                  'Your safety is our priority',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 40),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Center(
                        child: Stack(
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.1),
                                border: Border.all(color: AppColors.accent.withOpacity(0.5), width: 2),
                              ),
                              child: const Icon(LucideIcons.user, color: Colors.white60, size: 40),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.accent,
                                ),
                                child: const Icon(LucideIcons.camera, color: Colors.white, size: 16),
                              ),
                            ),
                          ],
                        ),
                      ).animate().scale(delay: 400.ms),
                      const SizedBox(height: 40),
                      GlassTextFormField(
                        controller: _nameController,
                        labelText: 'Full Name',
                        prefixIcon: LucideIcons.user,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ).animate().fadeIn(delay: 500.ms),
                      const SizedBox(height: 16),
                      GlassTextFormField(
                        controller: _genderController,
                        labelText: 'Gender',
                        prefixIcon: LucideIcons.venus,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ).animate().fadeIn(delay: 600.ms),
                      const SizedBox(height: 16),
                      GlassTextFormField(
                        controller: _emailController,
                        labelText: 'Email Address',
                        prefixIcon: LucideIcons.mail,
                        keyboardType: TextInputType.emailAddress,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ).animate().fadeIn(delay: 700.ms),
                      const SizedBox(height: 16),
                      GlassTextFormField(
                        controller: _aadhaarController,
                        labelText: 'Aadhaar Number',
                        prefixIcon: LucideIcons.creditCard,
                        keyboardType: TextInputType.number,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ).animate().fadeIn(delay: 800.ms),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: GlassButton(
                              onPressed: () {},
                              height: 110,
                              baseColor: Colors.white54,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(LucideIcons.upload, color: Colors.white70),
                                  const SizedBox(height: 8),
                                  const Text('Upload Aadhaar Image', style: TextStyle(color: Colors.white70, fontSize: 13)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ).animate().fadeIn(delay: 900.ms),
                      const SizedBox(height: 40),
                      GlassButton(
                        onPressed: () => context.push('/contacts'),
                        baseColor: Colors.white54,
                        child: const Text('Add Emergency Contacts', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ).animate().fadeIn(delay: 1.s),
                      const SizedBox(height: 16),
                      GlassButton(
                        onPressed: () => context.go('/home'),
                        baseColor: AppColors.accent,
                        child: const Text('Continue', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ).animate().fadeIn(delay: 1.1.s),
                      const SizedBox(height: 20),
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
