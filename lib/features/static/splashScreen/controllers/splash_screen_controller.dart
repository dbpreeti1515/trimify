import 'dart:async';

import 'package:desa/utils/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  void _startSplashTimer() {
    Timer(const Duration(seconds: 3), () {
      Get.offAllNamed(Routes
          .ONBORDING_SCREEN); // Replace '/home' with the route to your home screen
    });
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _startSplashTimer();
  }
}
