import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/core/widgets/glass_card.dart';
import 'package:safeher/core/widgets/glass_button.dart';
import 'package:safeher/core/widgets/glass_text_form_field.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class RouteReviewScreen extends StatefulWidget {
  const RouteReviewScreen({super.key});

  @override
  State<RouteReviewScreen> createState() => _RouteReviewScreenState();
}

class _RouteReviewScreenState extends State<RouteReviewScreen> {
  double _safetyRating = 4.0;
  double _lightingRating = 3.5;
  double _crowdRating = 4.5;
  double _infrastructureRating = 4.0;
  final _commentController = TextEditingController();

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
                const SizedBox(height: 10),
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(LucideIcons.chevronLeft, color: Colors.white, size: 30),
                ).animate().fadeIn().moveX(begin: -20, end: 0),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Rate Local Route',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.success.withOpacity(0.5)),
                      ),
                      child: Row(
                        children: [
                          const Icon(LucideIcons.checkCircle, color: AppColors.success, size: 14),
                          const SizedBox(width: 6),
                          const Text('Verified Review', style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 30),
                
                _ReviewSlider(
                  label: 'Safety Level',
                  icon: LucideIcons.shield,
                  value: _safetyRating,
                  onChanged: (val) => setState(() => _safetyRating = val),
                  activeColor: AppColors.routeVerySafe,
                ).animate().fadeIn(delay: 300.ms).moveX(begin: 20, end: 0),
                
                const SizedBox(height: 20),
                _ReviewSlider(
                  label: 'Lighting Level',
                  icon: LucideIcons.sun,
                  value: _lightingRating,
                  onChanged: (val) => setState(() => _lightingRating = val),
                  activeColor: AppColors.routeModerate,
                ).animate().fadeIn(delay: 400.ms).moveX(begin: 20, end: 0),
                
                const SizedBox(height: 20),
                _ReviewSlider(
                  label: 'Crowd Density',
                  icon: LucideIcons.users,
                  value: _crowdRating,
                  onChanged: (val) => setState(() => _crowdRating = val),
                  activeColor: AppColors.accent,
                ).animate().fadeIn(delay: 500.ms).moveX(begin: 20, end: 0),
                
                const SizedBox(height: 20),
                _ReviewSlider(
                  label: 'Infrastructure',
                  icon: LucideIcons.hardDrive,
                  value: _infrastructureRating,
                  onChanged: (val) => setState(() => _infrastructureRating = val),
                  activeColor: Colors.blueAccent,
                ).animate().fadeIn(delay: 600.ms).moveX(begin: 20, end: 0),
                
                const SizedBox(height: 40),
                const Text('Your Experience', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 16),
                
                GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    controller: _commentController,
                    maxLines: 4,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Share details about the route safety...',
                      hintStyle: TextStyle(color: Colors.white24, fontSize: 14),
                      border: InputBorder.none,
                    ),
                  ),
                ).animate().fadeIn(delay: 700.ms),
                
                const SizedBox(height: 40),
                GlassButton(
                  baseColor: AppColors.accent,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Review Submitted! Thank you for contributing.')),
                    );
                    context.pop();
                  },
                  child: const Text('Submit Safety Review', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ).animate().fadeIn(delay: 800.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewSlider extends StatelessWidget {
  final String label;
  final IconData icon;
  final double value;
  final Function(double) onChanged;
  final Color activeColor;

  const _ReviewSlider({
    required this.label,
    required this.icon,
    required this.value,
    required this.onChanged,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: activeColor, size: 20),
              const SizedBox(width: 12),
              Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              const Spacer(),
              Text(value.toStringAsFixed(1), style: TextStyle(color: activeColor, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          Slider(
            value: value,
            min: 0,
            max: 5,
            divisions: 50,
            activeColor: activeColor,
            inactiveColor: Colors.white12,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
