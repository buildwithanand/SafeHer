import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/core/widgets/glass_card.dart';
import 'package:safeher/core/widgets/glass_button.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class RouteSafetyDetailScreen extends StatelessWidget {
  const RouteSafetyDetailScreen({super.key});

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(LucideIcons.chevronLeft, color: Colors.white, size: 30),
                ).animate().fadeIn().moveX(begin: -20, end: 0),
                const SizedBox(height: 20),
                Text(
                  'Route Safety Details',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 10),
                Text(
                  'Richmond Circle to Brigade Road',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 40),
                
                // Safety Score Card
                GlassCard(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      _CircularScore(score: 8.5, color: AppColors.routeVerySafe),
                      const SizedBox(width: 30),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Overall Safety Score', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                            const SizedBox(height: 6),
                            Text('High Confidence Score', style: TextStyle(color: AppColors.routeVerySafe, fontWeight: FontWeight.w600, fontSize: 14)),
                            const SizedBox(height: 8),
                            const Text('Based on 124 verified reviews and police reports.', style: TextStyle(color: Colors.white54, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().scale(delay: 400.ms, duration: 600.ms, curve: Curves.easeOutBack),
                
                const SizedBox(height: 30),
                
                // Detailed Breakdown Grid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.4,
                  children: [
                    _DetailCard(icon: LucideIcons.sun, label: 'Lighting', value: 'High', color: AppColors.routeModerate),
                    _DetailCard(icon: LucideIcons.users, label: 'Crowd', value: 'Moderate', color: AppColors.accent),
                    _DetailCard(icon: LucideIcons.hardDrive, label: 'Police', value: 'Active', color: Colors.blueAccent),
                    _DetailCard(icon: LucideIcons.camera, label: 'CCTV', value: 'Working', color: AppColors.routeVerySafe),
                  ],
                ).animate().fadeIn(delay: 600.ms).moveY(begin: 30, end: 0),
                
                const SizedBox(height: 40),
                const Text('Recent Safety Reviews', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 20),
                
                // Mock Reviews
                _MiniReview(user: 'Anjali S.', date: 'Today', comment: 'Well lit, lots of shops open late night.', rating: 5),
                _MiniReview(user: 'Pooja R.', date: 'Yesterday', comment: 'Safe route, few crowds near the park.', rating: 4),
                
                const SizedBox(height: 40),
                GlassButton(
                  baseColor: AppColors.accent,
                  onPressed: () => context.go('/home'),
                  child: const Text('Confirm & Navigate', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ).animate().fadeIn(delay: 1.s),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CircularScore extends StatelessWidget {
  final double score;
  final Color color;

  const _CircularScore({required this.score, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color.withOpacity(0.3), width: 8),
      ),
      child: Center(
        child: Text(
          score.toString(),
          style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _DetailCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const Spacer(),
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}

class _MiniReview extends StatelessWidget {
  final String user;
  final String date;
  final String comment;
  final int rating;

  const _MiniReview({required this.user, required this.date, required this.comment, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 12, backgroundColor: Colors.white10, child: Icon(LucideIcons.user, size: 12, color: Colors.white)),
                const SizedBox(width: 10),
                Text(user, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const Spacer(),
                Text(date, style: const TextStyle(color: Colors.white38, fontSize: 11)),
              ],
            ),
            const SizedBox(height: 8),
            Text(comment, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
