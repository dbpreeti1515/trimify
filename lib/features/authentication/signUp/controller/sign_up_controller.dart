import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/data/notificationSection/NotificationService.dart';
import 'package:desa/data/services/setTimeZone.dart';
import 'package:desa/data/services/stripe_service.dart';
import 'package:desa/features/profile/models/subscriptionModel.dart';
import 'package:desa/features/authentication/models/user_model.dart';
import 'package:desa/features/authentication/repositories/auth_repo.dart';
import 'package:desa/features/nutrition/models/nutration_all_program_model.dart';
import 'package:desa/features/nutrition/models/nutrition_program_model.dart';
import 'package:desa/features/nutrition/repository/nutration_repository.dart';
import 'package:desa/features/profile/repository/profile_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../data/datasources/local/user_prefrence.dart';
import '../../../../utils/constants/enum.dart' show SnackbarType;
import '../../controllers/auth_controller.dart';

class SignUpController extends GetxController {
  // ===================== Height and Weight Section ====================
  RxDouble currentHeight = 170.0.obs; // Initial height in cm
  RxDouble currentWeight = 70.0.obs; // Initial weight in kg
  RxString heightUnit = 'cm'.obs;
  RxString weightUnit = 'kg'.obs;
  final RxString calculatedBmi = "0.0".obs;

   RxList<RulerRange> heightRanges = [
    const RulerRange(begin: 0, end: 336, scale: 0.1)
  ].obs; // Range for height

  final RxList<RulerRange> weightRanges = [
    const RulerRange(begin: 0, end: 300, scale: 0.1)
  ].obs; // Range for weight

  // BMI Calculation
  double calculateBMI(
      double weight, String weightUnit, double height, String heightUnit) {

    if (height == 0) {
      return 0; // Return 0 for invalid height
    }

    // Convert weight to kg if in lbs
    if (weightUnit.toLowerCase() == 'lbs') {
      weight = weight * 0.453592; // lbs to kg
    }

    // Convert height to meters if in feet or centimeters
    if (heightUnit.toLowerCase() == 'ft') {
      height = height * 0.3048; // feet to meters
    } else if (heightUnit.toLowerCase() == 'cm') {
      height = height / 100; // cm to meters
    }

    // Apply the formula: BMI = Weight (kg) / (Height (m)²)
    double bmi = weight / (height * height);

    // Return BMI with 2 decimal precision
    return double.parse(bmi.toStringAsFixed(1));
  }

  // double calculateBMI(
  //     double weight, String weightUnit, double height, String heightUnit)
  // {
  //   if (height == 0) {
  //     return 0; // Return 0 for invalid height
  //   }
  //
  //   // Convert weight to kg if in lbs
  //   if (weightUnit.toLowerCase() == 'lbs') {
  //     weight = weight * 0.453592;
  //   }
  //
  //   // Convert height to meters based on the unit
  //   if (heightUnit.toLowerCase() == 'ft') {
  //     height = height * 0.3048; // feet to meters
  //   } else if (heightUnit.toLowerCase() == 'cm') {
  //     height = height / 100; // cm to meters
  //   }
  //   double bmi = weight / (height * height); // BMI formula
  //   return double.parse(
  //       bmi.toStringAsFixed(2)); // Return BMI with 2 decimal precision
  // }

  // ===================== Gender Selection Section ====================
  var selectedGender = ''.obs;

  // Method to select gender
  void selectGender(String gender) {
    selectedGender.value = gender;
    print(selectedGender.value); // Debug print statement
  }

  RxString selectedDateOfBirth = DateTime.now().toString().obs;

  void selectDateOfBirth(String date) {
    selectedDateOfBirth.value = date;
    print(selectedDateOfBirth.value); // Debug print statement
  }

  RxString selectedGoal = ''.obs;

  void selectGoal(String goal) {
    selectedGoal.value = goal;
    print(selectedGoal.value); // Debug print statement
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
  TextEditingController fluidRestrictionController = TextEditingController();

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

    fetchNutritionAllPrograms();
    getSubscription();
    calculatedBmi.value = calculateBMI(
      currentWeight.value,
      weightUnit.value,
      currentHeight.value,
      heightUnit.value,
    ).toString();
  }

  AuthRepo authRepository = AuthRepo();

  final RxBool signUpLoading = false.obs;
  final RxString signUpErrorMessage = ''.obs;
  final prefs = UserPreferences();

  Future<void> signUp(BuildContext context) async {
    try {
      final authController = AuthController.instance;
      String? deviceToken = await NotificationService().getToken();

      signUpLoading.value = true;
      signUpErrorMessage.value = '';
      MapSS body = {
        "gender": selectedGender.value,
        "dob": selectedDateOfBirth.value,
        // make sure you define this in controller
        "weight": currentWeight.value.toStringAsFixed(2),
        "height": currentHeight.value.toStringAsFixed(2),
        "weight_unit": weightUnit.value,
        "height_unit": heightUnit.value,
        "weight_goal": currentTargetWeight.value.toStringAsFixed(2),
        "weight_goal_unit": targetWeightUnit.value,
        "main_goal": selectedGoal.value,
        // RxString in controller
        "body_shape": selectedBodyShape.value,
        "body_shape_goal": selectedDesiredBodyShape.value,
        "ideal_weight_period": selectedWeightHistory.value,
        // RxString (date)
        "fluid_restrictions":
            (selectedFluidRestriction.value.toLowerCase() == "yes").toString(),
        "fluid_quantity": fluidRestrictionController.text,
        "vegetarian":
            (selectedVegetarian.value.toLowerCase() == "yes").toString(),
        "fitness_level": selectedFitnessLevel.value,
        "first_name": firstNameController.text.trim(),
        "last_name": lastNameController.text.trim(),
        "mobileNo": phoneController.text.trim(),
        "email": emailController.text.trim(),
        "password": passwordController.text,
        "confirm_password": confirmPasswordController.text,
        "device_token": deviceToken ?? "",
        // RxString in controller
        // RxInt or int
        "program": selectedProgramId.value,
        // RxInt or int
      };

      print("(((((((((((((((((((((((");
      print(body);

      final response = await authRepository.signUp(body);

      print(response);
      print(
          '!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!');
      if (response['status'] == "success") {
        print("Sign-up successful: ${response['message']}");
//        authController.setUser(User.fromJson(response['data'])); // Set User Data
        authController.setUser(User.fromJson(response['data'])); // Set User Data
        await prefs.setToken(response['token']); // Save Token
        await prefs.setDeviceToken(deviceToken ?? ""); // Save Device Token
        await prefs.setUserId(response['data']['id'].toString());
        SetTimeZone().sendCurrentTimezone(context);
        AppSnackBar.showSnackbar(
          context: context,
          title: "Success",
          message: response['message'],
        );
        resetValues();
        context.go(AppRoutes.SUBSCRIPTION_BUY_SCREEN);
        // Navigate or show success toast/snackbar here
      } else {
        signUpErrorMessage.value = response['message'] ?? 'Sign up failed.';
        AppSnackBar.showSnackbar(
            context: context,
            title: 'Error',
            message: signUpErrorMessage.value,
            type: SnackbarType.error);
      }
      signUpLoading.value = false;
    } catch (e) {
      signUpLoading.value = false;
      signUpErrorMessage.value = '$e Please try again later.';
      // AppSnackBar.showToast(message: signUpErrorMessage.value);
      AppSnackBar.showSnackbar(
          context: context,
          title: 'Error',
          message: signUpErrorMessage.value,
          type: SnackbarType.error);

      print('Error in signUp(): $e');
    }
  }

  var nutritionAllProgramData = Rx<NutritionAllProgramModel?>(null);
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var selectedProgramIndex =
      (-1).obs; // or RxInt? selectedProgramId = RxInt(null);
  var selectedProgramId = ''.obs; // or RxInt? selectedProgramId = RxInt(null);

  Future<void> fetchNutritionAllPrograms() async {
    nutritionAllProgramData.value = null; // Reset FAQ data
    errorMessage.value = ''; // Reset error message
    try {
      isLoading.value = true;

      final ResponseType response = await authRepository.fetchAllPrograms();
      if (response.isNotEmpty) {
        nutritionAllProgramData.value =
            NutritionAllProgramModel.fromJson(response);
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  var subscriptionData = Rx<SubscriptionModel?>(null);
  var subscriptionLoading = false.obs;
  var subscriptionErrorMessage = ''.obs;
  ProfileRepository profileRepository = ProfileRepository();

  Future<void> getSubscription() async {
    subscriptionData.value = null; // Reset previous data
    subscriptionErrorMessage.value = ''; // Clear any old error
    try {
      subscriptionLoading.value = true;

      final response = await profileRepository.getSubscription();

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
        context.go(AppRoutes.HOME);
      }
    } catch (e) {
      AppSnackBar.showToast(message: 'Payment failed.');
    } finally {
      isSubscriptionLoading.value = false;
    }
  }

  void resetValues() {
    // Reset Height & Weight
    currentHeight.value = 170.0;
    currentWeight.value = 70.0;
    heightUnit.value = 'cm';
    weightUnit.value = 'kg';
    calculatedBmi.value = "0.0";

    // Reset Gender
    selectedGender.value = '';

    // Reset Date of Birth
    selectedDateOfBirth.value = DateTime.now().toString();

    // Reset Goal
    selectedGoal.value = '';

    // Reset Target Weight
    currentTargetWeight.value = 40.0;
    targetWeightUnit.value = 'kg';

    // Reset Body Shape
    selectedBodyShape.value = 'Hourglass';
    selectedDesiredBodyShape.value = 'Hourglass';

    // Reset Weight History
    selectedWeightHistory.value = '';

    // Reset Fluid Restriction
    selectedFluidRestriction.value = '';
    fluidRestrictionController.clear();

    // Reset Fitness Level
    selectedFitnessLevel.value = '';

    // Reset Activity Level
    selectedActivityLevel.value = '';

    // Reset Vegetarian Preference
    selectedVegetarian.value = '';

    // Reset Personal Details
    firstNameController.clear();
    lastNameController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    emailController.clear();
    phoneController.clear();

    // Reset Program selection
    selectedProgramIndex.value = -1;
    selectedProgramId.value = '';

    // Reset signup loading & error states
    signUpLoading.value = false;
    signUpErrorMessage.value = '';

    // Optionally, recalculate BMI after reset
    calculatedBmi.value = calculateBMI(
      currentWeight.value,
      weightUnit.value,
      currentHeight.value,
      heightUnit.value,
    ).toString();
  }
}
// Future<void> handleAndroidPayment(String amount, String planName, String planDuration) async {
//   isLoading.value = true;
//
//   try {
//     // Create the payment intent using Stripe (Android)
//     var paymentIntentData = await StripePaymentService.createPaymentIntent("amount", 'usd');
//     if (paymentIntentData == null || paymentIntentData['client_secret'] == null) {
//       throw Exception('Payment intent creation failed.');
//     }
//
//     // Initialize the payment sheet
//     await Stripe.instance.initPaymentSheet(
//       paymentSheetParameters: SetupPaymentSheetParameters(
//         paymentIntentClientSecret: paymentIntentData['client_secret'],
//         merchantDisplayName: 'Trimify Fitness',
//         style: ThemeMode.system,
//       ),
//     );
//
//     // Present the payment sheet to the user
//     await Stripe.instance.presentPaymentSheet();
//
//     // Save subscription data to Firestore after successful payment
//     // await saveSubscriptionToFirestore(planName, amount, planDuration);
//
//     Get.snackbar(
//       'Payment Successful (Android)',
//       'Your subscription has been activated!',
//       backgroundColor: Colors.green,
//       colorText: Colors.white,
//       snackPosition: SnackPosition.BOTTOM,
//     );
//   } catch (e) {
//     print('Payment Error (Android): $e');
//     Get.snackbar(
//       'Payment Failed',
//       'An error occurred during the payment process. Please try again.',
//       backgroundColor: Colors.red,
//       colorText: Colors.white,
//       snackPosition: SnackPosition.BOTTOM,
//     );
//   } finally {
//     isLoading.value = false;
//   }
// }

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
