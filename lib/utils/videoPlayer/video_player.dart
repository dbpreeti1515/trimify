import 'package:chewie/chewie.dart';
import 'package:desa/features/exericesMeditation/controllers/app_video_player_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({
    super.key,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late AppVideoPlayerController controller;
  @override
  void initState() {
    controller = Get.put(AppVideoPlayerController());
    controller.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: controller.initializeVideoPlayerFuture,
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
  }
}
