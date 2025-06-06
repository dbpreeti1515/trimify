import 'package:desa/data/datasources/remote/api_call_handler.dart';
import 'package:desa/features/authentication/controllers/auth_controller.dart';
import 'package:desa/features/profile/repository/notification_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:desa/utils/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';

class NotificationController extends GetxController {
  static NotificationController get instance => Get.find();

  BuildContext context;
  NotificationController(this.context);

  @override
  void onInit() {
    setInitial();
    super.onInit();
  }

  // -- Variables
  final _repo = NotificationRepository();
  final authController = AuthController.instance;
  final apiCallHandler = ApiCallHandler();

  final _isLoading = false.obs;
  final _erroMessage = "".obs;
  final _isNotificationOn = false.obs;

  // -- Getter
  bool get isLoading => _isLoading.value;
  String get errorMessage => _erroMessage.value;
  bool get isNotificationOn => _isNotificationOn.value;

  // -- Helper Functions
  // -- SetInitial State of Notifcation
  void setInitial() {
    _isNotificationOn.value = authController.user.notificationStatus ?? false;
    authController.user.notificationStatus!.log("Notification User stus");
    _erroMessage.value = "";
  }

  void toogleNotificationStatus(Map<String, dynamic> data) {


    AppSnackBar.showSnackbar(
      context: context,
      title: "Success",
      message: data['message'],
    );
    authController.toggleNotification();

    _isNotificationOn.value = !_isNotificationOn.value;
  }




// Reactive variables to hold data
  RxBool notificationLoading = false.obs;      // To track the loading state
  RxString notificationErrorMessage = ''.obs;  // To hold any error message
  RxBool notificationStatus = false.obs;       // To track if notifications are enabled or disabled


  Future<void> toggleNotification(BuildContext context) async {
    notificationLoading.value = true; // Start loading indicator

    print("-------------*/*********************///8/*////*////*//////////////////*/*/*/*/*/*/**/*");
    notificationErrorMessage.value = ''; // Clear previous error
    try {
      context.loaderOverlay.show();  // Show the loader

      final response = await _repo.toggle();  // Your API call to toggle notification
      print("Response from toggleNotification: $response");

      if (response.isNotEmpty && response['status'] == 'success') {
        // Check if status is success before toggling the notification
        notificationStatus.value = !notificationStatus.value;
        print('Notification status updated: ${notificationStatus.value}');

        // Show success message
        AppSnackBar.showSnackbar(
          context: context,
          title: "Success",
          message: response['message'],  // Assuming message is in the response
        );
      } else {
        // If status is not success, show the error message
        notificationErrorMessage.value = response['message'] ?? 'An unknown error occurred';
        AppSnackBar.showSnackbar(
          type: SnackbarType.error,
          context: context,
          title: "Failed",
          message: notificationErrorMessage.value,
        );
      }
    } catch (e) {
      // Handle any errors during the API call
      notificationErrorMessage.value = '${e.toString()} Please try again later.';
      print('Error toggleNotification: $e');

      AppSnackBar.showSnackbar(
        context: context,
        title: "Error",
        message: notificationErrorMessage.value,
      );
    } finally {
      notificationLoading.value = false;  // Stop loading indicator
      context.loaderOverlay.hide();  // Hide the loader
    }
  }

  // -- API Functions
  Future<void> toogleNotification(BuildContext con) async {
    try {
      // -- Start Overlay Loading
      con.loaderOverlay.show();
      await apiCallHandler.apiHandler(
        context: con,
        apiCall: () => _repo.toggle(),
        onSuccess: (result) => toogleNotificationStatus(result),
        errorMessage: _erroMessage,
        isLoading: _isLoading,
      );
      if (con.mounted) con.loaderOverlay.hide();
    } catch (error, stackTrace) {
      // print(data)

      "error $error, stackTrace $stackTrace".log();
    }
  }

  Future<void> fetchNotifcations() async {
    await apiCallHandler.apiHandler(
      context: context,
      apiCall: () => _repo.fetchNotifications(),
      onSuccess: (result) => toogleNotificationStatus(result),
      errorMessage: _erroMessage,
      isLoading: _isLoading,
    );
  }
}
