import 'package:desa/utils/cards/title_card.dart';
import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WeakDietMealPlanScreen extends StatelessWidget {
  const WeakDietMealPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;

    // List of days
    final List<String> days = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday"
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.appBackgroundColor,
        appBar: const TransparentAppBar(),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizer.horizontal22,
                vertical: AppSizer.vertical10,
              ),
              child: MyManropeText(
                text: "First Week Diet Meal Plan",
                fontSize: AppSizer.fontSize20,
                fontWeight: FontWeight.w900,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: days.length, // Use the length of the days list
                itemBuilder: (context, index) {
                  return TitleCard(
                    heading: days[index], // Pass each day as heading
                    onTap: () {
                      context.push(AppRoutes.DAY_DIET_MEAL_PLAN_SCREEN);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
