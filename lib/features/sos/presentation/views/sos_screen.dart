import 'package:flutter/material.dart';
import 'package:safeher/core/theme/app_colors.dart';
import 'package:latlong2/latlong.dart';
import 'package:safeher/features/sos/data/services/sos_call_service.dart';
import 'package:safeher/features/sos/data/services/sensor_detection_service.dart';
import 'package:safeher/features/sos/domain/entities/emergency_contact.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  final SosCallService _callService = SosCallService();
  final SensorDetectionService _sensorService = SensorDetectionService();
  
  bool _isSosActive = false;
  double _sliderValue = 0.0;

  final List<EmergencyContact> _contacts = const [
    EmergencyContact(contactId: '1', name: 'Mom', phoneNumber: '555-0199', relationship: 'Family'),
    EmergencyContact(contactId: '2', name: 'Brother', phoneNumber: '555-0102', relationship: 'Family'),
  ];

  @override
  void initState() {
    super.initState();
    // Activate background hardware monitoring strictly on SOS entry or app background
    _sensorService.startMonitoring(onSosTriggered: _triggerSosEvent);
  }

  @override
  void dispose() {
    _sensorService.stopMonitoring();
    super.dispose();
  }

  void _triggerSosEvent() async {
    if (_isSosActive) return;

    setState(() => _isSosActive = true);

    // Mock Location
    const currentLocation = LatLng(28.6139, 77.2090);

    // Fire all messaging / calling pipelines
    await _callService.executeEmergencyProtocol(
      currentLocation: currentLocation,
      contacts: _contacts,
      userName: 'Aman Anand',
    );
    
    // UI Feedback
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('EMERGENCY PROTOCOL ACTIVATED. Police Dialing & Location Broadcasting.'),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _cancelSosEvent() {
    setState(() {
      _isSosActive = false;
      _sliderValue = 0.0;
    });
    // In production: send "Resolved False Alarm" to backend & text contacts.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isSosActive ? Colors.red.shade900 : AppColors.background,
      appBar: AppBar(
        title: Text('Emergency System', style: TextStyle(color: _isSosActive ? Colors.white : AppColors.primaryDark)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: _isSosActive ? Colors.white : AppColors.primaryDark),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Dynamic Status
              _buildStatusIndicator(),
              const SizedBox(height: 48),

              // Giant Interactive Manual Trigger
               _isSosActive 
                  ? _buildCancelAction() 
                  : _buildManualTrigger(),

              const SizedBox(height: 64),

              // Active Emergency Contacts List
              Text(
                 'Monitored Contacts', 
                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _isSosActive ? Colors.white70 : AppColors.primaryDark),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: _contacts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final contact = _contacts[index];
                    return _buildContactCard(contact);
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: _isSosActive ? Colors.red.shade700 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Icon(
            _isSosActive ? Icons.warning_amber_rounded : Icons.sensors_rounded, 
            size: 48, 
            color: _isSosActive ? Colors.white : Colors.green,
          ),
          const SizedBox(height: 12),
          Text(
            _isSosActive ? 'SOS PIPELINE ACTIVE' : 'Background Sensors Active',
            style: TextStyle(
               fontWeight: FontWeight.bold, 
               fontSize: 20,
               color: _isSosActive ? Colors.white : AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _isSosActive ? 'Broadcasting audio, texting contacts, dialing 9928616047...' : 'Monitoring accelerometer for abnormal jerks...',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14, 
              color: _isSosActive ? Colors.white70 : Colors.grey.shade600,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildManualTrigger() {
    return Column(
      children: [
        // Pulsing massive SOS button
        GestureDetector(
          onTap: () {
            // Optional: directly tap or advise slider
          },
          onPanUpdate: (details) {
            setState(() {
               _sliderValue += details.delta.dx / 200;
               if (_sliderValue > 1.0) _sliderValue = 1.0;
               if (_sliderValue < 0.0) _sliderValue = 0.0;
            });
          },
          onPanEnd: (details) {
            if (_sliderValue >= 0.8) {
               _triggerSosEvent(); // Threshold met
            } else {
               setState(() => _sliderValue = 0.0); // Snap back
            }
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
              // Slide Track
              Positioned(
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(), // Spacer
                    Text('SLIDE TO TRIGGER SOS', style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                    const Icon(Icons.double_arrow, color: Colors.grey),
                  ],
                ),
              ),
              // Slider Knob
              Positioned(
                left: _sliderValue * (MediaQuery.of(context).size.width - 48 - 80),
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.sosRed,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: AppColors.sosRed.withOpacity(0.5), blurRadius: 15, spreadRadius: 5)],
                  ),
                  child: const Center(
                    child: Icon(Icons.sos_rounded, color: Colors.white, size: 36),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCancelAction() {
    return ElevatedButton(
      onPressed: _cancelSosEvent,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.red.shade900,
        padding: const EdgeInsets.symmetric(vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: const Text('CANCEL FALSE ALARM', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.5)),
    );
  }

  Widget _buildContactCard(EmergencyContact contact) {
    return Card(
      elevation: 0,
      color: _isSosActive ? Colors.red.shade800 : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: _isSosActive ? Colors.white24 : Colors.grey.shade200)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _isSosActive ? Colors.white24 : AppColors.primaryPink.withOpacity(0.1),
          child: Icon(Icons.person, color: _isSosActive ? Colors.white : AppColors.primaryPink),
        ),
        title: Text(contact.name, style: TextStyle(fontWeight: FontWeight.bold, color: _isSosActive ? Colors.white : AppColors.textPrimary)),
        subtitle: Text(contact.phoneNumber, style: TextStyle(color: _isSosActive ? Colors.white70 : Colors.grey)),
        trailing: Icon(Icons.phone_in_talk, color: _isSosActive ? Colors.white : Colors.green),
      ),
    );
  }
}
