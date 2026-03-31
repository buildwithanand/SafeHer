import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

enum SafetyLevel {
  verySafe,
  safe,
  moderate,
  risk,
  highRisk,
  critical,
}

class RouteSafetyDetails {
  final SafetyLevel level;
  final double score;
  final int verifiedReviews;
  final int communityReviews;
  final int incidents;
  final String lighting;
  final String crowdDensity;

  const RouteSafetyDetails({
    required this.level,
    required this.score,
    required this.verifiedReviews,
    required this.communityReviews,
    required this.incidents,
    required this.lighting,
    required this.crowdDensity,
  });

  Color get color {
    switch (level) {
      case SafetyLevel.verySafe:
        return Colors.greenAccent.shade700;
      case SafetyLevel.safe:
        return Colors.lightGreen;
      case SafetyLevel.moderate:
        return Colors.amber;
      case SafetyLevel.risk:
        return Colors.orange;
      case SafetyLevel.highRisk:
        return Colors.redAccent;
      case SafetyLevel.critical:
        return Colors.red.shade900;
    }
  }

  String get label {
    switch (level) {
      case SafetyLevel.verySafe: return 'Very Safe';
      case SafetyLevel.safe: return 'Safe';
      case SafetyLevel.moderate: return 'Moderate';
      case SafetyLevel.risk: return 'Risk';
      case SafetyLevel.highRisk: return 'High Risk';
      case SafetyLevel.critical: return 'Critical';
    }
  }
}

class SafeRoute {
  final String id;
  final List<LatLng> coordinates;
  final RouteSafetyDetails safetyDetails;
  final String duration;
  final String distance;
  final bool isRecommended;

  const SafeRoute({
    required this.id,
    required this.coordinates,
    required this.safetyDetails,
    required this.duration,
    required this.distance,
    this.isRecommended = false,
  });
}
