import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/nutrition/models/approve_food_model.dart';
import 'package:desa/features/nutrition/repository/nutration_repository.dart';
import 'package:get/get.dart';

class ApproveFoodController extends GetxController{
  var approveFoodDataList = Rx<ApproveFoodModel?>(null);
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchApproveFood(String id) async {
    approveFoodDataList.value = null; // Reset FAQ data
    errorMessage.value = ''; // Reset error message
    try {
      isLoading.value = true;
      final ResponseType response = await NutritionRepository().getApproveFood(id);
      if (response.isNotEmpty) {
        approveFoodDataList.value = ApproveFoodModel.fromJson(response);
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

}