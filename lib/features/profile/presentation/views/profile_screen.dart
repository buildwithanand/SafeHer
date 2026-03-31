import 'package:flutter/material.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/features/reviews/domain/entities/user_trust_profile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Current user's mock trust profile
    const profile = UserTrustProfile(
      userId: 'user_123',
      trustScore: 0.75,
      totalReviews: 42,
      verifiedReviews: 30,
      communityReviews: 12,
      upvotesReceived: 105,
      downvotesReceived: 4,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(color: AppColors.primaryDark)),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primaryPink,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Aman Anand',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            _buildTrustBadge(profile),
            
            const SizedBox(height: 32),
            _buildStatGrid(profile),
            
            const SizedBox(height: 48),
            ListTile(
              leading: const Icon(Icons.shield_outlined, color: AppColors.primaryDark),
              title: const Text('Emergency Contacts'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.history_edu, color: AppColors.primaryDark),
              title: const Text('My Reviews'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrustBadge(UserTrustProfile profile) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.logoGradient.colors.first.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.logoGradient.colors.first),
      ),
      child: Column(
        children: [
          Text(
            'Reputation: ${profile.trustLevel}',
            style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDark),
          ),
          Text(
            'Trust Score: ${(profile.trustScore * 100).toInt()}% Weight',
            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
          )
        ],
      ),
    );
  }

  Widget _buildStatGrid(UserTrustProfile profile) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _statCard('Total Verified Routes', profile.verifiedReviews.toString(), Icons.verified, Colors.green),
        _statCard('Community Reviews', profile.communityReviews.toString(), Icons.edit_note, Colors.blue),
        _statCard('Total Upvotes', profile.upvotesReceived.toString(), Icons.thumb_up, AppColors.primaryPink),
        _statCard('Global Rank Top', '15%', Icons.star, Colors.orange),
      ],
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                value,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              )
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          )
        ],
      ),
    );
  }
}
