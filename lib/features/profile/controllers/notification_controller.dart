import 'package:desa/data/datasources/remote/api_call_handler.dart';
import 'package:desa/features/authentication/controllers/auth_controller.dart';
import 'package:desa/features/profile/repository/notification_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';

class NotificationController extends GetxController {
  static NotificationController get instance => Get.find();

  BuildContext context;
  NotificationController(this.context);

  // -- Variables
  final _repo = NotificationRepository();
  final authController = AuthController.instance;
  final apiCallHandler = ApiCallHandler();

  final _isLoading = false.obs;
  final _erroMessage = "".obs;
  final _viewAllLogs = false.obs;

  // -- Getter
  bool get isLoading => _isLoading.value;
  String get errorMessage => _erroMessage.value;
  bool get viewAllLogs => _viewAllLogs.value;

  // -- Helper Functions
  void toogleViewAllLogs() {
    _viewAllLogs.value = !_viewAllLogs.value;
  }

  void toogleNotificationStatus(Map<String, dynamic> data) {
    authController.toggleNotification();
  }

  // -- API Functions
  Future<void> fetchWaterGoal(BuildContext context) async {
    // -- Start Overlay Loading
    context.loaderOverlay.show();
    await apiCallHandler.apiHandler(
      context: context,
      apiCall: () => _repo.toggle(),
      onSuccess: (result) => toogleNotificationStatus(result),
      errorMessage: _erroMessage,
      isLoading: _isLoading,
    );
    if (context.mounted) context.loaderOverlay.hide();
  }
}
