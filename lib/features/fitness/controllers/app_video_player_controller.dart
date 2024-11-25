import 'dart:async';

import 'package:chewie/chewie.dart';
import 'package:desa/features/fitness/controllers/fitness_session_controller.dart';
import 'package:desa/utils/videoPlayer/custom_video_player_controller.dart';
import 'package:desa/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../../../../utils/extensions/extensions.dart';

class AppVideoPlayerController extends GetxController {
  static AppVideoPlayerController get instance => Get.find();

  // -- Variables
  bool _hasVideoCompleted = false;
  RxString errorMessage = "".obs;
  Rx<Future<void>> initializeVideoPlayerFuture = Future.value().obs;

  @override
  void onClose() {
    _videoPlayerController.removeListener(_videoPlayerListener);
    _videoPlayerController.dispose();
    _chewieController.dispose();
    super.onClose();
  }

  void init(String url) {
    print("Init --- $url");
    videoUrl.value = url;
    // videoUrl.value =
    //     "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4";
    initializeVideoPlayer();
  }

  void play(String url) {
    errorMessage.value = "";
    videoUrl.value = url;

    // Dispose of the previous controller if initialized
    if (_videoPlayerController.value.isInitialized) {
      _videoPlayerController.dispose();
    }

    // Show loading state
    initializeVideoPlayer();
  }

  // -- Variables
  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;
  // late Future<void> _initializeVideoPlayerFuture;
  RxString videoUrl = ''.obs;
  final Rx<Duration> lastPosition = Duration.zero.obs;

  // -- Getters
  ChewieController get chewieController => _chewieController;

  // ---- Helper Functions ----
  void setLastPosition(String resumeTime) {
    if (resumeTime != "0") {
      lastPosition.value = Utils.parseDuration(resumeTime);
      lastPosition.refresh();
    }
  }

  void initializeVideoPlayer() {
    _videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(videoUrl.value));
    initializeVideoPlayerFuture.value =
        _videoPlayerController.initialize().then((_) {
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        allowedScreenSleep: false,
        autoPlay: true,
        looping: false,
        zoomAndPan: true,
        customControls: CustomController(
          backgroundColor: Colors.white.withOpacity(0.2),
          iconColor: Colors.white,
        ),
        errorBuilder: (context, error) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Icon(Icons.error),
              Text(error),
            ],
          ),
        ),
      );
      _videoPlayerController.addListener(_videoPlayerListener);
      update();
    }).onError((error, stackTrace) {
      errorMessage.value = error.toString();
      // MySnackBar.showError(title: error, message: stackTrace.toString());
      ("$error $stackTrace").log("Video Player Controller");
    });
  }

  void _videoPlayerListener() {
    if (_videoPlayerController.value.isPlaying) {
      print("Video is playing");
    } else if (_videoPlayerController.value.isCompleted) {
      if (!_hasVideoCompleted) {
        _hasVideoCompleted = true;
        print("Video has ended");
        FitnessSessionController.instance.playNextVideo();
        completeWatching();
      }
    } else if (_videoPlayerController.value.isBuffering) {
      //  print("Video is buffering");
    } else {
      //  print("Video is paused");
    }
  }

  // --------------------- Pause Video ---------------------
  void pauseVideo() {
    _videoPlayerController.pause();
  }

  // Resume video from last position
  void resumeFromLastPosition(Duration lastPosition) {
    _videoPlayerController.seekTo(lastPosition);
    _videoPlayerController.play();
  }

  // --------------------- Add Continue Watching ---------------------
  Future<void> addContinueWatching() async {}

  // --------------------- Complete Watching ---------------------
  Future<void> completeWatching() async {}
}
