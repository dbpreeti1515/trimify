class ScannedMealData {
  final bool isFood;
  final String title;
  final String calories;
  final String protein;
  final String fats;
  final String carbs;
  final String servings;
  final String quantity;

  ScannedMealData({
    required this.isFood,
    required this.title,
    required this.calories,
    required this.protein,
    required this.fats,
    required this.carbs,
    required this.servings,
    required this.quantity,
  });

  factory ScannedMealData.fromJson(Map<String, dynamic> json) {
    bool isFoodResult = json['is_food'] == 'true' ? true : false;
    return ScannedMealData(
      isFood: isFoodResult,
      title: json['title']?.toString() ?? 'Unknown Food',
      calories: json['calories']?.toString() ?? '0',
      protein: json['protein']?.toString() ?? '0',
      fats: json['fats']?.toString() ?? '0',
      carbs: json['carbs']?.toString() ?? '0',
      servings: json['no_of_servings']?.toString() ?? '1',
      quantity: json['approx_quantity']?.toString() ?? '0'
    );
  }
}