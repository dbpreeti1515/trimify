class ScannedMealData {
  final String title;
  final String calories;
  final String protein;
  final String fats;
  final String carbs;

  ScannedMealData({
    required this.title,
    required this.calories,
    required this.protein,
    required this.fats,
    required this.carbs,
  });

  factory ScannedMealData.fromJson(Map<String, dynamic> json) {
    return ScannedMealData(
      title: json['title']?.toString() ?? 'Unknown Food',
      calories: json['calories']?.toString() ?? '0',
      protein: json['protein']?.toString() ?? '0',
      fats: json['fats']?.toString() ?? '0',
      carbs: json['carbs']?.toString() ?? '0',
    );
  }
}