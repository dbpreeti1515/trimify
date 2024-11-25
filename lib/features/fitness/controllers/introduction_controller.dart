import 'package:desa/data/datasources/remote/api_call_handler.dart';
import 'package:desa/features/fitness/models/introduction_model.dart';
import 'package:desa/features/fitness/repositories/introduction_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IntroductionController extends GetxController {
  static IntroductionController get instance => Get.find();

  // -- Variables
  final apiCallHandler = ApiCallHandler();
  final _repo = IntroductionRepository();
  final _introduction = IntroductionModel().obs;
  final _isLoading = false.obs;
  RxString errorMessage = "".obs;

  // -- Getter
  IntroductionModel get introduction => _introduction.value;
  bool get isLoading => _isLoading.value;

  // -- Functions
  void setLoading(bool loading) {
    _isLoading.value = loading;
  }

  void setIntroduction(Map<String, dynamic> data) {
    final intro = IntroductionModel.fromJson(data['data']);
    _introduction.value = intro;
  }

  void resetIntroduction() {
    _introduction.value = IntroductionModel.empty();
    errorMessage.value = "";
  }

  // -- API
  Future<void> fetchIntroduction(BuildContext context, String id) async {
    if (id.isEmpty) {
      errorMessage.value = "Invalid Introduction ID.";
      return;
    }
    resetIntroduction();
    await apiCallHandler.apiHandler(
      context: context,
      apiCall: () => _repo.introduction(id),
      onSuccess: (result) => setIntroduction(result),
      errorMessage: errorMessage,
      isLoading: _isLoading,
    );

    // print(introduction.toString());
  }
}
