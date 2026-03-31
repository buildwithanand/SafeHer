import 'package:safeher/features/reviews/domain/entities/route_review.dart';
import 'package:safeher/features/reviews/domain/entities/review_vote.dart';
import 'package:safeher/features/reviews/domain/entities/user_trust_profile.dart';

abstract class ReviewRepository {
  Future<void> submitReview(RouteReview review);
  // Real implementation will query Firestore
  Future<List<RouteReview>> getCommunityFeed(String cityId); 
  
  // Voting and anti-spam
  Future<bool> submitVote(ReviewVote vote);
  Future<List<ReviewVote>> getRecentVotesForReview(String reviewId);
  
  // Trust Profile
  Future<UserTrustProfile> getUserProfile(String userId);
  Future<void> updateUserTrustScore(String userId, double newScore);
}
