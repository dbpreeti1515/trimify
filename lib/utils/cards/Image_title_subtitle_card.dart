import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImageTitleSubtitleCard extends StatelessWidget {
  final String svg;
  final String heading;
  final String subHeading;
  final VoidCallback onTap;

  const ImageTitleSubtitleCard({
    super.key,
    required this.svg,
    required this.heading,
    required this.subHeading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.horizontal15,
          vertical: AppSizer.vertical5,
        ),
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
            SvgPicture.asset(svg),
            SizedBox(width: width * 0.04),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MySofiaSansText(
                  text: heading,
                  fontSize: AppSizer.fontSize15,
                  fontWeight: FontWeight.w900,
                ),
                SizedBox(height: height * 0.002),
                SizedBox(
                  width: width * 0.6,
                  child: MyManropeText(
                    text: subHeading,
                    color: AppColor.greyTextColor,
                    height: width * 0.004,
                    fontWeight: FontWeight.w700,
                    fontSize: AppSizer.fontSize11,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios_sharp,size: width*0.03,),


            // InkWell(
            //   onTap: onTap,
            //   child: SvgPicture.asset(AppSvg.arrow),
            // ),
          ],
        ),
      ),
    );
  }
}

