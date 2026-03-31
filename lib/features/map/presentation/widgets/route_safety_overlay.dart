import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../domain/entities/road_safety_entity.dart';

class RouteSafetyOverlay extends StatelessWidget {
  final List<RoadSafetyEntity> roadSafetyData;

  const RouteSafetyOverlay({
    Key? key,
    required this.roadSafetyData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (roadSafetyData.isEmpty) {
      return const SizedBox.shrink();
    }

    final polylines = roadSafetyData.map((road) {
      return Polyline(
        points: road.coordinates.map((coord) => LatLng(coord[0], coord[1])).toList(),
        color: road.safetyLevel.color,
        strokeWidth: 4.0,
      );
    }).toList();

    return PolylineLayer(
      polylines: polylines,
    );
  }
}
