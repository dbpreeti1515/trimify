import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/home/model/dietSummeryModel.dart';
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
  RxString selectedQuantity = ''.obs;
  RxInt numberOfServing = 1.obs;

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

  Future<void> addMeal(String mealId, BuildContext context) async {
    selectedQuantity.value = selectedQuantity.replaceAll(RegExp(r'\s|g'), '');

    errorMessageForAddMeal.value = ''; // Reset error message
    // print(quantity);
    print(mealId);
    print("((((((((((((((object))))))))))))))");
    print(selectedMealType.value);
    MapSS body = {
      "meal_id": mealId,
      "quantity": selectedQuantity.value.trim(),
      "meal_type": selectedMealType.value.trim(),
      "servings": numberOfServing.value.toString()
    };

    // MapSS body = {"meal_id": mealId, "quantity": quantity.trim()};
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

          await fetchDietSummaryData();
          await fetchConsumedMealData();
        } else if (status == 'warning') {
          AppSnackBar.showSnackbar(
              type: SnackbarType.warning, title: message, context: context);
        }
      }
    } catch (e) {
      errorMessageForAddMeal.value = '${e.toString()}  Please try again later.';
      print(e);
      print(e.toString());
      print("_____________________________________");
      AppSnackBar.showSnackbar(
          type: SnackbarType.error,
          title: errorMessageForAddMeal.value,
          context: context);
    }
  }

  Future<void> editMeal(String mealId, BuildContext context) async {
    selectedQuantity.value = selectedQuantity.replaceAll(RegExp(r'\s|g'), '');

    errorMessageForAddMeal.value = ''; // Reset error message
    // print(quantity);
    print(mealId);
    print("((((((((((((((object))))))))))))))");

    // MapSS body = {
    //   "quantity": "100",
    //   "meal_type": "Breakfast", //"Breakfast","Lunch","Snacks","Dinner"
    //   "servings" : "2"
    // };
    MapSS body = {
      "quantity": selectedQuantity.value.trim(),
      "meal_type": selectedMealType.value.trim(),
      "servings": numberOfServing.value.toString()
    };

    print(body);
    // MapSS body = {"meal_id": mealId, "quantity": quantity.trim()};
    try {
      final ResponseType response =
          await NutritionDiaryRepository().editMeal(body, mealId);

      if (response.isNotEmpty) {
        String status = response['status']; // Check for the status
        String message = response['message']; // Get the message

        if (status == 'error') {
          AppSnackBar.showSnackbar(
              type: SnackbarType.error, title: message, context: context);
        } else if (status == 'success') {
          AppSnackBar.showSnackbar(
              type: SnackbarType.success, title: message, context: context);
          await fetchConsumedMealData();

          await fetchDietSummaryData();
        }
      }
    } catch (e) {
      errorMessageForAddMeal.value = '${e.toString()}  Please try again later.';
      print(e);
      print(e.toString());
      print("_____________________________________");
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
  final RxString todayDate =
      DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;

  var dietSummaryData = Rx<DietSummaryModel?>(null);
  var isLoadingDietSummary = false.obs;
  var errorMessageDietSummary = ''.obs;

  Future<void> fetchDietSummaryData() async {
    dietSummaryData.value = null; // Reset diet summary data
    errorMessageDietSummary.value = ''; // Reset error message
    try {
      isLoadingDietSummary.value = true;
      MapSS body = {"date": selectedDate.value};

      final ResponseType response =
          await NutritionDiaryRepository().getDietSummaryData(body);
      if (response.isNotEmpty) {
        dietSummaryData.value = DietSummaryModel.fromJson(response);
        if (dietSummaryData.value!.status == 'success' &&
            dietSummaryData.value!.data != null) {
          final data = dietSummaryData.value!.data;
        } else {
          // Handle failure or empty data scenario
        }
      }

      isLoadingDietSummary.value = false;
    } catch (e) {
      isLoadingDietSummary.value = false;
      errorMessageDietSummary.value = '${e.toString()} Please try again later.';
      print('Error fetching diet summary: $e');
    }
  }

  var errorMessageTodayDietSummary = ''.obs;
  var isLoadingTodayDietSummary = false.obs;

  RxList<DietSummary> dietSummaries = <DietSummary>[].obs;

  Future<void> fetchTodayDietSummaryData() async {
    var dietTodaySummaryData = Rx<DietSummaryModel?>(null);
    errorMessageTodayDietSummary.value = ''; // Reset error message
    dietSummaries.clear();
    try {
      isLoadingTodayDietSummary.value = true;
      MapSS body = {"date": todayDate.value};

      final ResponseType response =
          await NutritionDiaryRepository().getDietSummaryData(body);
      if (response.isNotEmpty) {
        dietTodaySummaryData.value = DietSummaryModel.fromJson(response);
        if (dietTodaySummaryData.value!.status == 'success' &&
            dietTodaySummaryData.value!.data != null) {
          final data = dietTodaySummaryData.value!.data;
          print("^^^^^^^^^^^^^^^^^^^^^^^^^^");
          print(data?.calories!.percentage);
          dietSummaries.value = [
            DietSummary(
              title: 'Calories',
              mainContent: '${data?.calories?.consumed}',
              subtitle: '${data?.calories?.goal}',
              progress: _parsePercentage(data?.calories!.percentage),
            ),
            DietSummary(
              title: 'Protein',
              mainContent: '${data!.protein?.consumed}',
              subtitle: '${data.protein?.goal}',
              progress: _parsePercentage(data.protein!.percentage),
            ),
            DietSummary(
              title: 'Fat',
              mainContent: '${data.fat?.consumed}',
              subtitle: '${data.fat?.goal}',
              progress: _parsePercentage(data.fat!.percentage),
            ),
            DietSummary(
              title: 'Carbs',
              mainContent: '${data.carbs?.consumed}',
              subtitle: '${data.carbs?.goal}',
              progress: _parsePercentage(data.carbs!.percentage),
            ),
          ];
        } else {
          // Handle failure or empty data scenario
        }
      }

      isLoadingTodayDietSummary.value = false;
    } catch (e) {
      isLoadingTodayDietSummary.value = false;
      errorMessageTodayDietSummary.value =
          '${e.toString()} Please try again later.';
      print('Error fetching diet summary: $e');
    }
  }
// Helper function to remove the percentage sign and convert to double
  double _parsePercentage(String? percentage) {
    if (percentage != null && percentage.isNotEmpty) {
      // Remove the percentage sign and parse the remaining part as double
      return double.tryParse(percentage.replaceAll('%', '')) ?? 0.0;
    }
    return 0.0;
  }var errorMessageForDeleteMeal = ''.obs;
  var isDeleteMealMeal = false.obs;

  Future<void> deleteConsumedMealData(String id, int index) async {
    errorMessageForDeleteMeal.value = ''; // Reset error message

    try {
      isDeleteMealMeal.value = true;
      final ResponseType response =
          await NutritionDiaryRepository().deleteConsumedMeal(id);

      consumedMealData.value!.data!.removeAt(index);
      consumedMealData.refresh();
      fetchDietSummaryData();
      // fetchConsumedMealData();

      isDeleteMealMeal.value = false;
    } catch (e) {
      isDeleteMealMeal.value = false;
      errorMessageForDeleteMeal.value =
          '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }
}
// class MyNutritionDiaryController extends GetxController with SingleGetTickerProviderMixin {
//   static MyNutritionDiaryController get instance => Get.find();
//
//   // Observables
//   final isSearchFocused = false.obs;
//   final selectedMealType = 'Meal Type'.obs;
//
//   final searchMealData = Rx<SearchMealModelFromProgress?>(null);
//   final isLoadingSearch = false.obs;
//   final errorMessageSearch = ''.obs;
//
//   final consumedMealData = Rx<GetConsumedMealModel?>(null);
//   final isLoadingConsumedMeal = false.obs;
//   final errorMessageConsumedMeal = ''.obs;
//
//   final dietSummaries = <DietSummary>[].obs;
//   final dietSummaryData = Rx<DietSummaryModel?>(null);
//   final isLoadingDietSummary = false.obs;
//   final errorMessageDietSummary = ''.obs;
//
//   final errorMessageForAddMeal = ''.obs;
//
//   final selectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;
//
//   // Animations
//   late final AnimationController animationController;
//   late final Animation<double> fadeAnimation;
//   late final Animation<double> positionAnimation;
//
//   // Controllers
//   final TextEditingController searchController = TextEditingController();
//
//   @override
//   void onInit() {
//     super.onInit();
//
//     // Initialize animations
//     animationController = AnimationController(
//       duration: const Duration(milliseconds: 400),
//       vsync: this,
//     );
//
//     fadeAnimation = Tween<double>(begin: 1, end: 0).animate(
//       CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
//     );
//
//     positionAnimation = Tween<double>(begin: 0.12, end: 0).animate(
//       CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
//     );
//   }
//
//   // Clean up resources
//   @override
//   void onClose() {
//     animationController.dispose();
//     searchController.dispose();
//     super.onClose();
//   }
//
//   // Search-related methods
//   void onSearchTap() {
//     isSearchFocused.value = true;
//     animationController.forward();
//     fetchSearchMeal(searchController.text);
//   }
//
//   void onSearchFocusLost() {
//     isSearchFocused.value = false;
//     animationController.reverse();
//     searchController.clear();
//   }
//
//   Future<void> fetchSearchMeal(String meal) async {
//     _resetState(searchMealData, isLoadingSearch, errorMessageSearch);
//
//     try {
//       final response = await NutritionDiaryRepository().getSearchMeal({'meal': meal});
//       if (response.isNotEmpty) {
//         searchMealData.value = SearchMealModelFromProgress.fromJson(response);
//       }
//     } catch (e) {
//       _handleError(e, isLoadingSearch, errorMessageSearch, 'Error fetching search meal');
//     }
//   }
//
//   // Meal addition
//   Future<void> addMeal(String quantity, String mealId, BuildContext context) async {
//     errorMessageForAddMeal.value = '';
//
//     try {
//       final response = await NutritionDiaryRepository().addMeal({"meal_id": mealId, "quantity": quantity});
//       if (response.isNotEmpty) {
//         final status = response['status'];
//         final message = response['message'];
//
//         if (status == 'error') {
//           _showSnackbar(SnackbarType.warning, message, context);
//         } else if (status == 'success') {
//           _showSnackbar(SnackbarType.success, message, context);
//           fetchDietSummaryData();
//           fetchConsumedMealData();
//         }
//       }
//     } catch (e) {
//       _handleError(e, null, errorMessageForAddMeal, 'Error adding meal');
//       _showSnackbar(SnackbarType.error, errorMessageForAddMeal.value, context);
//     }
//   }
//
//   // Fetch consumed meal data
//   Future<void> fetchConsumedMealData() async {
//     _resetState(consumedMealData, isLoadingConsumedMeal, errorMessageConsumedMeal);
//
//     try {
//       final response = await NutritionDiaryRepository().getConsumedMealData();
//       if (response.isNotEmpty) {
//         consumedMealData.value = GetConsumedMealModel.fromJson(response);
//       }
//     } catch (e) {
//       _handleError(e, isLoadingConsumedMeal, errorMessageConsumedMeal, 'Error fetching consumed meal data');
//     }
//   }
//
//   // Fetch diet summary data
//   Future<void> fetchDietSummaryData() async {
//     _resetState(dietSummaryData, isLoadingDietSummary, errorMessageDietSummary);
//     dietSummaries.clear();
//
//     try {
//       final response = await NutritionDiaryRepository().getDietSummaryData({"date": selectedDate.value});
//       if (response.isNotEmpty) {
//         dietSummaryData.value = DietSummaryModel.fromJson(response);
//
//         if (dietSummaryData.value!.status == 'success' && dietSummaryData.value!.data != null) {
//           _parseDietSummaryData(dietSummaryData.value!.data);
//         }
//       }
//     } catch (e) {
//       _handleError(e, isLoadingDietSummary, errorMessageDietSummary, 'Error fetching diet summary');
//     }
//   }
//
//   // Helper methods
//   void _resetState(Rx<dynamic> data, RxBool isLoading, RxString errorMessage) {
//     data.value = null;
//     errorMessage.value = '';
//     isLoading.value = true;
//   }
//
//   void _handleError(dynamic error, RxBool? isLoading, RxString errorMessage, String logMessage) {
//     if (isLoading != null) isLoading.value = false;
//     errorMessage.value = '${error.toString()} Please try again later.';
//     print('$logMessage: $error');
//   }
//
//   void _showSnackbar(SnackbarType type, String message, BuildContext context) {
//     AppSnackBar.showSnackbar(type: type, title: message, context: context);
//   }
//
//   void _parseDietSummaryData(var data) {
//     if (data != null) {
//       dietSummaries.value = [
//         DietSummary(
//           title: 'Protein',
//           mainContent: '${data.protein?.consumed}',
//           subtitle: 'Goal: ${data.protein?.goal}',
//           progress: _parsePercentage(data.protein?.percentage),
//         ),
//         DietSummary(
//           title: 'Fat',
//           mainContent: '${data.fat?.consumed}',
//           subtitle: 'Goal: ${data.fat?.goal}',
//           progress: _parsePercentage(data.fat?.percentage),
//         ),
//         DietSummary(
//           title: 'Carbs',
//           mainContent: '${data.carbs?.consumed}',
//           subtitle: 'Goal: ${data.carbs?.goal}',
//           progress: _parsePercentage(data.carbs?.percentage),
//         ),
//         DietSummary(
//           title: 'Calories',
//           mainContent: '${data.calories?.consumed}',
//           subtitle: 'Goal: ${data.calories?.goal}',
//           progress: _parsePercentage(data.calories?.percentage),
//         ),
//       ];
//     }
//   }
//
//   double _parsePercentage(String? percentage) {
//     if (percentage != null && percentage.isNotEmpty) {
//       return double.tryParse(percentage.replaceAll('%', '')) ?? 0.0;
//     }
//     return 0.0;
//   }
// }
