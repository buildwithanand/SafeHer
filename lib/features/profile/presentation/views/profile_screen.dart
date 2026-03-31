import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/core/widgets/glass_card.dart';
import 'package:safeher/core/widgets/glass_button.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(LucideIcons.chevronLeft, color: Colors.white, size: 30),
                    ),
                    const Text('PROFILE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2)),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(LucideIcons.settings, color: Colors.white, size: 24),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                
                // Profile View
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: AppColors.accent.withOpacity(0.3), blurRadius: 30, spreadRadius: 5),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: Image.network(
                          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
                        child: const Icon(LucideIcons.edit3, color: Colors.white, size: 14),
                      ),
                    ),
                  ],
                ).animate().scale(delay: 200.ms, curve: Curves.easeOutBack),
                
                const SizedBox(height: 20),
                const Text('Anjali Sharma', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
                const Text('SafeHer Guard • Bangalore', style: TextStyle(color: Colors.white60, fontSize: 14)),
                
                const SizedBox(height: 40),
                
                // Trust Score Section
                GlassCard(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem(label: 'Trust Score', value: '850', color: AppColors.routeVerySafe),
                      const VerticalDivider(color: Colors.white24, thickness: 1, indent: 10, endIndent: 10),
                      _StatItem(label: 'Reviews', value: '124', color: AppColors.accent),
                      const VerticalDivider(color: Colors.white24, thickness: 1, indent: 10, endIndent: 10),
                      _StatItem(label: 'Level', value: 'Gold', color: Colors.orangeAccent),
                    ],
                  ),
                ).animate().fadeIn(delay: 400.ms).moveY(begin: 30, end: 0),
                
                const SizedBox(height: 30),
                
                // Menu Items
                _ProfileMenuItem(icon: LucideIcons.shieldAlert, label: 'Emergency Contacts', onTap: () => context.push('/contacts')),
                _ProfileMenuItem(icon: LucideIcons.history, label: 'Recent Safe Journeys', onTap: () {}),
                _ProfileMenuItem(icon: LucideIcons.award, label: 'Safety Contributions', onTap: () {}),
                _ProfileMenuItem(icon: LucideIcons.userCheck, label: 'Identity Verification', onTap: () {}),
                _ProfileMenuItem(icon: LucideIcons.helpCircle, label: 'Support & Feedback', onTap: () {}),
                
                const SizedBox(height: 40),
                
                GlassButton(
                  onPressed: () => context.go('/login'),
                  baseColor: Colors.white10,
                  child: const Text('Log Out', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatItem({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 20)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
      ],
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ProfileMenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: InkWell(
          onTap: onTap,
          child: Row(
            children: [
              Icon(icon, color: Colors.white70, size: 20),
              const SizedBox(width: 20),
              Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
              const Spacer(),
              const Icon(LucideIcons.chevronRight, color: Colors.white24, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
