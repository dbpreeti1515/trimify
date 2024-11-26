import 'package:chewie/chewie.dart';
import 'package:desa/utils/videoPlayer/app_video_player_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/videoPlayer/video_player_back_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VideoPlayerScreen extends StatelessWidget {
  const VideoPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppVideoPlayerController.instance;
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
                const VideoPlayerBackButton(),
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
                return const AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Center(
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
