import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/road_safety_entity.dart';
import '../../domain/services/safety_score_calculator.dart';
import '../../domain/repositories/open_street_map_repository.dart';
import '../../domain/repositories/crime_dataset_repository.dart';

class MapSafetyController extends StateNotifier<AsyncValue<List<RoadSafetyEntity>>> {
  final OpenStreetMapRepository osmRepo;
  final CrimeDatasetRepository crimeRepo;

  MapSafetyController({
    required this.osmRepo,
    required this.crimeRepo,
  }) : super(const AsyncValue.loading());

  Future<void> fetchSafetyDataForRegion(double lat, double lon, double radiusKm) async {
    try {
      state = const AsyncValue.loading();
      
      final roadData = await osmRepo.fetchRoadSegments(lat, lon, radiusKm);
      final poiCount = await osmRepo.fetchPoisDensity(lat, lon, radiusKm);
      
      final ways = roadData.where((e) => e['type'] == 'way').toList();
      final nodes = roadData.where((e) => e['type'] == 'node').toList();
      
      final nodeMap = {for (var node in nodes) node['id']: {'lat': node['lat'], 'lon': node['lon']}};
      
      List<RoadSafetyEntity> roadEntities = [];
      
      for (var way in ways) {
        final tags = way['tags'] ?? {};
        
        // Skip non-vehicular/pedestrian ways
        if (tags['highway'] == null) continue;

        double lightingScore = _calculateLighting(tags);
        double crowdDensityScore = _calculateCrowdDensity(poiCount);
        double infraScore = _calculateInfrastructure(tags);

        // Get coordinates for the way
        List<List<double>> coordinates = [];
        final wayNodes = way['nodes'] as List<dynamic>? ?? [];
        for (var nodeId in wayNodes) {
          final node = nodeMap[nodeId];
          if (node != null) {
            coordinates.add([node['lat'], node['lon']]);
          }
        }
        
        if (coordinates.isEmpty) continue;
        
        double midLat = coordinates[coordinates.length ~/ 2][0];
        double midLon = coordinates[coordinates.length ~/ 2][1];
        
        final crimeScoreRaw = await crimeRepo.getCrimeScoreForLocation(midLat, midLon);
        double inverseCrimeScore = (1.0 - crimeScoreRaw) * 100.0;

        final safetyScore = SafetyScoreCalculator.calculateScore(
          lightingScore: lightingScore,
          crowdDensityScore: crowdDensityScore,
          inverseCrimeScore: inverseCrimeScore,
          infrastructureScore: infraScore,
        );
        
        final safetyLevel = SafetyScoreCalculator.classifySafety(safetyScore);
        
        roadEntities.add(RoadSafetyEntity(
          id: way['id'].toString(),
          coordinates: coordinates,
          safetyScore: safetyScore,
          safetyLevel: safetyLevel,
          lightingScore: lightingScore,
          crowdDensityScore: crowdDensityScore,
          inverseCrimeScore: inverseCrimeScore,
          infrastructureScore: infraScore,
        ));
      }

      state = AsyncValue.data(roadEntities);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  double _calculateLighting(Map<String, dynamic> tags) {
    final lit = tags['lit'];
    if (lit == 'yes') return 100.0;
    if (lit == 'no') return 0.0;
    return 30.0; // Default if unknown
  }

  double _calculateCrowdDensity(int poiCount) {
    double score = (poiCount / 100.0) * 100.0;
    return score > 100.0 ? 100.0 : score;
  }

  double _calculateInfrastructure(Map<String, dynamic> tags) {
    final sidewalk = tags['sidewalk'];
    final highway = tags['highway'];
    final footway = tags['footway'];

    if (sidewalk == 'yes' || sidewalk == 'both') return 100.0;
    if (sidewalk == 'left' || sidewalk == 'right') return 50.0;
    if (highway == 'pedestrian' || highway == 'footway' || footway != null) return 100.0;
    if (tags.containsKey('crossing')) return 80.0;

    return 20.0; // Default base infrastructure
  }
}
