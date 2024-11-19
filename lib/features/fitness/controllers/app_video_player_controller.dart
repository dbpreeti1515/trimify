import 'dart:async';

import 'package:chewie/chewie.dart';
import 'package:desa/utils/videoPlayer/custom_video_player_controller.dart';
import 'package:desa/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../../../../utils/extensions/extensions.dart';

class AppVideoPlayerController extends GetxController {
  static AppVideoPlayerController get instance => Get.find();

  // Timer? _continueWatchingTimer;
  bool _hasVideoCompleted = false;

  @override
  void onClose() {
    // _stopContinueWatchingTimer();
    _videoPlayerController.removeListener(_videoPlayerListener);
    _videoPlayerController.dispose();
    _chewieController.dispose();
    // videoController.setResumeVideo(false);
    super.onClose();
  }

  void init(
      //String url,
      // String? resumeTime,
      ) {
    // videoUrl.value = url;
    videoUrl.value =
        "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4";
    // TODO ==  setLastPosition(resumeTime!);
    initializeVideoPlayer();
  }

  // -- Variables
  late VideoPlayerController _videoPlayerController;
  late ChewieController _chewieController;
  late Future<void> _initializeVideoPlayerFuture;
  RxString videoUrl = ''.obs;
  final Rx<Duration> lastPosition = Duration.zero.obs;

  // -- Getters
  Future<void> get initializeVideoPlayerFuture => _initializeVideoPlayerFuture;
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
    _initializeVideoPlayerFuture =
        _videoPlayerController.initialize().then((_) {
      // resumeFromLastPosition(lastPosition.value);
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
      // MySnackBar.showError(title: error, message: stackTrace.toString());
      ("$error $stackTrace").log("Video Player Controller");
    });
  }

  void _videoPlayerListener() {
    if (_videoPlayerController.value.isPlaying) {
      print("Video is playing");
      // _startContinueWatchingTimer();
    } else if (_videoPlayerController.value.isCompleted) {
      if (!_hasVideoCompleted) {
        _hasVideoCompleted = true;
        print("Video has ended");
        // _stopContinueWatchingTimer();
        completeWatching();
      }
    } else if (_videoPlayerController.value.isBuffering) {
      //  print("Video is buffering");
    } else {
      //  print("Video is paused");
      addContinueWatching();
      // _stopContinueWatchingTimer();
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
  Future<void> addContinueWatching() async {
    // final body = {
    //   'video_id': videoController.selectedVideoId.value.toString(),
    //   'resume_time': _videoPlayerController.value.position
    //       .toString()
    //       .split('.')[0]
    //       .toString(),
    //   "status": "watching",
    // };
    // if (body['resume_time'] == "0:00:00") return;
    // await _continueWatchingController.addContinueWatching(body);
  }

  // --------------------- Complete Watching ---------------------
  Future<void> completeWatching() async {
    // final body = {
    //   'video_id': videoController.selectedVideoId.value.toString(),
    //   'resume_time': _videoPlayerController.value.position.toString(),
    //   "status": "finish",
    // };
    // await _continueWatchingController.addContinueWatching(body);
  }

  // --------------------- Continue Watching Timer ---------------------
  // void _startContinueWatchingTimer() {
  //   if (_continueWatchingTimer == null || !_continueWatchingTimer!.isActive) {
  //     _continueWatchingTimer =
  //         Timer.periodic(const Duration(seconds: 3), (timer) {
  //       addContinueWatching();
  //     });
  //   }
  // }

  // --------------------- Stop Continue Watching Timer ---------------------
  void _stopContinueWatchingTimer() {
    // if (_continueWatchingTimer != null) {
    //   _continueWatchingTimer!.cancel();
    //   _continueWatchingTimer = null;
    // }
  }
}
