import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WaveController extends GetxController with GetTickerProviderStateMixin {
  late AnimationController wave1Controller;
  late AnimationController wave2Controller;
  late AnimationController riseController;

  late Animation<double> waveHeightAnimation;
  late Animation<double> containerHeightAnimation;

  final maxWaveHeight = 200.0;
  final maxContainerFactor = 1.0; // Maximum is 100% of screen height
  double currentHeightFactor = 0.50; // Start at 35%

  @override
  void onInit() {
    super.onInit();

    wave1Controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    wave2Controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    riseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    waveHeightAnimation = Tween<double>(begin: 20, end: 20).animate(
      CurvedAnimation(parent: riseController, curve: Curves.easeOut),
    );

    containerHeightAnimation =
        Tween<double>(begin: currentHeightFactor, end: currentHeightFactor)
            .animate(
      CurvedAnimation(parent: riseController, curve: Curves.easeOut),
    );
  }

  void increaseWaterHeight() {
    if (currentHeightFactor >= maxContainerFactor) return;

    final previousHeight = waveHeightAnimation.value; // Save the current height
    final previousFactor =
        containerHeightAnimation.value; // Save the current factor

    currentHeightFactor += 0.1; // Increase by 10%

    riseController.stop();
    riseController.reset();

    waveHeightAnimation = Tween<double>(
      begin: previousHeight, // Use current height as the starting point
      end: currentHeightFactor * maxWaveHeight,
    ).animate(CurvedAnimation(parent: riseController, curve: Curves.easeOut));

    containerHeightAnimation = Tween<double>(
      begin: previousFactor, // Use current factor as the starting point
      end: currentHeightFactor,
    ).animate(CurvedAnimation(parent: riseController, curve: Curves.easeOut));

    riseController.forward();
  }

  @override
  void onClose() {
    wave1Controller.dispose();
    wave2Controller.dispose();
    riseController.dispose();
    super.onClose();
  }
}
