import 'package:desa/features/nutrition/models/about_food_model.dart';
import 'package:desa/utils/routes/app_pages.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widget/about_food_widget.dart';

class ApproveFoodScreen extends StatelessWidget {
  const ApproveFoodScreen({super.key});
  @override
  Widget build(BuildContext context) {



    return AboutFoodWidget(
      title: 'Approved Foods',
      items: List.generate(
        50,
        (index) => ImageTitleCardData(

          heading: "Fluids",
          svg: "assets/tempicons/11-Smoothie.svg",
          onTap: () {
            context.push(
              AppRoutes.FOOD_DETAIL_SCREEN,
              extra: {'isApproved': true, 'id': index.toString()}, // Pass both parameters
            );

            // context.push();
            // Define action for the item tap
          },
        ),
      ),
    );
  }
}
