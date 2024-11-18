import 'package:desa/features/progress/view/screens/my_nutrition_diary_screen.dart';
import 'package:desa/utils/components/background/custom_background_widget.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class FitnessSessionsScreen extends StatelessWidget {
  const FitnessSessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return CustomWidgetFromBackGround(
      backgroundImage: AppSvg.workoutSessionsBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.02),
          MySofiaSansText(
            text: "Workout Sessions",
            fontSize: AppSizer.fontSize30,
            height: width * 0.0027,
            fontWeight: FontWeight.w800,
          ),
          SizedBox(height: height * 0.04),
          Expanded(
            child: ListView.builder(
              itemCount: 2,
              itemBuilder: (context, index) {
                return buildSections(
                  context: context,
                  svg: AppSvg.book,
                  heading: "Stretches",
                  subHeading:
                      "Ignite your fitness journey with dynamic workouts and training tips.",
                  onTap: () => context.push(AppRoutes.fitnessSessionScreen),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSections({
    required BuildContext context,
    required String svg,
    required String heading,
    required String subHeading,
    required VoidCallback onTap,
  }) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.horizontal15,
          vertical: height * 0.02,
        ),
        margin: EdgeInsets.only(bottom: AppSizer.vertical10),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.1),
              offset: Offset.zero,
              blurRadius: 3.0,
              spreadRadius: 0.0,
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MySofiaSansText(
                  text: heading,
                  fontSize: AppSizer.fontSize15,
                  fontWeight: FontWeight.w900,
                ),
                SizedBox(height: height * 0.004),
                SizedBox(
                  width: width * 0.6,
                  child: Row(
                    children: [
                      MyManropeText(
                        text: "30 mins",
                        color: AppColor.bodyTextColor,
                        fontWeight: FontWeight.w700,
                        fontSize: AppSizer.fontSize10,
                      ),
                      SizedBox(width: width * 0.02),
                      MyManropeText(
                        text: "• 182 kcal",
                        color: AppColor.bodyTextColor,
                        fontWeight: FontWeight.w700,
                        fontSize: AppSizer.fontSize10,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            SvgPicture.asset(AppSvg.arrow),
          ],
        ),
      ),
    );
  }
}
