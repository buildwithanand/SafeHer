import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../../data/repositories/open_street_map_repository_impl.dart';
import '../../data/repositories/crime_dataset_repository_impl.dart';
import 'map_safety_controller.dart';
import '../../domain/entities/road_safety_entity.dart';

final httpClientProvider = Provider((ref) => http.Client());

final openStreetMapRepositoryProvider = Provider((ref) {
  return OpenStreetMapRepositoryImpl(ref.watch(httpClientProvider));
});

final crimeDatasetRepositoryProvider = Provider((ref) {
  return CrimeDatasetRepositoryImpl();
});

final mapSafetyControllerProvider = StateNotifierProvider<MapSafetyController, AsyncValue<List<RoadSafetyEntity>>>((ref) {
  return MapSafetyController(
    osmRepo: ref.watch(openStreetMapRepositoryProvider),
    crimeRepo: ref.watch(crimeDatasetRepositoryProvider),
  );
});
