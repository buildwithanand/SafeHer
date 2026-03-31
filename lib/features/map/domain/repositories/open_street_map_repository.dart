abstract class OpenStreetMapRepository {
  Future<List<Map<String, dynamic>>> fetchRoadSegments(double lat, double lon, double radiusKm);
  Future<int> fetchPoisDensity(double lat, double lon, double radiusKm);
}
