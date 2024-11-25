import 'package:desa/data/datasources/remote/api_call_handler.dart';
import 'package:desa/features/fitness/controllers/app_video_player_controller.dart';
import 'package:desa/features/fitness/models/fitness_session_model.dart';
import 'package:desa/features/fitness/repositories/fitness_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class FitnessSessionController extends GetxController {
  static FitnessSessionController get instance => Get.find();

  @override
  void onInit() {
    Get.put(AppVideoPlayerController());
    super.onInit();
  }

  // -- Variables
  final apiCallHandler = ApiCallHandler();
  final _repo = FitnessRepository();
  final _session = FitnessSession.empty().obs;
  final _isLoading = false.obs;
  final _sessionErrorMessage = "".obs;
  RxInt selectedStep = 0.obs;

  // -- Getters
  FitnessSession get session => _session.value;
  String get sessionErrorMesssage => _sessionErrorMessage.value;
  bool get isLoading => _isLoading.value;

  // -- Reset Methods
  void resetSession() {
    _session.value = FitnessSession.empty();
    _sessionErrorMessage.value = "";
  }

  // -- Set Methods
  void setSession(Map<String, dynamic> data) {
    final session = FitnessSession.fromJson(data['data']);
    _session.value = session;
  }

  void setLoading(bool val) {
    _isLoading.value = val;
  }

  void setSelectedStep(int index) {
    selectedStep.value = index;
  }

  void changeVideo(int index) {
    setSelectedStep(index);

    // "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
    // "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4"

    AppVideoPlayerController.instance
        .play(session.steps?.stepsPrograms?[index].video ?? "");
  }

  void playNextVideo() {
    final videoList = session.steps?.stepsPrograms;
    // Find the index of the current video
    final currentIndex = selectedStep.value;

    // Check if there is a next video
    if (currentIndex != -1 && currentIndex < videoList!.length - 1) {
      // Get the next video's URL
      final nextVideoUrl = videoList[currentIndex + 1].video;

      // Play the next video
      AppVideoPlayerController.instance.play(nextVideoUrl!);
      setSelectedStep(currentIndex + 1);
    }
    // else {
    // No next video, do nothing
    //   print("No next video available.");
    // }
  }

  final loading = false.obs;

  // -- API Calls
  Future<void> fetchSession(BuildContext context, String id) async {
    try {
      if (id.isEmpty) {
        _sessionErrorMessage.value = "Invalid Session ID.";
        return;
      }
      resetSession();
      setLoading(true);
      await apiCallHandler.apiHandler(
        context: context,
        apiCall: () => _repo.session(id),
        onSuccess: (result) => setSession(result),
        errorMessage: _sessionErrorMessage,
        isLoading: loading,
      );
      final vc = Get.put(AppVideoPlayerController());
      vc.init(session.steps?.stepsPrograms?[selectedStep.value].video ?? "");
    } catch (_) {
    } finally {
      setLoading(false);
    }
  }
}
