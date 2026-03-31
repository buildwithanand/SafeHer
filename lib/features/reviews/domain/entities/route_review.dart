enum ReviewType { verifiedTravel, communityReview }

class RouteReview {
  final String reviewId;
  final String routeSegmentId; // Links to the map polyline ID
  final String userId; 
  final ReviewType reviewType; // Essential for weighted scores
  
  // Scoring parameters (1-5 range typical)
  final int safetyRating;
  final int lightingRating;
  final int crowdRating;
  final int infrastructureRating;
  
  final String comment;
  final DateTime createdAt;
  
  // Denormalized vote counts for quick UI reads
  final int currentUpvotes;
  final int currentDownvotes;

  const RouteReview({
    required this.reviewId,
    required this.routeSegmentId,
    required this.userId,
    required this.reviewType,
    required this.safetyRating,
    required this.lightingRating,
    required this.crowdRating,
    required this.infrastructureRating,
    required this.comment,
    required this.createdAt,
    this.currentUpvotes = 0,
    this.currentDownvotes = 0,
  });
}
