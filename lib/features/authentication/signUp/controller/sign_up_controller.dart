import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
class SignUpController extends GetxController {

  // ===================== Height and Weight Section ====================
  RxDouble currentHeight = 170.0.obs; // Initial height in cm
  RxDouble currentWeight = 70.0.obs; // Initial weight in kg
  RxString heightUnit = 'cm'.obs;
  RxString weightUnit = 'kg'.obs;
  final RxString calculatedBmi = "0.0".obs;

  final RxList<RulerRange> heightRanges = [
    const RulerRange(begin: 0, end: 300, scale: 0.1)
  ].obs; // Range for height

  final RxList<RulerRange> weightRanges = [
    const RulerRange(begin: 0, end: 300, scale: 0.1)
  ].obs; // Range for weight

  // BMI Calculation
  double calculateBMI(double weight, String weightUnit, double height, String heightUnit) {
    if (height == 0) {
      return 0; // Return 0 for invalid height
    }

    // Convert weight to kg if in lbs
    if (weightUnit.toLowerCase() == 'lbs') {
      weight = weight * 0.453592;
    }

    // Convert height to meters based on the unit
    if (heightUnit.toLowerCase() == 'ft') {
      height = height * 0.3048; // feet to meters
    } else if (heightUnit.toLowerCase() == 'cm') {
      height = height / 100; // cm to meters
    }
    double bmi = weight / (height * height); // BMI formula
    return double.parse(bmi.toStringAsFixed(2)); // Return BMI with 2 decimal precision
  }

  // ===================== Gender Selection Section ====================
  var selectedGender = ''.obs;

  // Method to select gender
  void selectGender(String gender) {
    selectedGender.value = gender;
    print(gender); // Debug print statement
  }

  // ===================== Target Weight Section =======================
  final RxDouble currentTargetWeight = 40.0.obs; // Target weight in kg
  final RxList<RulerRange> targetWeightRanges = [
    const RulerRange(begin: 0, end: 300, scale: 0.1)
  ].obs; // Range for target weight
  final RxString targetWeightUnit = "kg".obs; // Target weight unit

  // ===================== Body Shape Selection Section =================
  RxString selectedBodyShape = 'Hourglass'.obs; // Default body shape selection

  // Desired Body Shape Selection Section ============================
  RxString selectedDesiredBodyShape = 'Hourglass'.obs; // Default selection

  void selectDesiredBodyShape(String shape) {
    selectedDesiredBodyShape.value = shape;
    selectedDesiredBodyShape.refresh(); // Refresh the selected body shape
  }

  // ===================== Weight History Section =======================
  RxString selectedWeightHistory = ''.obs;

  // ===================== Fluid Restriction Section =====================
  RxString selectedFluidRestriction = ''.obs;

  // ===================== Fitness Level Section =======================
  RxString selectedFitnessLevel = ''.obs;

  // ===================== Daily Activity Level Section =================
  RxString selectedActivityLevel = ''.obs;

  // ===================== Vegetarian Preference Section =================
  RxString selectedVegetarian = ''.obs;

  // ===================== Personal Details Section =======================
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  // ===================== Lifecycle Method ==============================
  @override
  void onInit() {
    super.onInit();

    // Calculate BMI when the controller is initialized
    calculatedBmi.value = calculateBMI(
      currentWeight.value,
      weightUnit.value,
      currentHeight.value,
      heightUnit.value,
    ).toString();
  }
}

// class SignUpController extends GetxController {
//   RxDouble currentHeight = 170.0.obs; // Initial height in cm
//   RxDouble currentWeight = 70.0.obs; // Initial weight in kg
//   RxString heightUnit = 'cm'.obs;
//   RxString weightUnit = 'kg'.obs;
//   final RxString calculatedBmi = "0.0".obs;
//   final RxList<RulerRange> heightRanges = [
//     const RulerRange(begin: 0, end: 300, scale: 0.1)
//   ].obs; // Wrap the list inside RxList
//   final RxList<RulerRange> weightRanges = [
//     const RulerRange(begin: 0, end: 300, scale: 0.1)
//   ].obs; // Wrap the list inside RxList
//
//   double calculateBMI(
//       double weight, String weightUnit, double height, String heightUnit) {
//     if (height == 0) {
//       return 0; // Return -1 or any other error code to indicate invalid height
//     }
//
//     if (weightUnit.toLowerCase() == 'lbs') {
//       weight = weight * 0.453592; // Convert pounds to kilograms
//     }
//
//     if (heightUnit.toLowerCase() == 'ft') {
//       height = height * 0.3048; // Convert feet to meters
//     } else if (heightUnit.toLowerCase() == 'cm') {
//       height = height / 100; // Convert cm to meters
//     }
//     double bmi = weight / (height * height);
//     return double.parse(bmi.toStringAsFixed(2));
//   }
//
//   /// heightANdWeightSection
//
//
//   /// gender section
//   var selectedGender = ''.obs;
//
//   void selectGender(String gender) {
//     selectedGender.value = gender;
//     print(gender);
//   }
//   /// gender section
//
//
//   ///targetWeightSection
//   final RxDouble currentTargetWeight = 40.0.obs; // RxDouble for reactive value
//   final RxList<RulerRange> targetWeightRanges = [
//     const RulerRange(begin: 0, end: 300, scale: 0.1)
//   ].obs; // Wrap the list inside RxList
//   final RxString targetWeightUnit = "kg".obs;
//
//
//   /// currentShapeSection
//
//
//   RxString selectedBodyShape = 'Hourglass'.obs;  // Default selection
//
//
//
//
//   ///desiredShapeSection
//
//   RxString selectedDesiredBodyShape = 'Hourglass'.obs;  // Default selection
//
//   void selectDesiredBodyShape(String shape) {
//     selectedDesiredBodyShape.value = shape;
//     selectedDesiredBodyShape.refresh();
//     // Update the selected body shape
//   }
//
//
//   /// idealWeightSwction
//
//
//   RxString selectedWeightHistory = ''.obs;
//
//
//
//
//
//
//
//
//
//   /// selectedFluidRestriction
//
//   RxString selectedFluidRestriction = ''.obs;
//
//
//   /// selectedFitnessLevelSection
//
//   RxString selectedFitnessLevel = ''.obs;
//
//   /// dailyActivityLevelSection
//
//   RxString selectedActivityLevel = ''.obs;
//
//   /// areYouVegetarianSection
//   RxString selectedVegetarian = ''.obs;
//
//
//
//   /// personalDetailsSection
//
//   TextEditingController firstNameController = TextEditingController();
//   TextEditingController lastNameController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   TextEditingController confirmPasswordController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//
//   @override
//   void onInit() {
//     // TODO: implement onInit
//     super.onInit();
//     calculatedBmi.value = calculateBMI(currentWeight.value, weightUnit.value,
//             currentHeight.value, heightUnit.value)
//         .toString();
//   }
// }
