import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/nutrition/models/nutration_all_program_model.dart';
import 'package:desa/features/nutrition/models/search_meal_model.dart';
import 'package:desa/features/nutrition/repository/nutration_repository.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../models/suggestion_model.dart';

class NutritionController extends GetxController
    with SingleGetTickerProviderMixin {
  var isSearchFocused = false.obs;
  var selectedMealType = 'Meal Type'.obs;
  late AnimationController animationController;
  late Animation<double> fadeAnimation;
  late Animation<double> positionAnimation;

  var suggestions = <SuggestionDataModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    getFoodSuggestion();
    animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    fetchNutritionAllPrograms();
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
    getFoodSuggestion();
  }

  void onSearchFocusLost() {
    isSearchFocused.value = false;
    animationController.reverse();
    searchController.clear();
    suggestions.clear();
  }

  void updateMealType(String mealType) {
    selectedMealType.value = mealType;
    fetchSearchMeal(searchController.text);
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }

  var nutritionAllProgramData = Rx<NutritionAllProgramModel?>(null);
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchNutritionAllPrograms() async {
    nutritionAllProgramData.value = null; // Reset FAQ data
    errorMessage.value = ''; // Reset error message
    try {
      isLoading.value = true;

      final ResponseType response =
          await NutritionRepository().getNutritionAllPrograms();
      if (response.isNotEmpty) {
        nutritionAllProgramData.value =
            NutritionAllProgramModel.fromJson(response);
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  TextEditingController searchController = TextEditingController();
  var searchMealData = Rx<SearchMealModel?>(null);
  var isLoadingSearch = false.obs;
  var errorMessageSearch = ''.obs;

  Future<void> fetchSearchMeal(String meal) async {
    searchMealData.value = null; // Reset FAQ data
    errorMessageSearch.value = ''; // Reset error message
    print(searchController.text);
    print("))))))))))))))))))))))))))))))))");
    MapSS query = {
      'meal': meal,
      'meal_type': selectedMealType.value,
    };
    try {
      isLoadingSearch.value = true;

      final ResponseType response =
          await NutritionRepository().searchMeal(query);
      if (response.isNotEmpty) {
        searchMealData.value = SearchMealModel.fromJson(response);
      }

      isLoadingSearch.value = false;
    } catch (e) {
      isLoadingSearch.value = false;
      errorMessageSearch.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  Future<void> addFoodSuggestion(String meal) async {
    // if (suggestions.where((e) => e.title == meal).toList().isNotEmpty) {
    //   return;
    // }
    try {
      final ResponseType response =
          await NutritionRepository().addFoodSuggestion({
        'title': meal,
      });

      if (response.isNotEmpty) {
        await getFoodSuggestion(); // 🔥 refresh suggestions
      }
    } catch (e) {
      debugPrint("Add suggestion error: $e");
    }
  }

  Future<void> getFoodSuggestion() async {
  //  searchMealData.value = null; // Reset FAQ data
    errorMessageSearch.value = ''; // Reset error message
    print(searchController.text);
    print(")))))))))))))))))))))))))))))");

    try {
      isLoadingSearch.value = true;

      final ResponseType response =
          await NutritionRepository().getFoodSuggestion();
      if (response.isNotEmpty) {
        final SuggestionModel model = SuggestionModel.fromJson(response);
        suggestions.assignAll(model.data!);
      }

      isLoadingSearch.value = false;
    } catch (e) {
      isLoadingSearch.value = false;
      errorMessageSearch.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  Future<void> deleteFoodSuggestion(int id) async {
    try {
      await NutritionRepository().deleteFoodSuggestion(id);
      suggestions.removeWhere((e) => e.id == id); // 🔥 instant UI update
    } catch (e) {
      debugPrint("Delete suggestion error: $e");
    }
  }
}
