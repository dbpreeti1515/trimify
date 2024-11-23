import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WarningDisplay extends StatelessWidget {
  final String warningMessage;
  final double? boxHeight;

  const WarningDisplay({
    super.key,
    this.warningMessage = 'No data available at the moment.',
    this.boxHeight,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return SizedBox(
      width: width,
      height: boxHeight ?? height * 0.6,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppSvg.warningIcon,
            width: width * 0.15,
          ),
          SizedBox(
            height: height * 0.01,
          ),
          MyManropeText(
            text: warningMessage,
            fontWeight: FontWeight.w800,
            fontSize: AppSizer.fontSize16,
            maxLines: 3,

          ),
          SizedBox(
            height: height * 0.01,
          ),
          MyManropeText(
            text: 'Please check back later or try again.',
            textAlign: TextAlign.center,
            fontSize: AppSizer.fontSize12,
            fontWeight: FontWeight.w600,
            color: AppColor.greyTextColor,
          ),
        ],
      ),
    );
  }
}
