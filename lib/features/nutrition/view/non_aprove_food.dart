import 'package:desa/features/nutrition/models/about_food_model.dart';
import 'package:desa/utils/routes/app_pages.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widget/about_food_widget.dart';

class NonApproveFoodScreen extends StatelessWidget {
  const NonApproveFoodScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return AboutFoodWidget(
      title: 'Non-Approved Foods',
      items: List.generate(
        50,
            (index) => ImageTitleCardData(
          heading: "Vegetables",
          svg: "assets/tempicons/24-Vegetables.svg",
          onTap: () {
            context.push(
              AppRoutes.FOOD_DETAIL_SCREEN,
              extra: {'isApproved': false, 'id': index.toString()}, // Pass both parameters
            );            // Define action for the item tap
          },
        ),
      ),
    );
  }
}
