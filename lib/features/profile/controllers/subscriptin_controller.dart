import 'package:desa/features/profile/models/subscriptionModel.dart';
import 'package:desa/features/profile/repository/profile_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/services/stripe_service.dart' show StripePaymentService;
import '../../../utils/components/snackbar/app_snackbar.dart' show AppSnackBar;
import '../../../utils/constants/enum.dart' show SnackbarType;

class SubscriptionController extends GetxController {
  var subscriptionData = Rx<SubscriptionModel?>(null);
  var subscriptionLoading = false.obs;
  var subscriptionErrorMessage = ''.obs;
  ProfileRepository profileRepository = ProfileRepository();
  Future<void> getSubscription() async {
    subscriptionData.value = null; // Reset previous data
    subscriptionErrorMessage.value = ''; // Clear any old error
    try {
      subscriptionLoading.value = true;

      final response = await profileRepository.getSubscriptionForUser();

      if (response.isNotEmpty) {
        subscriptionData.value = SubscriptionModel.fromJson(response);
      }

      subscriptionLoading.value = false;
    } catch (e) {
      subscriptionLoading.value = false;
      subscriptionErrorMessage.value =
      '${e.toString()} Please try again later.';
      print('Error getSubscription: $e');
    }
  }




  final isSubscriptionLoading = false.obs;

  Future<void> handlePayment(BuildContext context, String amount,
      String currency, String planId) async
  {
    isSubscriptionLoading.value = true;

    try {

      final success = await StripePaymentService.instance.makePayment(
        amount: amount,
        currency: currency,
        planId: planId,
        context: context,
      );
      if (success) {

        AppSnackBar.showSnackbar(
            context: context,
            title: "Success",
            message: "Payment successful",
            type: SnackbarType.success);
        await Future.delayed(Duration(seconds: 1));
        getSubscription();


      }
    } catch (e) {
      AppSnackBar.showToast(message: 'Payment failed.');
    } finally {
      isSubscriptionLoading.value = false;
    }
  }



  onInit() {
    super.onInit();
    getSubscription();
  }





  RxBool isLoading = false.obs;

}