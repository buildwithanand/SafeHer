import 'package:flutter/material.dart';

enum SafetyLevel {
  verySafe,  // 80 - 100
  safe,      // 60 - 80
  moderate,  // 40 - 60
  risk,      // 20 - 40
  highRisk,  // 10 - 20
  critical   // 0 - 10
}

extension SafetyLevelExtension on SafetyLevel {
  Color get color {
    switch (this) {
      case SafetyLevel.verySafe:
        return Colors.green;
      case SafetyLevel.safe:
        return Colors.lightGreen;
      case SafetyLevel.moderate:
        return Colors.yellow;
      case SafetyLevel.risk:
        return Colors.orange;
      case SafetyLevel.highRisk:
        return Colors.red;
      case SafetyLevel.critical:
        return Colors.red.shade900;
    }
  }

  String get nameDisplay {
    switch (this) {
      case SafetyLevel.verySafe:
        return 'Very Safe';
      case SafetyLevel.safe:
        return 'Safe';
      case SafetyLevel.moderate:
        return 'Moderate';
      case SafetyLevel.risk:
        return 'Risk';
      case SafetyLevel.highRisk:
        return 'High Risk';
      case SafetyLevel.critical:
        return 'Critical';
    }
  }
}

class RoadSafetyEntity {
  final String id;
  // Format is [latitude, longitude]
  final List<List<double>> coordinates;
  final double safetyScore;
  final SafetyLevel safetyLevel;
  final double lightingScore;
  final double crowdDensityScore;
  final double inverseCrimeScore;
  final double infrastructureScore;

  RoadSafetyEntity({
    required this.id,
    required this.coordinates,
    required this.safetyScore,
    required this.safetyLevel,
    required this.lightingScore,
    required this.crowdDensityScore,
    required this.inverseCrimeScore,
    required this.infrastructureScore,
  });
}
