
import 'package:desa/features/chatBoat/controller/food_scan_controller.dart';
import 'package:desa/features/chatBoat/model/scanned_meal_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MealConfirmationScreen extends StatelessWidget {
  final FoodScanController controller = Get.find<FoodScanController>();

  MealConfirmationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirm Your Meal"),
        centerTitle: true,
      ),
      body: Obx(() {
        final ScannedMealData? meal = controller.scannedData.value;
        if (meal == null) {
          return const Center(child: Text("No meal data found."));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                meal.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),

              _buildNutritionCard(meal),

              const SizedBox(height: 24),
              _buildMealTypeSelector(),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                icon: const Icon(Icons.add_circle_outline),
                label: const Text("Add to Diary"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  controller.addScannedMealToDiary(context);
                },
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildNutritionCard(ScannedMealData meal) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("Estimated Nutritional Info", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const Divider(height: 20),
            _nutritionRow("Calories", "${meal.calories} kcal"),
            _nutritionRow("Protein", "${meal.protein} g"),
            _nutritionRow("Fats", "${meal.fats} g"),
            _nutritionRow("Carbs", "${meal.carbs} g"),
          ],
        ),
      ),
    );
  }

  Widget _nutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildMealTypeSelector() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: controller.selectedMealType.value,
            isExpanded: true,
            items: ['Breakfast', 'Lunch', 'Dinner', 'Snacks']
                .map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              if (newValue != null) {
                controller.selectedMealType.value = newValue;
              }
            },
          ),
        ),
      ),
    );
  }
}