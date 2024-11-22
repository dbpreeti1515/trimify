import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TransparentAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(
            vertical: AppSizer.vertical6, horizontal: AppSizer.horizontal15),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                MySofiaSansText(
                  text: "Notifications",
                  fontSize: AppSizer.fontSize30,
                  fontWeight: FontWeight.w800,
                ),
              ],
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/homePageIcons/ChatIcon.svg',
                    width: AppSizer.width * 0.15,
                  ),
                  SizedBox(
                    height: AppSizer.height * 0.005,
                  ),
                  MyManropeText(
                    text: 'No Notifications',
                    fontWeight: FontWeight.w800,
                    fontSize: AppSizer.fontSize20,
                  ),
                  SizedBox(
                    height: AppSizer.height * 0.01,
                  ),
                  SizedBox(
                      width: AppSizer.width * 0.6,
                      child: MyManropeText(
                        text:
                            'We’ll let you know when there will be something to update you.',
                        textAlign: TextAlign.center,
                        fontSize: AppSizer.fontSize12,
                        fontWeight: FontWeight.w600,
                        color: AppColor.greyTextColor,
                      )),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
