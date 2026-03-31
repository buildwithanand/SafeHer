import 'package:latlong2/latlong.dart';

enum TriggerType { manual, automatic }
enum SosStatus { active, resolved }

class SosEvent {
  final String eventId;
  final String userId;
  final LatLng location;
  final DateTime timestamp;
  final TriggerType triggerType;
  final SosStatus status;

  const SosEvent({
    required this.eventId,
    required this.userId,
    required this.location,
    required this.timestamp,
    required this.triggerType,
    required this.status,
  });
}
