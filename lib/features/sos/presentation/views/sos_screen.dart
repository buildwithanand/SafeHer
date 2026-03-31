import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/core/widgets/glass_card.dart';
import 'package:safeher/core/widgets/glass_button.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class SOSScreen extends StatefulWidget {
  const SOSScreen({super.key});

  @override
  State<SOSScreen> createState() => _SOSScreenState();
}

class _SOSScreenState extends State<SOSScreen> {
  bool _isSosActive = false;

  void _triggerSOS() {
    setState(() {
      _isSosActive = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _isSosActive
                ? [const Color(0xFF5D0E0E), const Color(0xFF1E0707)]
                : [AppColors.primaryDark, AppColors.primaryBlack],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(LucideIcons.chevronLeft, color: Colors.white, size: 30),
                    ),
                    const Text('EMERGENCY SOS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 2)),
                    const SizedBox(width: 48), // Spacer
                  ],
                ),
              ),
              const Spacer(),
              
              if (!_isSosActive) ...[
                const Text(
                  'Long press to trigger emergency alert',
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ).animate().fadeIn(),
                const SizedBox(height: 40),
                
                GestureDetector(
                  onLongPress: _triggerSOS,
                  child: Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.sosRed.withOpacity(0.35),
                          blurRadius: 100,
                          spreadRadius: 20,
                        ),
                      ],
                    ),
                    child: GlassCard(
                      borderRadius: 140,
                      blur: 40,
                      opacity: 0.25,
                      border: Border.all(color: AppColors.sosRed.withOpacity(0.4), width: 4),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(LucideIcons.shieldAlert, size: 80, color: Colors.white),
                            const SizedBox(height: 20),
                            const Text(
                              'SOS',
                              style: TextStyle(color: Colors.white, fontSize: 44, fontWeight: FontWeight.w900, letterSpacing: 4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ).animate(onPlay: (ctrl) => ctrl.repeat(reverse: true))
                  .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.05, 1.05), duration: 2.s, curve: Curves.easeInOut),
                ),
                const Spacer(),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'Triggering SOS will alert your emergency contacts and share your live location.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white38, fontSize: 13),
                  ),
                ),
                const SizedBox(height: 100),
              ] else ...[
                // SOS ACTIVE MODE
                const Spacer(),
                const Icon(LucideIcons.alertTriangle, size: 60, color: AppColors.sosRed)
                    .animate(onPlay: (ctrl) => ctrl.repeat(reverse: true))
                    .shake(duration: 500.ms),
                const SizedBox(height: 30),
                const Text(
                  'SOS SIGNAL ACTIVE',
                  style: TextStyle(color: AppColors.sosRed, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2),
                ),
                const Spacer(),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      _SosStatusRow(icon: LucideIcons.mail, label: 'Sending SMS Alert...', active: true),
                      _SosStatusRow(icon: LucideIcons.mapPin, label: 'Sharing Live Location...', active: true, delay: 1.s),
                      _SosStatusRow(icon: LucideIcons.mic, label: 'Recording Surroundings...', active: true, delay: 2.s),
                      _SosStatusRow(icon: LucideIcons.phoneCall, label: 'Calling Police (112)...', active: false, delay: 3.s),
                    ],
                  ),
                ),
                
                const Spacer(),
                
                GlassButton(
                  onPressed: () => setState(() => _isSosActive = false),
                  baseColor: Colors.white10,
                  child: const Text('CANCEL SOS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 60),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SosStatusRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final Duration delay;

  const _SosStatusRow({required this.icon, required this.label, required this.active, this.delay = Duration.zero});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(width: 15),
          Expanded(child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14))),
          if (active)
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.sosRed),
            )
          else
            const Icon(LucideIcons.checkCircle, color: Colors.green, size: 20),
        ],
      ),
    ).animate().fadeIn(delay: delay).slideX(begin: 0.1, end: 0);
  }
}
