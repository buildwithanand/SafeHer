import 'package:latlong2/latlong.dart';

enum VoteType { upvote, downvote }

class ReviewVote {
  final String voteId;
  final String reviewId;
  final String voterId;
  final VoteType voteType;
  
  // Stored for fake vote detection
  final LatLng locationCoordinate;
  final DateTime timestamp;

  const ReviewVote({
    required this.voteId,
    required this.reviewId,
    required this.voterId,
    required this.voteType,
    required this.locationCoordinate,
    required this.timestamp,
  });
}
