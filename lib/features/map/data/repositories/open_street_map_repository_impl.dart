import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/repositories/open_street_map_repository.dart';

class OpenStreetMapRepositoryImpl implements OpenStreetMapRepository {
  final http.Client client;

  OpenStreetMapRepositoryImpl(this.client);

  @override
  Future<List<Map<String, dynamic>>> fetchRoadSegments(double lat, double lon, double radiusKm) async {
    final radius = radiusKm * 1000;
    
    final query = '''
      [out:json][timeout:25];
      (
        way["highway"](around:$radius,$lat,$lon);
      );
      out body;
      >;
      out skel qt;
    ''';

    final url = Uri.parse('https://overpass-api.de/api/interpreter');
    try {
      final response = await client.post(url, body: query);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return List<Map<String, dynamic>>.from(data['elements']);
      }
    } catch (e) {
      // Handle error natively
    }
    return [];
  }

  @override
  Future<int> fetchPoisDensity(double lat, double lon, double radiusKm) async {
    final radius = radiusKm * 1000;
    
    final query = '''
      [out:json][timeout:25];
      (
        node["amenity"~"restaurant|cafe|fast_food|bar|pub"](around:$radius,$lat,$lon);
        node["shop"](around:$radius,$lat,$lon);
        node["office"](around:$radius,$lat,$lon);
        node["public_transport"](around:$radius,$lat,$lon);
        node["highway"~"bus_stop"](around:$radius,$lat,$lon);
      );
      out count;
    ''';

    final url = Uri.parse('https://overpass-api.de/api/interpreter');
    try {
      final response = await client.post(url, body: query);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final elements = data['elements'] as List;
        if (elements.isNotEmpty && elements.first['tags'] != null) {
          final tags = elements.first['tags'];
          int total = 0;
          total += int.tryParse(tags['total']?.toString() ?? '0') ?? 0;
          return total;
        }
      }
    } catch (e) {
      // Handle error
    }
    return 0;
  }
}
