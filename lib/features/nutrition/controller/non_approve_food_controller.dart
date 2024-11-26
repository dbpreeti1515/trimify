import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/nutrition/models/approve_food_model.dart';
import 'package:desa/features/nutrition/repository/nutration_repository.dart';
import 'package:get/get.dart';

class NonApproveFoodController extends GetxController{
  var nonApproveFoodDataList = Rx<ApproveFoodModel?>(null);
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchNonApproveFood(String id) async {
    nonApproveFoodDataList.value = null; // Reset FAQ data
    errorMessage.value = ''; // Reset error message
    try {
      isLoading.value = true;
      final ResponseType response = await NutritionRepository().getNonApproveFood(id);
      if (response.isNotEmpty) {
        nonApproveFoodDataList.value = ApproveFoodModel.fromJson(response);
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

}