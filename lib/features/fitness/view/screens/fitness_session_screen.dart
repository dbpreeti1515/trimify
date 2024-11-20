import 'package:desa/features/fitness/controllers/app_video_player_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/videoPlayer/video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class FitnessSessionScreen extends StatelessWidget {
  const FitnessSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                // -- Dummy Video Player
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: AppColor.grey.withOpacity(0.4),
                    width: width,
                  ),
                ),
                // -- Back Button
                Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      if (Get.isRegistered<AppVideoPlayerController>()) {
                        Navigator.pop(context);
                        AppVideoPlayerController.instance.pauseVideo();
                        Get.delete<AppVideoPlayerController>();
                        Navigator.pop(context);
                      }
                    },
                    child: Container(
                      height: height * 0.035,
                      margin: EdgeInsets.only(
                        left: width * 0.03,
                        top: height * 0.025,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.black.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: AppColor.white,
                        size: width * 0.045,
                      ),
                    ),
                  ),
                ),
                const VideoPlayerScreen(),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizer.horizontal20,
                    vertical: AppSizer.vertical10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.01),
                      // -- Heading and Time
                      Row(
                        children: [
                          MyManropeText(
                            text: "Stretches",
                            color: AppColor.primaryColor1,
                            fontWeight: FontWeight.w900,
                            fontSize: AppSizer.fontSize17,
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              SvgPicture.asset(
                                AppSvg.clockIcon,
                                width: width * 0.042,
                              ),
                              SizedBox(width: width * 0.012),
                              MyManropeText(
                                text: "30 Mins",
                                color: AppColor.bodyTextColor,
                                fontWeight: FontWeight.w800,
                                fontSize: AppSizer.fontSize11,
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      MyManropeText(
                        text:
                            "Build a strong foundation with our Strength & Conditioning workouts designed to enhance your overall fitness and endurance. These routines focus on improving muscle strength, cardiovascular health, and flexibility. Whether you’re aiming to tone up, build muscle, or boost stamina, these exercises will help you achieve your fitness goals while promoting long-term physical resilience.",
                        color: AppColor.bodyTextColor,
                        height: height * 0.0022,
                        fontWeight: FontWeight.w400,
                        fontSize: AppSizer.fontSize14,
                        maxLines: 100,
                      ),
                      SizedBox(height: height * 0.02),
                      Divider(
                        color: AppColor.black.withOpacity(0.15),
                        thickness: 1.8,
                      ),
                      SizedBox(height: height * 0.02),
                      MyManropeText(
                        text: "Steps to Complete the Workout",
                        color: AppColor.primaryColor1,
                        fontWeight: FontWeight.w900,
                        fontSize: AppSizer.fontSize17,
                      ),
                      SizedBox(height: height * 0.03),
                      ListView.builder(
                        itemCount: 5,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return buildSections(
                            context: context,
                            index: index.toString(),
                            isSelected: index == 0,
                            heading: "Stretches",
                            subHeading:
                                "Ignite your fitness journey with dynamic workouts and training tips.",
                            onTap: () {},
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildSections({
    required BuildContext context,
    required String index,
    required String heading,
    required String subHeading,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.horizontal15,
          vertical: height * 0.018,
        ),
        margin: EdgeInsets.only(bottom: AppSizer.vertical10),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.cardBackGroundBlueColor : AppColor.white,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: AppColor.primaryColor1, width: 1.8)
              : null,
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
            Stack(
              children: [
                SvgPicture.asset(
                  AppSvg.indexIcon,
                  width: width * 0.07,
                ),
                Positioned(
                  top: height * 0.008,
                  left: width * 0.02,
                  child: MySofiaSansText(
                    text: index,
                    fontSize: AppSizer.fontSize12,
                    color: AppColor.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            SizedBox(width: width * 0.04),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MySofiaSansText(
                  text: heading,
                  fontSize: AppSizer.fontSize14,
                  fontWeight: FontWeight.w900,
                ),
                SizedBox(height: height * 0.004),
                SizedBox(
                  width: width * 0.6,
                  child: MyManropeText(
                    text: "30 mins",
                    color: AppColor.bodyTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: AppSizer.fontSize10,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
            const Spacer(),
            isSelected
                ? Icon(
                    Icons.play_arrow,
                    color: AppColor.primaryColor1,
                    size: width * 0.05,
                  )
                // SvgPicture.asset(
                //     AppSvg.volumeUpIcon,
                //     width: width * 0.055,
                //   )
                : SvgPicture.asset(AppSvg.arrow)
          ],
        ),
      ),
    );
  }
}
