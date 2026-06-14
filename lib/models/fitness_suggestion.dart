class FitnessSuggestion {
  final String suggestion;
  final String category;
  final String icon;
  final String colorHex;

  FitnessSuggestion({
    required this.suggestion,
    required this.category,
    required this.icon,
    required this.colorHex,
  });

  static FitnessSuggestion generateSuggestion(double bmi, String currentStatus) {
    if (bmi < 18.5) {
      return FitnessSuggestion(
        suggestion: 'Focus on strength training and protein intake. Aim for 3-4 workouts per week.',
        category: 'Underweight',
        icon: '⬆️',
        colorHex: '#FF9800',
      );
    } else if (bmi >= 18.5 && bmi < 25) {
      return FitnessSuggestion(
        suggestion: 'Great! Maintain your fitness with regular workouts. 3-4 days per week of mixed training.',
        category: 'Healthy Weight',
        icon: '✅',
        colorHex: '#4CAF50',
      );
    } else if (bmi >= 25 && bmi < 30) {
      return FitnessSuggestion(
        suggestion: 'Increase cardio to 4-5 days per week. Combine with strength training and reduce calorie intake.',
        category: 'Overweight',
        icon: '⚠️',
        colorHex: '#FFC107',
      );
    } else {
      return FitnessSuggestion(
        suggestion: 'Consult with your trainer. Focus on cardio, diet management, and strength training. Daily activity is important.',
        category: 'Obese',
        icon: '🚨',
        colorHex: '#F44336',
      );
    }
  }
}
