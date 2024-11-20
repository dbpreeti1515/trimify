import 'package:get/get.dart';
import 'package:flutter/material.dart';

class MyNutritionDiaryController extends GetxController
    with SingleGetTickerProviderMixin {
  static MyNutritionDiaryController get instance => Get.find();
  var isSearchFocused = false.obs;
  var selectedMealType = 'Meal Type'.obs;
  late AnimationController animationController;
  late Animation<double> fadeAnimation;
  late Animation<double> positionAnimation;

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    fadeAnimation = Tween<double>(begin: 1, end: 0).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeInOut,
    ));
    positionAnimation = Tween<double>(begin: 0.12, end: 0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
  }

  void onSearchTap() {
    isSearchFocused.value = true;
    animationController.forward();
  }

  void onSearchFocusLost() {
    isSearchFocused.value = false;
    animationController.reverse();
  }

  void updateMealType(String mealType) {
    selectedMealType.value = mealType;
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
