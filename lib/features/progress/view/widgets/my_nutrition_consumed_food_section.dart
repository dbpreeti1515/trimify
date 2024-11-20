import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyNutritionConsumedFoodSection extends StatelessWidget {
  const MyNutritionConsumedFoodSection({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.02),
        MyManropeText(
          text: "Consumed Food",
          color: AppColor.primaryColor2,
          fontWeight: FontWeight.w900,
          fontSize: AppSizer.fontSize16,
        ),
        SizedBox(height: height * 0.02),
        Container(
          width: width,
          padding: EdgeInsets.symmetric(
            vertical: AppSizer.vertical10,
            horizontal: width * 0.16,
          ),
          decoration: BoxDecoration(
            border: Border.all(
                color: const Color.fromARGB(255, 228, 98, 111), width: 1.6),
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xFFFFDFE2),
          ),
          child: Column(
            children: [
              SvgPicture.asset(AppSvg.packetFood),
              SizedBox(height: height * 0.012),
              MyManropeText(
                text: "No Meals Logged Yet \nTime to Fuel Your Body!",
                color: AppColor.primaryColor1,
                height: width * 0.0044,
                fontWeight: FontWeight.w900,
                fontSize: AppSizer.fontSize15,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
