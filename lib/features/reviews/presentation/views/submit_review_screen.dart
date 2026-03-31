import 'package:flutter/material.dart';
import 'package:safeher/core/theme/app_colors.dart';

class SubmitReviewScreen extends StatefulWidget {
  const SubmitReviewScreen({super.key});

  @override
  State<SubmitReviewScreen> createState() => _SubmitReviewScreenState();
}

class _SubmitReviewScreenState extends State<SubmitReviewScreen> {
  double safetyRating = 3;
  double lightingRating = 3;
  double crowdDensity = 3;
  double infrastructure = 3;
  final TextEditingController commentController = TextEditingController();

  void _submitReview() {
    // Generate RouteReview Entity, send to ReviewRepository
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Safety review submitted successfully!')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit Safety Review'),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryPink.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primaryPink.withOpacity(0.2)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.primaryPink),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Your review will be marked as a Community Review and helps calculate map safety scores.',
                      style: TextStyle(fontSize: 12),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildRatingSlider('Safety Rating (1 = Low, 5 = High)', safetyRating, (v) => setState(() => safetyRating = v)),
            _buildRatingSlider('Lighting Conditions', lightingRating, (v) => setState(() => lightingRating = v)),
            _buildRatingSlider('Crowd Density', crowdDensity, (v) => setState(() => crowdDensity = v)),
            _buildRatingSlider('Infrastructure Quality', infrastructure, (v) => setState(() => infrastructure = v)),
            
            const SizedBox(height: 16),
            const Text('Comments (Optional)', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: commentController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Share any specifics about this road segment...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitReview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Submit Validation'),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRatingSlider(String title, double value, ValueChanged<double> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Slider(
            value: value,
            min: 1,
            max: 5,
            divisions: 4,
            label: value.round().toString(),
            activeColor: AppColors.primaryPink,
            inactiveColor: Colors.grey.shade300,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
