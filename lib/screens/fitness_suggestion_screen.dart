import 'package:flutter/material.dart';
import '../models/fitness_suggestion.dart';

class FitnessSuggestionScreen extends StatefulWidget {
  final double bmi;
  final String memberName;
  final String currentStatus;

  const FitnessSuggestionScreen({
    super.key,
    required this.bmi,
    required this.memberName,
    required this.currentStatus,
  });

  @override
  State<FitnessSuggestionScreen> createState() =>
      _FitnessSuggestionScreenState();
}

class _FitnessSuggestionScreenState extends State<FitnessSuggestionScreen> {
  @override
  Widget build(BuildContext context) {
    final suggestion =
        FitnessSuggestion.generateSuggestion(widget.bmi, widget.currentStatus);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Suggestion'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Text(
              'Hi ${widget.memberName}! 👋',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 4,
              child: Container(
                decoration: BoxDecoration(
                  color: _hexToColor(suggestion.colorHex).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _hexToColor(suggestion.colorHex),
                    width: 2,
                  ),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      suggestion.icon,
                      style: const TextStyle(fontSize: 48),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      suggestion.category,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _hexToColor(suggestion.colorHex),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'BMI: ${widget.bmi.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Personalized Recommendation',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              child: Container(
                padding: const EdgeInsets.all(16),
                child: Text(
                  suggestion.suggestion,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            _buildTipCard(
              '💪 Strength Training',
              'Build muscle and improve bone density\n• 2-3 days per week\n• Focus on major muscle groups',
            ),
            const SizedBox(height: 16),
            _buildTipCard(
              '❤️ Cardio Training',
              'Improve cardiovascular health\n• 3-4 days per week\n• 30-45 minutes per session',
            ),
            const SizedBox(height: 16),
            _buildTipCard(
              '🥗 Nutrition',
              'Maintain a balanced diet\n• Consult with nutritionist\n• Track your food intake',
            ),
            const SizedBox(height: 16),
            _buildTipCard(
              '😴 Recovery',
              'Rest is important for progress\n• 7-8 hours of sleep\n• Take rest days between workouts',
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 32,
                ),
              ),
              child: const Text('Back to Dashboard'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard(String title, String description) {
    return Card(
      elevation: 1,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                fontSize: 12,
                height: 1.5,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 7) {
      buffer.write('ff');
    }
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
