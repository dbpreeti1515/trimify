import 'package:desa/utils/components/background/custom_background_widget.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FitnessIntroductionScreen extends StatelessWidget {
  const FitnessIntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return CustomWidgetFromBackGround(
      backgroundImage: AppSvg.introExerciseBg,
      padding: EdgeInsets.zero,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: SvgPicture.asset(
                AppSvg.exercise_01,
                width: width * 0.8,
              ),
            ),
            SizedBox(height: height * 0.022),
            // -- HTML Data render here
            Container(
              height: height,
              color: AppColor.primaryColor1,
            ),

            SizedBox(height: height * 0.022),
            SvgPicture.asset(
              AppSvg.exercise_02,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
