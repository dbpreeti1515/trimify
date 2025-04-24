import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:get/get.dart';

class RulerPickerController extends GetxController {
  // Observable for current value
  RxDouble currentValue = 40.0.obs;


  // Ruler ranges
  RxList<RulerRange> ranges = const [RulerRange(begin: 0, end: 300, scale: 0.1)].obs;


  @override
  void onInit() {
    super.onInit();

    // Initialize with the current value
  }

  // Method to update value
  void updateValue(double value) {
    currentValue.value = value; // Update observable value
  }
}