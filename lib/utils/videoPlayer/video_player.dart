import 'package:chewie/chewie.dart';
import 'package:desa/features/fitness/controllers/app_video_player_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VideoPlayerScreen extends StatelessWidget {
  const VideoPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppVideoPlayerController.instance;
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        // Video Player
        Obx(() {
          if (controller.errorMessage.value != "") {
            return Stack(
              children: [
                // -- Dummy Video Player
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: AppColor.grey.withOpacity(0.4),
                    width: double.infinity,
                    child: Center(
                      child: MyManropeText(
                        text: controller.errorMessage.value,
                        textAlign: TextAlign.center,
                      ),
                    ),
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
                      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: AppColor.white,
                        size: width * 0.045,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
          return FutureBuilder(
            future: controller.initializeVideoPlayerFuture.value,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Chewie(controller: controller.chewieController),
                );
              } else {
                return SizedBox(
                  height: MediaQuery.of(context).size.height * 0.32,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Colors.grey,
                    ),
                  ),
                );
              }
            },
          );
        }),
        // FutureBuilder(
        //   future: controller.initializeVideoPlayerFuture.value,
        //   builder: (context, snapshot) {
        //     if (snapshot.connectionState == ConnectionState.done) {
        //       return AspectRatio(
        //         aspectRatio: 16 / 9,
        //         child: Chewie(controller: controller.chewieController),
        //       );
        //     } else {
        //       return SizedBox(
        //         height: MediaQuery.of(context).size.height * 0.32,
        //         child: const Center(
        //           child: CircularProgressIndicator(
        //             color: Colors.grey,
        //           ),
        //         ),
        //       );
        //     }
        //   },
        // ),
      ],
    );
  }
}
