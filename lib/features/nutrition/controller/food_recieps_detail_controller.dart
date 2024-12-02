import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/nutrition/models/food_recieps_detail_model.dart';
import 'package:get/get.dart';

import '../repository/nutration_repository.dart';

class FoodRecipesDetailController extends GetxController {
  var foodRecipesFoodData = Rx<FoodRecipesDetailModel?>(null);
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchFoodRecipesFood(String id) async {
    foodRecipesFoodData.value = null; // Reset FAQ data
    errorMessage.value = ''; // Reset error message
    try {
      isLoading.value = true;
      final ResponseType response = await NutritionRepository().getFoodRecipesDetail(id);
      if (response.isNotEmpty) {
        foodRecipesFoodData.value = FoodRecipesDetailModel.fromJson(response);
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }
}