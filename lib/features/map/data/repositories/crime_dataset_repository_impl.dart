import 'dart:math';
import '../../domain/repositories/crime_dataset_repository.dart';

class CrimeDatasetRepositoryImpl implements CrimeDatasetRepository {
  // Mock dataset for Bangalore
  // 0.0 means no crime, 1.0 means high crime.
  static const Map<String, Map<String, dynamic>> bangaloreAreas = {
    'Indiranagar': {'lat': 12.9784, 'lon': 77.6408, 'crimeScore': 0.4},
    'Koramangala': {'lat': 12.9352, 'lon': 77.6245, 'crimeScore': 0.5},
    'Whitefield': {'lat': 12.9698, 'lon': 77.7499, 'crimeScore': 0.3},
    'MG Road': {'lat': 12.9719, 'lon': 77.6010, 'crimeScore': 0.6},
    'Electronic City': {'lat': 12.8452, 'lon': 77.6602, 'crimeScore': 0.2},
    'BTM Layout': {'lat': 12.9166, 'lon': 77.6101, 'crimeScore': 0.7},
    'Hebbal': {'lat': 13.0354, 'lon': 77.5988, 'crimeScore': 0.4},
  };

  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 - c((lat2 - lat1) * p)/2 + 
          c(lat1 * p) * c(lat2 * p) * 
          (1 - c((lon2 - lon1) * p))/2;
    return 12742 * asin(sqrt(a));
  }

  @override
  Future<double> getCrimeScoreForLocation(double lat, double lon) async {
    double minDistance = double.infinity;
    double closestScore = 0.5; // default average

    bangaloreAreas.forEach((area, data) {
      double dist = _calculateDistance(lat, lon, data['lat'], data['lon']);
      if (dist < minDistance) {
        minDistance = dist;
        closestScore = data['crimeScore'];
      }
    });

    return closestScore;
  }
}
