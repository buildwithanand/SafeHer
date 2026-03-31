import 'package:latlong2/latlong.dart';
import 'package:safeher/features/reviews/domain/entities/review_vote.dart';
import 'package:safeher/features/reviews/domain/entities/route_review.dart';

class TrustScoreEngine {
  
  // 1. Fake Vote Detection
  // Ignore votes if >= 3 votes occur within 50 meters and 5 minutes.
  static bool isVoteValid(ReviewVote newVote, List<ReviewVote> recentVotes) {
    const double radiusMeters = 50.0;
    const int timeWindowMinutes = 5;
    const int maxSpamThreshold = 3;

    int suspiciousVotesCount = 0;
    final distance = const Distance();

    for (var previousVote in recentVotes) {
      if (previousVote.voterId == newVote.voterId) {
        return false; // User already voted
      }

      final timeDifference = newVote.timestamp.difference(previousVote.timestamp).inMinutes;
      final distMeters = distance.as(
        LengthUnit.Meter,
        newVote.locationCoordinate,
        previousVote.locationCoordinate,
      );

      if (timeDifference.abs() <= timeWindowMinutes && distMeters <= radiusMeters) {
        suspiciousVotesCount++;
      }
    }

    // If too many votes came from exactly the same area in a short burst, reject the vote.
    return suspiciousVotesCount < maxSpamThreshold;
  }

  // 2. Trust Score Recalculator
  // Modulates the trust score mathematically keeping it bound between [0.0 - 1.0]
  static double recalculateTrustScore({
    required double currentScore,
    required RouteReview review,
    required ReviewVote newVote,
  }) {
    double adjustment = 0.0;

    // Upvotes increase trust, downvotes decrease trust
    if (newVote.voteType == VoteType.upvote) {
      // Verified Reviews yield higher trust gains upon validation
      adjustment = (review.reviewType == ReviewType.verifiedTravel) ? 0.05 : 0.01;
    } else {
      adjustment = -0.05; 
    }

    double newScore = currentScore + adjustment;

    // Clamp between 0.0 and 1.0
    if (newScore > 1.0) return 1.0;
    if (newScore < 0.0) return 0.0;
    
    return newScore;
  }

  // 3. Map Safety Influence Weighting
  // Applies the author's trust score to mathematically weigh their influence on map routes
  static double getReviewWeight(RouteReview review, double authorTrustScore) {
    double baseWeight = (review.reviewType == ReviewType.verifiedTravel) ? 1.5 : 1.0;
    return baseWeight * authorTrustScore; // Untrusted users (score=0.1) have 10% effect. 
  }
}
