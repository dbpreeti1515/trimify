import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  RxDouble currentHeight = 170.0.obs; // Initial height in cm
  RxDouble currentWeight = 70.0.obs; // Initial weight in kg
  RxString heightUnit = 'cm'.obs;
  RxString weightUnit = 'kg'.obs;
  final RxString calculatedBmi = "0.0".obs;
  final RxList<RulerRange> heightRanges = [
    const RulerRange(begin: 0, end: 300, scale: 0.1)
  ].obs; // Wrap the list inside RxList
  final RxList<RulerRange> weightRanges = [
    const RulerRange(begin: 0, end: 300, scale: 0.1)
  ].obs; // Wrap the list inside RxList

  double calculateBMI(
      double weight, String weightUnit, double height, String heightUnit) {
    if (height == 0) {
      return 0; // Return -1 or any other error code to indicate invalid height
    }

    if (weightUnit.toLowerCase() == 'lbs') {
      weight = weight * 0.453592; // Convert pounds to kilograms
    }

    if (heightUnit.toLowerCase() == 'ft') {
      height = height * 0.3048; // Convert feet to meters
    } else if (heightUnit.toLowerCase() == 'cm') {
      height = height / 100; // Convert cm to meters
    }
    double bmi = weight / (height * height);
    return double.parse(bmi.toStringAsFixed(2));
  }

  /// heightANdWeightSection


  /// gender section
  var selectedGender = ''.obs;

  void selectGender(String gender) {
    selectedGender.value = gender;
  }
  /// gender section


  ///targetWeightSection
  final RxDouble currentTargetWeight = 40.0.obs; // RxDouble for reactive value
  final RxList<RulerRange> targetWeightRanges = [
    const RulerRange(begin: 0, end: 300, scale: 0.1)
  ].obs; // Wrap the list inside RxList
  final RxString targetWeightUnit = "kg".obs;


  /// currentShapeSection


  RxString selectedBodyShape = 'Hourglass'.obs;  // Default selection

  void selectBodyShape(String shape) {
    selectedBodyShape.value = shape;
    print("#############");
    selectedBodyShape.refresh();
    // Update the selected body shape
  }



  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    calculatedBmi.value = calculateBMI(currentWeight.value, weightUnit.value,
            currentHeight.value, heightUnit.value)
        .toString();
  }
}
