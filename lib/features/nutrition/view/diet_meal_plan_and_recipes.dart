import 'package:desa/features/nutrition/models/about_food_model.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widget/about_food_widget.dart';

class DietMealPlanAndRecipesScreen extends StatelessWidget {
  const DietMealPlanAndRecipesScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return AboutFoodWidget(
      title: "Diet Meal Plan / Recipes",
      items: List.generate(
        50,
        (index) => ImageTitleCardData(
          heading: "First Weak",
          svg: "assets/nutritionIcons/index_icon.svg",
          number: (index + 1).toString(),
          onTap: () {
            context.push(AppRoutes.WEAK_DIET_MEAL_PLAN_SCREEN);
          },
        ),
      ),
    );
  }
}
