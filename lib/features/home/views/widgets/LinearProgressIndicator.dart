import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';

class LinearProgressExample extends StatelessWidget {
  final double progressValue; // Value between 0.0 and 1.0

  const LinearProgressExample({Key? key, required this.progressValue})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyManropeText(
              text: '${progressValue.toInt()}% Completed',
              color: AppColor.greyTextColor,
            ),
            MyManropeText(
              text: 'Goal: 2.5 L',
              color: AppColor.greyTextColor,
            ),
          ],
        ),
        SizedBox(height: AppSizer.height * 0.01),
        ClipRRect(
          borderRadius: BorderRadius.circular(25), // Set border radius here
          child: LinearProgressIndicator(
            value: progressValue / 100,
            minHeight: AppSizer.height*.013,
            backgroundColor: AppColor.primaryColor4,
            // Background color of the bar
            color: AppColor.primaryColor2,
            // Color of the progress bar

            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ],
    );
  }
}
