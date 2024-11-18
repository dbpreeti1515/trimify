import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/resuable_box_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.appBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Align(
                alignment: Alignment.topCenter,
                child: SvgPicture.asset(
                  'assets/profileIcons/profile_background.svg',
                  width: AppSizer.width,
                )),
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: AppSizer.height * 0.13,
                  ),
                  SvgPicture.asset(
                    'assets/homePageIcons/profileicon.svg',
                    width: AppSizer.width * 0.3,
                  ),
                  SizedBox(
                    height: AppSizer.height * 0.02,
                  ),
                  MySofiaSansText(text: 'Omaid Zamani'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_month,
                        size: AppSizer.width * 0.05,
                      ),
                      SizedBox(
                        width: AppSizer.width * 0.02,
                      ),
                      MyManropeText(
                        text: 'July 10, 1992',
                        color: AppColor.primaryColor2,
                      )
                    ],
                  ),
                  SizedBox(
                    height: AppSizer.height * 0.005,
                  ),
                  MyManropeText(
                    text: 'info@desaconsulting.com.au',
                    color: AppColor.greyTextColor,
                  ),
                  SizedBox(
                    height: AppSizer.height * 0.005,
                  ),
                  Container(
                    decoration: ReusableDecoration.reusableBoxDecoration(
                        context: context),
                    child: Row(

                      children: [
                        Row(
                          children: [
                            Icon(Icons.male),
                            MyManropeText(
                              text: 'Male',
                              color: AppColor.primaryColor2,
                            )
                          ],
                        ),
                        VerticalDivider(),
                        Row(
                          children: [
                            Icon(Icons.male),
                            MyManropeText(
                              text: 'Male',
                              color: AppColor.primaryColor2,
                            )
                          ],
                        ),
                        VerticalDivider(),
                        Row(
                          children: [
                            Icon(Icons.male),
                            MyManropeText(
                              text: 'Male',
                              color: AppColor.primaryColor2,
                            )
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
