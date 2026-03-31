import 'package:flutter/material.dart';
import '../../domain/entities/road_safety_entity.dart';

class SafetyLegendWidget extends StatelessWidget {
  const SafetyLegendWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5.0,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Safety Level',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
          ),
          const SizedBox(height: 4),
          _buildLegendItem(SafetyLevel.verySafe.nameDisplay, SafetyLevel.verySafe.color),
          _buildLegendItem(SafetyLevel.safe.nameDisplay, SafetyLevel.safe.color),
          _buildLegendItem(SafetyLevel.moderate.nameDisplay, SafetyLevel.moderate.color),
          _buildLegendItem(SafetyLevel.risk.nameDisplay, SafetyLevel.risk.color),
          _buildLegendItem(SafetyLevel.highRisk.nameDisplay, SafetyLevel.highRisk.color),
          _buildLegendItem(SafetyLevel.critical.nameDisplay, SafetyLevel.critical.color),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 12,
            height: 4,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
}
