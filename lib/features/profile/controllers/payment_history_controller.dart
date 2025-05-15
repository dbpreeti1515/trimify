import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/profile/models/payment_history_model.dart';
import 'package:desa/features/profile/repository/profile_repository.dart';
import 'package:get/get.dart';

class PaymentHistoryController extends GetxController {


  var paymentHistoryData = Rx<PaymentHistoryModel?>(null);
  var isLoading = false.obs;
  var errorMessage = ''.obs;



  // Fetch FAQ data
  Future<void> fetchPaymentHistory() async {
    paymentHistoryData.value = null; // Reset FAQ data
    errorMessage.value = ''; // Reset error message
    try {
      isLoading.value = true;

      // Fetch data from the repository
      final ResponseType response = await ProfileRepository().fetchPaymentHistory();
      if (response.isNotEmpty) {
        paymentHistoryData.value = PaymentHistoryModel.fromJson(response);
      }



      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Failed to fetch FAQs. Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchPaymentHistory();
  }
}