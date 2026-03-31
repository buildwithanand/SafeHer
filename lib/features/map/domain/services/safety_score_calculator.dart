import '../entities/road_safety_entity.dart';

class SafetyScoreCalculator {
  static double calculateScore({
    required double lightingScore,
    required double crowdDensityScore,
    required double inverseCrimeScore,
    required double infrastructureScore,
  }) {
    // Both inverseCrimeScore and others are out of 100.
    return (0.35 * lightingScore) +
           (0.25 * crowdDensityScore) +
           (0.25 * inverseCrimeScore) +
           (0.15 * infrastructureScore);
  }

  static SafetyLevel classifySafety(double score) {
    if (score >= 80) return SafetyLevel.verySafe;
    if (score >= 60) return SafetyLevel.safe;
    if (score >= 40) return SafetyLevel.moderate;
    if (score >= 20) return SafetyLevel.risk;
    if (score >= 10) return SafetyLevel.highRisk;
    return SafetyLevel.critical;
  }
}
