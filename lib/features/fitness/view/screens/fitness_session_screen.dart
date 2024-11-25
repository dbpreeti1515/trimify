import 'package:desa/features/fitness/controllers/app_video_player_controller.dart';
import 'package:desa/features/fitness/controllers/fitness_controller.dart';
import 'package:desa/features/fitness/controllers/fitness_session_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/videoPlayer/video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class FitnessSessionScreen extends StatefulWidget {
  final String id;
  const FitnessSessionScreen({super.key, required this.id});

  @override
  State<FitnessSessionScreen> createState() => _FitnessSessionScreenState();
}

class _FitnessSessionScreenState extends State<FitnessSessionScreen> {
  @override
  void initState() {
    final controller = Get.put(FitnessSessionController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchSession(context, widget.id);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(FitnessSessionController());
    return Scaffold(
      body: SafeArea(
        child: Obx(
          () {
            // If loading
            if (controller.isLoading) {
              return const FitnessSessionShimmer();
            }
            // If error
            else if (controller.sessionErrorMesssage != "") {
              return Center(
                  child: MyManropeText(
                text: controller.sessionErrorMesssage,
                fontSize: AppSizer.fontSize16,
                color: Colors.red,
              ));
            }
            // If No Data
            else if (controller.session.steps == null ||
                controller.session.steps?.stepsPrograms == null) {
              return Column(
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
                              //   Navigator.pop(context);
                              AppVideoPlayerController.instance.pauseVideo();
                              Get.delete<AppVideoPlayerController>();
                              Navigator.pop(context);
                            } else {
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
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.04),
                            child: Icon(
                              Icons.arrow_back_ios,
                              color: AppColor.white,
                              size: width * 0.045,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.04),
                  Center(
                      child: MyManropeText(
                    text: "No data found",
                    fontSize: AppSizer.fontSize16,
                    color: Colors.red,
                  )),
                ],
              );
            }
            // If Data
            else {
              final data = controller.session;
              return Column(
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
                              //   Navigator.pop(context);
                              AppVideoPlayerController.instance.pauseVideo();
                              Get.delete<AppVideoPlayerController>();
                              Navigator.pop(context);
                            } else {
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
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.04),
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
                                  text: data.title ?? "",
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
                              text: data.description ?? "",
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
                              text: data.steps?.title ?? "",
                              color: AppColor.primaryColor1,
                              fontWeight: FontWeight.w900,
                              fontSize: AppSizer.fontSize17,
                            ),
                            SizedBox(height: height * 0.03),
                            Obx(() {
                              final selectedStep =
                                  controller.selectedStep.value;
                              return ListView.builder(
                                itemCount:
                                    data.steps?.stepsPrograms?.length ?? 0,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  final step =
                                      data.steps?.stepsPrograms?[index];
                                  return buildSections(
                                    context: context,
                                    index: "${index + 1}",
                                    isSelected: index == selectedStep,
                                    //isSelected: index == 0,
                                    heading: step?.heading ?? "",
                                    subHeading: step?.subHeading ?? "",
                                    onTap: () => controller.changeVideo(index),
                                    // onTap: () {
                                    //   AppVideoPlayerController.instance.play(
                                    //       "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4");
                                    // },
                                  );
                                },
                              );
                            })
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              );
            }
          },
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

class FitnessSessionShimmer extends StatelessWidget {
  const FitnessSessionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey.withOpacity(0.3),
          highlightColor: Colors.grey.withOpacity(0.1),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              color: Colors.grey.withOpacity(0.5),
              width: width,
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 10.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.01),
                  // Shimmer for Heading and Time
                  Row(
                    children: [
                      _shimmerBox(
                        width: width * 0.4,
                        height: height * 0.03,
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          _shimmerBox(
                            width: width * 0.042,
                            height: width * 0.042,
                            shape: BoxShape.circle,
                          ),
                          SizedBox(width: width * 0.012),
                          _shimmerBox(
                            width: width * 0.2,
                            height: height * 0.02,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.02),
                  // Shimmer for Description
                  _shimmerBox(
                    width: double.infinity,
                    height: height * 0.1,
                  ),
                  SizedBox(height: height * 0.02),
                  Divider(
                    color: Colors.grey.withOpacity(0.5),
                    thickness: 1.8,
                  ),
                  SizedBox(height: height * 0.02),
                  // Shimmer for Steps Heading
                  _shimmerBox(
                    width: width * 0.4,
                    height: height * 0.03,
                  ),
                  SizedBox(height: height * 0.03),
                  // Shimmer for Steps List
                  ListView.builder(
                    itemCount: 3, // Placeholder count for shimmer
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return _buildSectionShimmer(height, width);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionShimmer(double height, double width) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _shimmerBox(
              width: width * 0.1,
              height: height * 0.05,
              shape: BoxShape.circle,
            ),
            SizedBox(width: width * 0.04),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _shimmerBox(
                  width: width * 0.6,
                  height: height * 0.02,
                ),
                SizedBox(height: height * 0.01),
                _shimmerBox(
                  width: width * 0.5,
                  height: height * 0.015,
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }

  Widget _shimmerBox({
    required double width,
    required double height,
    BoxShape shape = BoxShape.rectangle,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.withOpacity(0.3),
      highlightColor: Colors.grey.withOpacity(0.1),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.5),
          shape: shape,
          borderRadius:
              shape == BoxShape.rectangle ? BorderRadius.circular(8.0) : null,
        ),
      ),
    );
  }
}
