import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:safeher/features/sos/domain/entities/emergency_contact.dart';
import 'package:latlong2/latlong.dart';

class SosCallService {
  final String _testingEmergencyNumber = "9928616047";

  /// The entire SOS automated execution pipeline
  Future<void> executeEmergencyProtocol({
    required LatLng currentLocation,
    required List<EmergencyContact> contacts,
    required String userName,
  }) async {
    final mapLink = "https://maps.google.com/?q=${currentLocation.latitude},${currentLocation.longitude}";
    final message = "Emergency Alert from SafeHer. $userName may be in danger. Current location: $mapLink";

    debugPrint('1. Alerting Personal Contacts...');
    for (var contact in contacts) {
      await _sendSms(contact.phoneNumber, message);
    }

    debugPrint('2. Triggering Auto Dial to Testing Number: $_testingEmergencyNumber');
    await _startPhoneCall(_testingEmergencyNumber);

    debugPrint('3. Commencing Twilio/Automated Voice Bot script.');
    _simulateVoiceBot();
    
    // Additional Step: Send event to remote backend database to flag "Danger Zone" on map.
  }

  Future<void> _sendSms(String phone, String message) async {
    final uri = Uri.parse('sms:$phone?body=${Uri.encodeComponent(message)}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
      debugPrint('SMS Dispatch created for: $phone');
    }
  }

  Future<void> _startPhoneCall(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
      debugPrint('Auto-dial sequence triggered to: $phone');
    }
  }

  void _simulateVoiceBot() {
    debugPrint('VOICE BOT: "Emergency alert from SafeHer. A user may be in danger. Current location is being shared."');
  }
}
