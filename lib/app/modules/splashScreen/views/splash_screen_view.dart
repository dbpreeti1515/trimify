import 'package:desa/utils/constants/colors.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
   SplashScreenView({super.key});
   @override
  SplashScreenController controller = Get.put(SplashScreenController());
   @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColor.primaryColor3,
      body:  Center(
        child: Image.asset('assets/onbordingScreen/DC Logo.png')
      ),
    );
  }
}
