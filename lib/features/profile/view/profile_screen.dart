import 'package:desa/utils/cards/image_title_card.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/resuable_box_decoration.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: AppColor.appBackgroundColor,
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: AppColor.appBackgroundColor,
        surfaceTintColor: AppColor.appBackgroundColor,
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Positioned(
              top: -height * 0.02,
              child: SvgPicture.asset(
                'assets/profileIcons/profile_background.svg',
                width: AppSizer.width,
              ),
            ),
            Column(
              children: [
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: AppSizer.height * 0.11,
                        ),
                        SvgPicture.asset(
                          'assets/homePageIcons/profileicon.svg',
                          width: AppSizer.width * 0.3,
                        ),
                        SizedBox(
                          height: AppSizer.height * 0.02,
                        ),
                        const MySofiaSansText(text: 'Omaid Zamani'),
                        SizedBox(
                          height: AppSizer.height * 0.005,
                        ),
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
                            const MyManropeText(
                              text: 'July 10, 1992',
                              color: AppColor.primaryColor2,
                            )
                          ],
                        ),
                        SizedBox(
                          height: AppSizer.height * 0.005,
                        ),
                        const MyManropeText(
                          text: 'info@desaconsulting.com.au',
                          color: AppColor.greyTextColor,
                        ),
                        SizedBox(
                          height: AppSizer.height * 0.025,
                        ),
                        Container(
                          decoration: ReusableDecoration.reusableBoxDecoration(
                              context: context),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: AppSizer.vertical8),
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/profileIcons/maleIcon.svg',
                                      width: AppSizer.width * 0.05,
                                    ),
                                    SizedBox(
                                      width: AppSizer.width * 0.015,
                                    ),
                                    const MyManropeText(
                                      text: 'Male',
                                      color: AppColor.primaryColor2,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                  height: AppSizer.height * 0.05,
                                  // Add height constraint for the divider
                                  width: AppSizer.width * 0.0015,
                                  // Thickness of the divider
                                  color:
                                      AppColor.greyTextColor.withOpacity(0.5)),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: AppSizer.vertical8),
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/profileIcons/scaleIcon.svg',
                                      width: AppSizer.width * 0.05,
                                    ),
                                    SizedBox(
                                      width: AppSizer.width * 0.015,
                                    ),
                                    const MyManropeText(
                                      text: '178 cm',
                                      color: AppColor.primaryColor2,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                  height: AppSizer.height * 0.05,
                                  // Add height constraint for the divider
                                  width: AppSizer.width * 0.0015,
                                  // Thickness of the divider
                                  color:
                                      AppColor.greyTextColor.withOpacity(0.5)),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: AppSizer.vertical8),
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/profileIcons/weight.svg',
                                      width: AppSizer.width * 0.05,
                                    ),
                                    SizedBox(
                                      width: AppSizer.width * 0.015,
                                    ),
                                    const MyManropeText(
                                      text: '80 kg',
                                      color: AppColor.primaryColor2,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: AppSizer.height * 0.02,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: AppSizer.horizontal15),
                  child: Column(
                    children: [
                      ImageTitleCard(
                        onTap: () {
                          context.push(AppRoutes.CHANGE_PASSWORD_SCREEN);
                        },
                        heading: 'Change Password',
                        svg: 'assets/profileIcons/lock-password-line.svg',
                      ),
                      ImageTitleCard(
                        onTap: () {
                          context.push(AppRoutes.NOTIFICATION_SETTING_SCREEN);
                        },
                        heading: 'Notification Setting',
                        svg: 'assets/profileIcons/notification-line.svg',
                      ),
                      ImageTitleCard(
                        onTap: () {
                          context.push(AppRoutes.HELP_AND_SUPPORT_SCREEN);
                        },
                        heading: 'Help & Support',
                        svg: 'assets/profileIcons/headphone-line.svg',
                      ),
                      ImageTitleCard(
                        onTap: () {
                          context.push(AppRoutes.ABOUT_APP_SCREEN);
                        },
                        heading: 'About App',
                        svg: 'assets/profileIcons/about_appIcon.svg',
                      ),
                      SizedBox(
                        height: AppSizer.height * 0.02,
                      ),
                      CustomeLogOutButton(
                          text: 'LogOut',
                          onPressed: () => context.go(AppRoutes.LOGIN_SCREEN),
                          transparent: true,
                          icon: SvgPicture.asset(
                            'assets/profileIcons/logout-box-line.svg',
                            width: AppSizer.width * 0.05,
                          )),
                      SizedBox(
                        height: AppSizer.height * 0.05,
                      ),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
