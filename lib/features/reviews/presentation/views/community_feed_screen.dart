import 'package:flutter/material.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/features/reviews/domain/entities/route_review.dart';

class CommunityFeedScreen extends StatefulWidget {
  const CommunityFeedScreen({super.key});

  @override
  State<CommunityFeedScreen> createState() => _CommunityFeedScreenState();
}

class _CommunityFeedScreenState extends State<CommunityFeedScreen> {
  // Mock Data
  final List<RouteReview> _reviews = [
    RouteReview(
      reviewId: '1',
      routeSegmentId: 'A-B',
      userId: 'user_anonymous',
      reviewType: ReviewType.verifiedTravel,
      safetyRating: 4,
      lightingRating: 5,
      crowdRating: 2,
      infrastructureRating: 4,
      comment: 'Very dark near the park entrance, but the main road is well lit.',
      createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
      currentUpvotes: 12,
      currentDownvotes: 1,
    ),
    RouteReview(
      reviewId: '2',
      routeSegmentId: 'B-C',
      userId: 'user_local',
      reviewType: ReviewType.communityReview,
      safetyRating: 2,
      lightingRating: 1,
      crowdRating: 1,
      infrastructureRating: 3,
      comment: 'Constant construction makes this path risky for walking.',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      currentUpvotes: 8,
      currentDownvotes: 6,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Validation', style: TextStyle(color: AppColors.primaryDark)),
        backgroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        itemCount: _reviews.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final review = _reviews[index];
          return _buildReviewCard(review);
        },
      ),
    );
  }

  Widget _buildReviewCard(RouteReview review) {
    final bool isVerified = review.reviewType == ReviewType.verifiedTravel;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isVerified ? Colors.green.shade100 : Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(isVerified ? Icons.verified : Icons.people, size: 14, color: isVerified ? Colors.green : Colors.blue),
                    const SizedBox(width: 4),
                    Text(
                      isVerified ? 'Verified Route' : 'Community Survey',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isVerified ? Colors.green.shade800 : Colors.blue.shade800),
                    )
                  ],
                ),
              ),
              const Spacer(),
              Text('${review.createdAt.hour}:${review.createdAt.minute}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 12),
          Text(review.comment, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 12),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _ratingBadge('Safety: ${review.safetyRating}/5'),
              _ratingBadge('Light: ${review.lightingRating}/5'),
            ],
          ),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(),
          ),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Do you agree?', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
              Row(
                children: [
                   _voteButton(Icons.thumb_up_alt_outlined, review.currentUpvotes, Colors.green),
                   const SizedBox(width: 12),
                   _voteButton(Icons.thumb_down_alt_outlined, review.currentDownvotes, Colors.red),
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _ratingBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(6)),
      child: Text(text, style: TextStyle(fontSize: 12, color: Colors.grey.shade800, fontWeight: FontWeight.w600)),
    );
  }
  
  Widget _voteButton(IconData icon, int count, Color color) {
    return InkWell(
      onTap: () {
        // Trigger TrustScoreEngine vote submission
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text('$count', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
