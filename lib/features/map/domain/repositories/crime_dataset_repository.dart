abstract class CrimeDatasetRepository {
  /// Returns a crime score between 0.0 (safest) and 1.0 (most dangerous)
  Future<double> getCrimeScoreForLocation(double lat, double lon);
}
