import 'package:desa/utils/cards/Image_title_subtitle_card.dart';
import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FoodListPlanScreen extends StatelessWidget {
  const FoodListPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;

    return Scaffold(
        backgroundColor: AppColor.appBackgroundColor,
        appBar: const TransparentAppBar(),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizer.horizontal22,
              vertical: AppSizer.vertical10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyManropeText(
                  text: "Breakfast Food List",
                  fontSize: AppSizer.fontSize20,
                  fontWeight: FontWeight.w900,
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                MyManropeText(
                  text:
                      "A balanced breakfast fuels your body and sets the tone for a productive day.",
                  fontSize: AppSizer.fontSize13,
                  fontWeight: FontWeight.w500,
                  color: AppColor.greyTextColor,
                ),
                SizedBox(
                  height: height * 0.035,
                ),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return ImageTitleSubtitleCard(
                      onTap: () {
                        context.push(AppRoutes.FOOD_RECIPES_DETAIL_SCREEN);
                      },
                      heading: 'Oatmeal with Berries',
                      subHeading: '250 kcal',
                    );
                  },
                )
              ],
            ),
          ),
        ));
  }
}
