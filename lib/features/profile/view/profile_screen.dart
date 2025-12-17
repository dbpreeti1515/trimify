import 'package:desa/features/authentication/controllers/auth_controller.dart';
import 'package:desa/features/home/controllers/home_controller.dart';
import 'package:desa/features/profile/controllers/profile_controller.dart';
import 'package:desa/features/profile/view/whats_new_screen.dart';
import 'package:desa/utils/cards/image_title_card.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/image/app_cache_image.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/resuable_box_decoration.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:desa/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../utils/formatters/formatter.dart' show capitalize;

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  ProfileController controller = Get.put(ProfileController());



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getNewUser();
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final authController = AuthController.instance;

    return Scaffold(
      backgroundColor: AppColor.appBackgroundColor,
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: AppColor.appBackgroundColor,
        surfaceTintColor: AppColor.appBackgroundColor,
      ),
      body: Obx(() {
        if (controller.newUserLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColor.primaryColor1,
            ),
          );
        } else {
          return SingleChildScrollView(
            child: Stack(
              children: [
                // Positioned(
                //   top: -height * 0.02,
                //   child: AppCacheImage(
                //     image: authController.user.profileImage ?? "",
                //     isCircular: true,
                //     isNetworkImage: true,
                //     errorWidget: SvgPicture.asset(
                //       'assets/profileIcons/profile_background.svg',
                //       fit: BoxFit.contain,
                //     ),
                //   ),
                // ),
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
                      padding: EdgeInsets.symmetric(
                          horizontal: AppSizer.horizontal20),
                      child: Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: AppSizer.height * 0.11,
                            ),
                            AppCacheImage(
                              image: controller
                                      .newUserData.value?.data?.profileImage ??
                                  "",
                              isCircular: true,
                              width: AppSizer.width * 0.3,
                              height: AppSizer.width * 0.3,
                              isNetworkImage: true,
                              errorWidget: SvgPicture.asset(
                                'assets/homePageIcons/profileicon.svg',
                                fit: BoxFit.contain,
                              ),
                            ),
                            // SvgPicture.asset(
                            //   'assets/homePageIcons/profileicon.svg',
                            //   width: AppSizer.width * 0.3,
                            // ),
                            SizedBox(height: AppSizer.height * 0.02),
                            SizedBox(
                              width: width * 0.8,
                              child: Center(
                                child: MySofiaSansText(
                                  text:
                                      "${capitalize(controller.newUserData.value?.data?.firstName ?? "")} ${capitalize(controller.newUserData.value?.data?.lastName ?? "")}",
                                  maxLines: 1,
                                ),
                              ),
                            ),

                            SizedBox(height: AppSizer.height * 0.005),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.calendar_month,
                                  size: AppSizer.width * 0.05,
                                ),
                                SizedBox(width: AppSizer.width * 0.02),
                                MyManropeText(
                                  text: Utils.formatDob(
                                      controller.newUserData.value?.data?.dob ??
                                          ""),
                                  color: AppColor.primaryColor2,
                                )
                              ],
                            ),
                            SizedBox(height: AppSizer.height * 0.01),
                            SizedBox(
                              width: width * 0.8,
                              child: Center(
                                child: MyManropeText(
                                  text: controller
                                          .newUserData.value?.data?.email ??
                                      "",
                                  color: AppColor.greyTextColor,
                                  maxLines: 1,
                                ),
                              ),
                            ),
                            SizedBox(height: AppSizer.height * 0.025),
                            Container(
                              decoration:
                                  ReusableDecoration.reusableBoxDecoration(
                                      context: context),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: AppSizer.vertical8),
                                    child: Column(
                                      children: [
                                        // TODO : Add a logic for female get an icon from desginer
                                        Icon(
                                          // Choose icon based on gender
                                          controller.newUserData.value?.data
                                                      ?.gender
                                                      ?.toLowerCase() ==
                                                  'female'
                                              ? Icons.female
                                              : controller.newUserData.value
                                                          ?.data?.gender
                                                          ?.toLowerCase() ==
                                                      'male'
                                                  ? Icons.male
                                                  : Icons.person_2_outlined,
                                          size: AppSizer.width * 0.06,
                                          color: AppColor.primaryColor1,
                                        ),
                                        // SvgPicture.asset(
                                        //   'assets/profileIcons/maleIcon.svg',
                                        //   width: AppSizer.width * 0.05,
                                        // ),
                                        SizedBox(
                                          width: AppSizer.width * 0.015,
                                        ),
                                        MyManropeText(
                                          text: controller
                                                  .newUserData
                                                  .value
                                                  ?.data
                                                  ?.gender
                                                  ?.capitalizeFirst ??
                                              "",
                                          color: AppColor.primaryColor2,
                                        ),
                                        MyManropeText(
                                          text: "Gender",
                                          color: Colors.grey.shade500,
                                          fontSize: width * 0.03,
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
                                        AppColor.greyTextColor.withOpacity(0.5),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: AppSizer.vertical8),
                                    child: Column(
                                      children: [
                                        SvgPicture.asset(
                                          'assets/profileIcons/scaleIcon.svg',
                                          width: AppSizer.width * 0.05,
                                        ),
                                        SizedBox(
                                          width: AppSizer.width * 0.015,
                                        ),
                                        SizedBox(
                                          width: width * 0.18,
                                          child: Center(
                                            child: MyManropeText(
                                              text:
                                                  '${controller.newUserData.value?.data?.height} ${controller.newUserData.value?.data?.heightUnit}',
                                              color: AppColor.primaryColor2,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width * 0.18,
                                          child: Center(
                                            child: MyManropeText(
                                              text:
                                                  '${controller.newUserData.value?.data?.heightShowInFt}',
                                              maxLines: 1,
                                              color: Colors.grey.shade500,
                                              fontSize: width * 0.03,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                      height: AppSizer.height * 0.05,
                                      // Add height constraint for the divider
                                      width: AppSizer.width * 0.0015,
                                      // Thickness of the divider
                                      color: AppColor.greyTextColor
                                          .withOpacity(0.5)),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: AppSizer.vertical8),
                                    child: Column(
                                      children: [
                                        SvgPicture.asset(
                                          'assets/profileIcons/weight.svg',
                                          width: AppSizer.width * 0.05,
                                        ),
                                        SizedBox(
                                          width: AppSizer.width * 0.015,
                                        ),
                                        SizedBox(
                                          width: width * 0.16,
                                          child: Center(
                                            child: MyManropeText(
                                              text:
                                                  '${controller.newUserData.value?.data?.weight} ${controller.newUserData.value?.data?.weightUnit}',
                                              color: AppColor.primaryColor2,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width * 0.16,
                                          child: Center(
                                            child: MyManropeText(
                                              text:
                                                  '${controller.newUserData.value?.data?.weightShowInLbs}',
                                              color: Colors.grey.shade500,
                                              fontSize: width * 0.03,
                                              maxLines: 1,
                                            ),
                                          ),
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
                      padding: EdgeInsets.symmetric(
                          horizontal: AppSizer.horizontal15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: AppSizer.height * 0.015,
                          ),
                          MyManropeText(
                            text: 'Your Information',
                            color: AppColor.primaryColor2,
                          ),
                          SizedBox(
                            height: AppSizer.height * 0.01,
                          ),
                          ImageTitleCard(
                            onTap: () {
                              // context.pushNamed(
                              //     AppRoute.updateBasicInformation.name);
                              context.pushNamed(
                                AppRoute.updateBasicInformation.name,
                                extra: {
                                  'firstName': controller
                                      .newUserData.value?.data?.firstName,
                                  'lastName': controller
                                      .newUserData.value?.data?.lastName,
                                  'phone': controller
                                      .newUserData.value?.data?.mobileNo,
                                  'gender': controller
                                      .newUserData.value?.data?.gender,
                                },
                              );

                              // context.push(AppRoutes.CHANGE_PASSWORD_SCREEN);
                            },
                            heading: 'Personal Information',
                            svg: 'assets/profileIcons/person_icon.svg',
                          ),
                          SizedBox(
                            height: AppSizer.height * 0.01,
                          ),
                          MyManropeText(
                            text: 'Your Fitness Details',
                            color: AppColor.primaryColor2,
                          ),
                          SizedBox(
                            height: AppSizer.height * 0.01,
                          ),
                          ImageTitleCard(
                            onTap: () {
                              print(controller
                                  .newUserData.value?.data?.weightGoal);
                              print("uyuyuyuy");

                              context.pushNamed(
                                AppRoute.updateTargetWeight.name,
                                extra: {
                                  'weightTargetUnit': controller
                                      .newUserData.value?.data?.weightGoalUnit,
                                  'targetWeight': controller
                                      .newUserData.value?.data?.weightGoal,
                                },
                              );
                            },
                            heading: 'Update Target Weight',
                            svg: 'assets/profileIcons/target_weight_icon.svg',
                          ),
                          ImageTitleCard(
                            onTap: () {
                              context.pushNamed(
                                AppRoute.editCurrentWeightHeight.name,
                                extra: {
                                  'currentWeightUnit': controller
                                      .newUserData.value?.data?.weightUnit,
                                  'currentHeightUnit': controller
                                      .newUserData.value?.data?.heightUnit,
                                  'currentHeight': controller
                                      .newUserData.value?.data?.height,
                                  'currentWeight': controller
                                      .newUserData.value?.data?.weight,
                                },
                              );
                              // context.push(AppRoutes.CHANGE_PASSWORD_SCREEN);
                            },
                            heading: 'Edit Current Weight & Height',
                            svg:
                                'assets/profileIcons/edit_current_weight_height.svg',
                          ),
                          SizedBox(
                            height: AppSizer.height * 0.02,
                          ),
                          MyManropeText(
                            text: 'Your plans',
                            color: AppColor.primaryColor2,
                          ),
                          SizedBox(
                            height: AppSizer.height * 0.01,
                          ),
                          ImageTitleCard(
                            onTap: () {
                              context.pushNamed(AppRoute.subscriptionPlan.name);
                              // context.push(AppRoutes.CHANGE_PASSWORD_SCREEN);
                            },
                            heading: 'Subscription Plans',
                            svg: 'assets/profileIcons/dolarIcon.svg',
                          ),
                          ImageTitleCard(
                            onTap: () {
                              context.pushNamed(AppRoute.paymentHistory.name);
                              // context.push(AppRoutes.CHANGE_PASSWORD_SCREEN);
                            },
                            heading: 'Purchase history',
                            svg:
                                'assets/profileIcons/purchage_history_icon.svg',
                          ),
                          SizedBox(
                            height: AppSizer.height * 0.02,
                          ),
                          MyManropeText(
                            text: 'Account Settings',
                            color: AppColor.primaryColor2,
                          ),
                          SizedBox(
                            height: AppSizer.height * 0.01,
                          ),
                          ImageTitleCard(
                            onTap: () {
                              context.pushNamed(AppRoute.changePassword.name);
                              // context.push(AppRoutes.CHANGE_PASSWORD_SCREEN);
                            },
                            heading: 'Change Password',
                            svg: 'assets/profileIcons/lock-password-line.svg',
                          ),
                          ImageTitleCard(
                            onTap: () {
                              context
                                  .pushNamed(AppRoute.notificationSetting.name);
                              // context.push(AppRoutes.NOTIFICATION_SETTING_SCREEN);
                            },
                            heading: 'Notification Setting',
                            svg: 'assets/profileIcons/notification-line.svg',
                          ),
                          ImageTitleCard(
                            onTap: () {
                              context.pushNamed(AppRoute.helpAndSupport.name);
                              // context.push(AppRoutes.HELP_AND_SUPPORT_SCREEN);
                            },
                            heading: 'Help & Support',
                            svg: 'assets/profileIcons/headphone-line.svg',
                          ),
                          ImageTitleCard(
                            onTap: () {
                              context.pushNamed(AppRoute.aboutApp.name);
                              // context.push(AppRoutes.ABOUT_APP_SCREEN);
                            },
                            heading: 'About App',
                            svg: 'assets/profileIcons/about_appIcon.svg',
                          ),
                          ImageTitleCard(
                            onTap: () {
                              context.pushNamed(AppRoute.whiteListingScreen.name);
                              // context.push(AppRoutes.ABOUT_APP_SCREEN);
                            },
                            heading: 'pdf',
                            svg: 'assets/profileIcons/about_appIcon.svg',
                          ),
                          ImageTitleCard(
                            onTap: () {
                              // context.pushNamed(AppRoute.whatsNew.name);
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) => WhatsNewScreen(),));
                            },
                            heading: "What's New",
                            svg: 'assets/profileIcons/about_appIcon.svg',
                          ),
                          SizedBox(
                            height: AppSizer.height * 0.02,
                          ),
                          Center(
                            child: CustomeLogOutButton(
                                text: 'LogOut',
                                onPressed: () {
                                  // authController.logout(context),
                                  _showLogoutConfirmationDialog(
                                      context, authController);
                                },
                                // onPressed: () => context.go(AppRoutes.LOGIN_SCREEN),
                                transparent: true,
                                icon: SvgPicture.asset(
                                  'assets/profileIcons/logout-box-line.svg',
                                  width: AppSizer.width * 0.05,
                                )),
                          ),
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
          );
        }
      }),
    );
  }

  void _showLogoutConfirmationDialog(
      BuildContext contextt, AuthController authController) {
    showDialog(
      context: contextt,
      barrierDismissible: false,
      // The dialog can't be dismissed by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizer.horizontal20, vertical: AppSizer.vertical10),
          title: SvgPicture.asset(
            'assets/profileIcons/logOutIcon.svg',
            width: AppSizer.width * 0.12,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyManropeText(
                text: 'Are you sure you want to log out?',
                fontWeight: FontWeight.w900,
                fontSize: AppSizer.fontSize16,
              ),
              SizedBox(
                height: AppSizer.height * 0.01,
              ),
              MyManropeText(
                text:
                    'Your progress will be saved, but you will need to log in again to continue.',
                color: AppColor.greyTextColor,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomeButton(
                    horizontalPadding: AppSizer.width * 0.1,
                    text: "Logout",
                    borderColor: Colors.white,
                    transparent: true,
                    colour: AppColor.logOutRed,
                    textColour: Colors.white,
                    onPressed: () {
                      Navigator.of(context).pop(); // Close the dialog
                      authController.logout(contextt);
                    }),
                CustomeButton(
                    horizontalPadding: AppSizer.width * 0.1,
                    colour: AppColor.greyTextColor,
                    borderColor: Colors.white,
                    text: "Cancel",
                    onPressed: () {
                      contextt.pop();
                    }),
              ],
            ),

            // TextButton(
            //   child: Text('Logout'),
            //   onPressed: () {
            //     authController.logout(context); // Call logout function
            //   },
            // ),
          ],
        );
      },
    );
  }
}
