import 'package:desa/utils/components/image/custome_network_image.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/customeDropDown/search_meal_drop_down.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constants/app_colors.dart';

class ConsumedMealCardWidget extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String protein;
  final String fats;
  final String carbs;
  final String calories;
  final String quantity;
  final ValueChanged<String> onChange;
  final Function()? onTap; // Added onTap callback

  const ConsumedMealCardWidget(
      {super.key,
      required this.title,
      required this.imageUrl,
      required this.protein,
      required this.fats,
      required this.carbs,
      required this.quantity,
      required this.calories,
      required this.onChange,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.014,
      ),
      margin: EdgeInsets.symmetric(vertical: AppSizer.vertical2),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withOpacity(0.08),
            blurRadius: 6,
          )
        ],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Center(
                      child: CustomNetworkImage(
                        imageUrl: imageUrl,
                        height: width * 0.11,
                        width: width * 0.11,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  SizedBox(
                    width: width * 0.6,
                    child: MyManropeText(
                      text: title,
                      color: AppColor.primaryColor1,
                      fontWeight: FontWeight.w900,
                      fontSize: AppSizer.fontSize14,
                      maxLines: 2,
                    ),
                  ),
                  SizedBox(width: width * 0.015),
                ],
              ),
            ],
          ),
          SizedBox(height: height * 0.02),
          Wrap(
            runSpacing: height * .014,
            children: [
              _buildNutritionInfo(
                  context, "Protein", protein, AppColor.primaryColor1),
              SizedBox(
                width: width * 0.02,
              ),
              _buildNutritionInfo(context, "Fats", fats, AppColor.cardOrange),
              SizedBox(
                width: width * 0.02,
              ),
              _buildNutritionInfo(context, "Carbs", carbs, AppColor.cardYellow),
              SizedBox(
                width: width * 0.02,
              ),
              _buildNutritionInfo(
                  context, "Calories", calories, AppColor.cardGreen),
            ],
          ),
          SizedBox(
            height: height * 0.01,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SearchMealDropDown(
                  items: const ['50 g', '100 g', '150 g', "200 g"],
                  selectedValue: quantity,
                  onSelected: onChange),
              InkWell(
                onTap: onTap,
                child: Container(
                  width: AppSizer.width * 0.28,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                      border:
                          Border.all(color: AppColor.cardBackGroundBlueColor),
                      borderRadius: BorderRadius.circular(8),
                      color: Colors
                          .red // Change this to the desired color for selected

                      ),
                  child: Center(
                    child: MyManropeText(
                      text: 'Delete',
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: AppSizer.fontSize12,
                    ),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildNutritionInfo(
      BuildContext context, String label, String value, Color color) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: width * 0.012,
          height: height * .025,
          margin: const EdgeInsets.only(right: 6),
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(100),
              bottomLeft: Radius.circular(100),
            ),
          ),
        ),
        MyManropeText(
          text: "$label:",
          color: AppColor.greyTextColor,
          fontWeight: FontWeight.w800,
          fontSize: AppSizer.fontSize12,
        ),
        SizedBox(width: width * 0.01),
        Container(
          constraints: BoxConstraints(maxWidth: width * 0.45),
          child: MyManropeText(
            text: value.toString(),
            color: AppColor.greyTextColor,
            fontWeight: FontWeight.w500,
            fontSize: AppSizer.fontSize12,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
