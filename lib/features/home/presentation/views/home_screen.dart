import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/core/widgets/glass_card.dart';
import 'package:safeher/core/widgets/glass_button.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MapController _mapController = MapController();
  final LatLng _initialCenter = const LatLng(12.9716, 77.5946); // Bangalore

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: Stack(
        children: [
          // OpenStreetMap
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _initialCenter,
              initialZoom: 15.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [
                      _initialCenter,
                      LatLng(_initialCenter.latitude + 0.005, _initialCenter.longitude + 0.005),
                    ],
                    color: AppColors.routeVerySafe,
                    strokeWidth: 5,
                    isDotted: false,
                  ),
                ],
              ),
            ],
          ),

          // Top glass bar: Search destination
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: GlassCard(
                height: 60,
                blur: 20,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Icon(LucideIcons.search, color: Colors.white70),
                    const SizedBox(width: 15),
                    const Expanded(
                      child: Text(
                        'Where to, SafeHer?',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    const VerticalDivider(color: Colors.white24, indent: 15, endIndent: 15),
                    IconButton(
                      icon: const Icon(LucideIcons.mic, color: AppColors.accent),
                      onPressed: () {},
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 800.ms).moveY(begin: -20, end: 0),
            ),
          ),

          // Floating panel for safe routes/safety rating
          Positioned(
            top: 140,
            left: 20,
            right: 20,
            child: GlassCard(
              padding: const EdgeInsets.all(16),
              blur: 15,
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.routeVerySafe.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(LucideIcons.shieldCheck, color: AppColors.routeVerySafe),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Safe Route Found', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('85% Safety Rating', style: TextStyle(color: AppColors.routeVerySafe, fontWeight: FontWeight.w600, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(LucideIcons.chevronRight, color: Colors.white54),
                ],
              ),
            ).animate().fadeIn(delay: 500.ms).moveX(begin: -20, end: 0),
          ),

          // Quick actions panel
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: GlassCard(
              padding: const EdgeInsets.all(20),
              blur: 25,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _QuickAction(
                        icon: LucideIcons.navigation2,
                        label: 'Navigate',
                        onTap: () => context.push('/safety-detail'),
                      ),
                      _QuickAction(
                        icon: LucideIcons.alertTriangle,
                        label: 'SOS',
                        color: AppColors.sosRed,
                        onTap: () => context.push('/sos'),
                      ),
                      _QuickAction(
                        icon: LucideIcons.star,
                        label: 'Reviews',
                        onTap: () => context.push('/route-review'),
                      ),
                      _QuickAction(
                        icon: LucideIcons.info,
                        label: 'Profile',
                        onTap: () => context.push('/profile'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  GlassButton(
                    baseColor: AppColors.accent,
                    onPressed: () {},
                    child: const Text('Start Safe Journey', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 800.ms).moveY(begin: 50, end: 0),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (color ?? Colors.white).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color ?? Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}
