import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/progress/models/diet_summery_model.dart';
import 'package:desa/features/progress/models/get_consumed_meal_model.dart';
import 'package:desa/features/progress/models/search_meal_model.dart';
import 'package:desa/features/progress/repository/nutrition_diary_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
    fetchSearchMeal(searchController.text);
  }

  void onSearchFocusLost() {
    isSearchFocused.value = false;
    animationController.reverse();
    searchController.clear();
  }

  // void updateMealType(String mealType) {
  //   selectedMealType.value = mealType;
  // }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }

  TextEditingController searchController = TextEditingController();
  var searchMealData = Rx<SearchMealModelFromProgress?>(null);
  var isLoadingSearch = false.obs;
  var errorMessageSearch = ''.obs;

  Future<void> fetchSearchMeal(String meal) async {
    searchMealData.value = null; // Reset FAQ data
    errorMessageSearch.value = ''; // Reset error message
    MapSS query = {
      'meal': meal,
    };
    try {
      isLoadingSearch.value = true;
      final ResponseType response =
          await NutritionDiaryRepository().getSearchMeal(query);
      if (response.isNotEmpty) {
        searchMealData.value = SearchMealModelFromProgress.fromJson(response);
      }

      isLoadingSearch.value = false;
    } catch (e) {
      isLoadingSearch.value = false;
      errorMessageSearch.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  var errorMessageForAddMeal = ''.obs;

  Future<void> addMeal(
      String quantity, String mealId, BuildContext context) async {
    errorMessageForAddMeal.value = ''; // Reset error message
    MapSS body = {"meal_id": mealId, "quantity": quantity};
    try {
      final ResponseType response =
          await NutritionDiaryRepository().addMeal(body);

      if (response.isNotEmpty) {
        String status = response['status']; // Check for the status
        String message = response['message']; // Get the message

        if (status == 'error') {
          AppSnackBar.showSnackbar(
              type: SnackbarType.warning, title: message, context: context);
        } else if (status == 'success') {
          AppSnackBar.showSnackbar(
              type: SnackbarType.success, title: message, context: context);
        }
      }
    } catch (e) {
      errorMessageForAddMeal.value = '${e.toString()}  Please try again later.';
      AppSnackBar.showSnackbar(
          type: SnackbarType.error,
          title: errorMessageForAddMeal.value,
          context: context);
    }
  }

  var consumedMealData = Rx<GetConsumedMealModel?>(null);
  var isLoadingConsumedMeal = false.obs;
  var errorMessageConsumedMeal = ''.obs;

  Future<void> fetchConsumedMealData() async {
    consumedMealData.value = null; // Reset FAQ data
    errorMessageConsumedMeal.value = ''; // Reset error message

    try {
      isLoadingConsumedMeal.value = true;
      final ResponseType response =
          await NutritionDiaryRepository().getConsumedMealData();
      if (response.isNotEmpty) {
        consumedMealData.value = GetConsumedMealModel.fromJson(response);
      }

      isLoadingConsumedMeal.value = false;
    } catch (e) {
      isLoadingConsumedMeal.value = false;
      errorMessageConsumedMeal.value =
          '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  final RxString selectedDate =
      DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;

  var dietSummaryData = Rx<DietSummaryModel?>(null);
  var isLoadingDietSummary = false.obs;
  var errorMessageDietSummary = ''.obs;

  Future<void> fetchDietSummaryData() async {
    dietSummaryData.value = null; // Reset diet summary data
    errorMessageDietSummary.value = ''; // Reset error message

    try {
      print(selectedDate.value);
      isLoadingDietSummary.value = true;
      MapSS body = {"date": selectedDate.value};
      final ResponseType response =
          await NutritionDiaryRepository().getDietSummaryData(body);
      if (response.isNotEmpty) {
        dietSummaryData.value = DietSummaryModel.fromJson(response);
      }


          isLoadingDietSummary.value = false;
    } catch (e) {
      isLoadingDietSummary.value = false;
      errorMessageDietSummary.value =
          '${e.toString()}  Please try again later.';
      print('Error fetching diet summary: $e');
    }
  }
}
