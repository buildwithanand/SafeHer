import 'package:latlong2/latlong.dart';

class UserTrustProfile {
  final String userId;
  final double trustScore; // Range: 0.0 to 1.0 (Initial 0.5)
  final int totalReviews;
  final int verifiedReviews;
  final int communityReviews;
  final int upvotesReceived;
  final int downvotesReceived;

  const UserTrustProfile({
    required this.userId,
    this.trustScore = 0.5,
    this.totalReviews = 0,
    this.verifiedReviews = 0,
    this.communityReviews = 0,
    this.upvotesReceived = 0,
    this.downvotesReceived = 0,
  });

  // Helper to visually represent trust
  String get trustLevel {
    if (trustScore >= 0.8) return 'Highly Trusted';
    if (trustScore >= 0.6) return 'Trusted';
    if (trustScore >= 0.4) return 'Neutral';
    if (trustScore >= 0.2) return 'Low Trust';
    return 'Untrusted';
  }
}
