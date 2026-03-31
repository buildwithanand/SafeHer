import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:safeher/features/map/domain/entities/route_safety.dart';
import '../controllers/map_safety_providers.dart';
import '../widgets/safety_legend_widget.dart';
import '../widgets/route_safety_overlay.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final MapController _mapController = MapController();
  
  // Simulated initial location (Bangalore)
  final LatLng _currentLocation = const LatLng(12.9784, 77.6408); // Indiranagar
  final LatLng _destination = const LatLng(12.9719, 77.6010); // MG Road

  // Simulated active zones
  final List<CircleMarker> _safetyZones = [
    // Safe Zone (Green) - High Community Trust
    CircleMarker(
      point: const LatLng(12.9780, 77.6350),
      color: Colors.green.withOpacity(0.2),
      borderColor: Colors.green.withOpacity(0.5),
      borderStrokeWidth: 2,
      useRadiusInMeter: true,
      radius: 1500,
    ),
    // Danger Zone (Red) - Recent SOS incidents
    CircleMarker(
      point: const LatLng(12.9740, 77.6200),
      color: Colors.red.withOpacity(0.2),
      borderColor: Colors.red.withOpacity(0.5),
      borderStrokeWidth: 2,
      useRadiusInMeter: true,
      radius: 1200,
    ),
  ];

  // Simulated Routes (ORS typically returns Coordinates)
  // Route 1: Faster but through the danger zone
  final SafeRoute _routeFast = const SafeRoute(
    id: '1',
    distance: '9.2 km',
    duration: '22 min',
    isRecommended: false,
    safetyDetails: RouteSafetyDetails(
      level: SafetyLevel.highRisk,
      score: 3.2,
      verifiedReviews: 140,
      communityReviews: 50,
      incidents: 2,
      lighting: 'Poor',
      crowdDensity: 'Low',
    ),
    coordinates: [
      LatLng(12.9784, 77.6408),
      LatLng(12.9760, 77.6300),
      LatLng(12.9740, 77.6200), // Through danger zone
      LatLng(12.9730, 77.6100),
      LatLng(12.9719, 77.6010),
    ],
  );

  // Route 2: Longer but completely skirts danger mapping through safe zone
  final SafeRoute _routeSafe = const SafeRoute(
    id: '2',
    distance: '11.5 km',
    duration: '30 min',
    isRecommended: true,
    safetyDetails: RouteSafetyDetails(
      level: SafetyLevel.verySafe,
      score: 9.1,
      verifiedReviews: 320,
      communityReviews: 120,
      incidents: 0,
      lighting: 'Excellent',
      crowdDensity: 'Moderate',
    ),
    coordinates: [
      LatLng(12.9784, 77.6408),
      LatLng(12.9800, 77.6380),
      LatLng(12.9780, 77.6350), // Through safe zone
      LatLng(12.9750, 77.6250), // Skirts Danger
      LatLng(12.9719, 77.6010),
    ],
  );

  SafeRoute? _selectedRoute;
  List<SafeRoute> _availableRoutes = [];

  @override
  void initState() {
    super.initState();
    // Simulate fetching routes
    _availableRoutes = [_routeSafe, _routeFast];
    _selectedRoute = _routeSafe; // Default to recommended
    
    // Fetch MVP safety score data for the region (e.g. Indiranagar, Bangalore)
    Future.microtask(() => ref.read(mapSafetyControllerProvider.notifier)
      .fetchSafetyDataForRegion(12.9784, 77.6408, 1.5));
  }

  void _onRouteTapped(SafeRoute route) {
    setState(() {
      _selectedRoute = route;
    });
  }

  @override
  Widget build(BuildContext context) {
    final safetyDataState = ref.watch(mapSafetyControllerProvider);

    return Scaffold(
      body: Stack(
        children: [
          // 1. The Interactive OSMap Background
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentLocation,
              initialZoom: 12.5,
              interactionOptions: const InteractionOptions(
                 flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.safeher.app',
                // Optional: For dark mode map rendering we'd invert tiles
              ),
              CircleLayer(circles: _safetyZones),
              if (safetyDataState is AsyncData && safetyDataState.value!.isNotEmpty)
                RouteSafetyOverlay(roadSafetyData: safetyDataState.value!),
              PolylineLayer(
                polylines: _availableRoutes.map((route) {
                  final isSelected = _selectedRoute?.id == route.id;
                  return Polyline(
                    points: route.coordinates,
                    color: isSelected ? route.safetyDetails.color : Colors.grey.withOpacity(0.5),
                    strokeWidth: isSelected ? 6.0 : 4.0,
                    // Note: We'd use GestureDetector wrapped over polylines or custom tapping logic
                    // flutter_map requires hit detection via plugins, we simulate tap via bottom sheet instead 
                  );
                }).toList(),
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: _currentLocation,
                    width: 50,
                    height: 50,
                    child: const Icon(Icons.my_location, color: Colors.blue, size: 30),
                  ),
                  Marker(
                    point: _destination,
                    width: 50,
                    height: 50,
                    alignment: Alignment.topCenter,
                    child: const Icon(Icons.location_on, color: AppColors.primaryPink, size: 40),
                  ),
                ],
              ),
            ],
          ),
          
          // 2. Top Search & Destination Overlay
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: _buildSearchOverlay(),
          ),

          // 3. Safety Legend Overlay
          const Positioned(
            top: 140,
            right: 16,
            child: SafetyLegendWidget(),
          ),

          // 4. Bottom Route Details Panel
          if (_selectedRoute != null)
            Positioned(
              bottom: 20, // Slightly above bottom nav
              left: 16,
              right: 16,
              child: _buildRouteDetailsPanel(),
            ),
        ],
      ),
      // To simulate selecting routes via tapping the map visually, 
      // we provide a temp button to switch routes since basic core flutter_map 
      // polyline tap requires extra math/plugins.
      floatingActionButton: _selectedRoute != null ? Padding(
        padding: const EdgeInsets.only(bottom: 180.0),
        child: FloatingActionButton.small(
          onPressed: () {
             setState(() {
               _selectedRoute = _selectedRoute == _routeSafe ? _routeFast : _routeSafe;
             });
          },
          backgroundColor: Colors.white,
          child: const Icon(Icons.swap_horiz, color: AppColors.primaryDark),
        ),
      ) : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildSearchOverlay() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.my_location, color: Colors.blue, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Current Location', style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.w500)),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: Colors.grey.shade200),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.location_on, color: AppColors.primaryPink, size: 20),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Indiranagar, Bangalore', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                Icon(Icons.close, color: Colors.grey.shade400, size: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Safety Route', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          _legendItem(Colors.greenAccent.shade700, 'Very Safe'),
          _legendItem(Colors.lightGreen, 'Safe'),
          _legendItem(Colors.amber, 'Moderate'),
          _legendItem(Colors.orange, 'Risk'),
          _legendItem(Colors.redAccent, 'High Risk'),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        children: [
          Container(width: 12, height: 4, color: color),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildRouteDetailsPanel() {
    final route = _selectedRoute!;
    final details = route.safetyDetails;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 15, offset: Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Recommended Ribbon
          if (route.isRecommended)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: AppColors.logoGradientHorizontal,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.verified_user, color: Colors.white, size: 14),
                  SizedBox(width: 6),
                  Text('Recommended Safe Route', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

          // Route Time & Distance & Label
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    route.duration,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: details.color),
                  ),
                  Text(
                    route.distance,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: details.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: details.color, width: 2),
                ),
                child: Text(
                  details.label,
                  style: TextStyle(color: details.color, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              )
            ],
          ),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),

          // Community & Environmental Metrics
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _metricBlock(Icons.groups, 'Trust Score', '${details.score}/10'),
              _metricBlock(Icons.rate_review, 'Verified', '${details.verifiedReviews}'),
              _metricBlock(Icons.warning_rounded, 'Incidents', '${details.incidents}', isAlert: details.incidents > 0),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _metricBlock(Icons.lightbulb, 'Lighting', details.lighting),
              _metricBlock(Icons.people_alt, 'Crowd', details.crowdDensity),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                ),
                child: const Text('GO'),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _metricBlock(IconData icon, String label, String value, {bool isAlert = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: isAlert ? Colors.red : Colors.grey.shade600),
            const SizedBox(width: 4),
            Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isAlert ? Colors.red : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
