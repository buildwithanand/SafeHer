import 'package:flutter/material.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/features/home/presentation/views/home_screen.dart';
import 'package:safeher/features/map/presentation/views/map_screen.dart';
import 'package:safeher/features/reviews/presentation/views/community_feed_screen.dart';
import 'package:safeher/features/profile/presentation/views/profile_screen.dart';
import 'package:safeher/features/sos/presentation/views/sos_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const MapScreen(),
    const CommunityFeedScreen(),
    const ProfileScreen(),
  ];

  void _onSosPressed() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const SosScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onSosPressed,
        backgroundColor: AppColors.sosRed,
        elevation: 8,
        shape: const CircleBorder(),
        child: const Icon(Icons.sos_rounded, color: Colors.white, size: 36),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: AppColors.surface,
        elevation: 10,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(icon: Icons.home_rounded, label: 'Home', index: 0),
              _buildNavItem(icon: Icons.map_rounded, label: 'Map', index: 1),
              const SizedBox(width: 48), // Space for SOS FAB
              _buildNavItem(icon: Icons.people_rounded, label: 'Community', index: 2),
              _buildNavItem(icon: Icons.person_rounded, label: 'Profile', index: 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, required int index}) {
    final isSelected = _currentIndex == index;
    final color = isSelected ? AppColors.primaryPink : AppColors.textSecondary;
    
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      customBorder: const CircleBorder(),
      splashColor: AppColors.primaryPink.withOpacity(0.1),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          )
        ],
      ),
    );
  }
}
