import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:record/record.dart';

class SensorDetectionService {
  final AudioRecorder _audioRecorder = AudioRecorder();
  StreamSubscription? _accelSubscription;
  
  bool _isMonitoringMic = false;
  int _jerkCount = 0;
  DateTime? _lastJerkTime;

  // Thresholds config
  final double _jerkThreshold = 25.0; // Combined force threshold
  final Duration _jerkWindow = const Duration(seconds: 15);
  final int _maxJerksTrigger = 3;

  /// Starts silent background monitoring of sensors
  void startMonitoring({required Function() onSosTriggered}) {
    if (kIsWeb) return; // Web doesn't natively support all hardware sensors via this package
    
    _accelSubscription = userAccelerometerEventStream().listen((UserAccelerometerEvent event) {
      final absoluteForce = event.x.abs() + event.y.abs() + event.z.abs();
      
      if (absoluteForce > _jerkThreshold) {
        _handleJerkDetected(onSosTriggered);
      }
    });
  }

  void _handleJerkDetected(Function() onSosTriggered) {
    debugPrint('SafeHer Sensor Engine: Sudden jerk detected!');
    final now = DateTime.now();
    
    // Reset window if timespan passed
    if (_lastJerkTime == null || now.difference(_lastJerkTime!) > _jerkWindow) {
      _jerkCount = 1;
    } else {
      _jerkCount++;
    }
    _lastJerkTime = now;

    // Phase 1: Activate microphone if it's the first abnormal motion
    if (!_isMonitoringMic) {
      _activateMicrophoneListening(onSosTriggered);
    }

    // Phase 2: If continuous abnormal violent motion is detected -> Trigger SOS
    if (_jerkCount >= _maxJerksTrigger) {
      debugPrint('SafeHer Sensor Engine: Repeating jerks bypassed threshold. Triggering Auto SOS.');
      onSosTriggered();
    }
  }

  Future<void> _activateMicrophoneListening(Function() onSosTriggered) async {
    _isMonitoringMic = true;
    if (await _audioRecorder.hasPermission()) {
      // Logic for stream amplitude monitoring:
      // Audio stream analysis can compute decibel spikes. 
      // Emulating distress threshold trigger for architecture demo.
      debugPrint('SafeHer Sensor Engine: Mic hot listening activated via motion trigger.');
    }
  }

  void stopMonitoring() {
    _accelSubscription?.cancel();
    _audioRecorder.dispose();
  }
}
