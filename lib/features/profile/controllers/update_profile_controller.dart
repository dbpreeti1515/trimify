import 'package:desa/features/profile/controllers/profile_controller.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../data/datasources/remote/network_api_service.dart' show MapSS;
import '../../../utils/constants/enum.dart' show SnackbarType;
import '../../../utils/helper/flutter_ruler_picker.dart' show RulerRange;
import '../repository/profile_repository.dart' show ProfileRepository;

class UpdateProfileController extends GetxController {
  // Text Controllers
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();

  // Observables
  var selectedGender = "".obs;
  var isUpdateLoading = false.obs;

  // Target Weight Section
  final currentTargetWeight = 40.0.obs;
  final targetWeightUnit = "kg".obs;
  final targetWeightRanges =
      <RulerRange>[const RulerRange(begin: 0, end: 300, scale: 0.1)].obs;

  // Height and Weight Section
  final currentHeight = 170.0.obs;
  final currentWeight = 70.0.obs;
  final heightUnit = 'cm'.obs;
  final weightUnit = 'kg'.obs;
  final calculatedBmi = "0.0".obs;
  final heightRanges =
      <RulerRange>[const RulerRange(begin: 0, end: 336, scale: 0.1)].obs;
  final weightRanges =
      <RulerRange>[const RulerRange(begin: 0, end: 300, scale: 0.1)].obs;

  final ProfileRepository profileRepository = ProfileRepository();

  @override
  void onInit() {
    super.onInit();
    _calculateAndSetBMI();
    // Optionally listen to changes and update BMI accordingly
    everAll([currentWeight, weightUnit, currentHeight, heightUnit],
        (_) => _calculateAndSetBMI());
  }

  void _calculateAndSetBMI() {
    final bmi = calculateBMI(
      currentWeight.value,
      weightUnit.value,
      currentHeight.value,
      heightUnit.value,
    );
    calculatedBmi.value = bmi.toStringAsFixed(2);
  }

  double calculateBMI(
      double weight, String weightUnit, double height, String heightUnit) {
    if (height <= 0) return 0;

    // Convert weight to kg if needed
    if (weightUnit.toLowerCase() == 'lbs') weight *= 0.453592;

    // Convert height to meters
    switch (heightUnit.toLowerCase()) {
      case 'ft':
        height *= 0.3048;
        break;
      case 'cm':
        height /= 100;
        break;
      // assume meters if unknown
    }

    return weight / (height * height);
  }

  Future<void> _performUpdate({
    required BuildContext context,
    required Future<Map<String, dynamic>?> Function() updateFunction,
  }) async {
    isUpdateLoading.value = true;
    try {
      final response = await updateFunction();

      if (response != null && response['status'] == "success") {
        AppSnackBar.showSnackbar(
          context: context,
          title: "Success",
          message: response['message'] ?? "Updated successfully",
          type: SnackbarType.success,
        );
        Get.find<ProfileController>().getNewUser();
        Future.delayed(const Duration(milliseconds: 500), () => context.pop());
      } else {
        AppSnackBar.showSnackbar(
          context: context,
          title: "Error",
          message: response?['message'] ?? "Update failed",
          type: SnackbarType.error,
        );
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: "Error",
        message: "Something went wrong",
        type: SnackbarType.error,
      );
      print('Error during update: $e');
    } finally {
      isUpdateLoading.value = false;
    }
  }

  Future<void> updateTargetWeight(BuildContext context) async {
    final body = {
      "weight_goal": currentTargetWeight.value.toString(),
      "weight_goal_unit": targetWeightUnit.value,
    };

    await _performUpdate(
      context: context,
      updateFunction: () => profileRepository.updateTargetWeight(body),
    );
  }

  Future<void> updateCurrentWeightAndHeight(BuildContext context) async {
    final body = {
      "weight": currentWeight.value.toString(),
      "height": currentHeight.value.toString(),
      "weight_unit": weightUnit.value,
      "height_unit": heightUnit.value,
    };

    await _performUpdate(
      context: context,
      updateFunction: () =>
          profileRepository.updateCurrentHeightAndWeight(body),
    );
  }

  Future<void> updateUserBasicInfo(BuildContext context) async {
    final body = {
      "first_name": firstNameController.text.trim(),
      "last_name": lastNameController.text.trim(),
      "gender": selectedGender.value.toLowerCase(),
      "mobileNo": phoneController.text.trim(),
    };

    await _performUpdate(
      context: context,
      updateFunction: () => profileRepository.updateUserInfo(body),
    );
  }

  @override
  void onClose() {
    // Dispose controllers to free memory
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}

// class UpdateProfileController extends GetxController {
//   TextEditingController firstNameController = TextEditingController();
//   TextEditingController lastNameController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   var selectedGender = "".obs;
//   RxBool isUpdateLoading = false.obs;
//
//   // ===================== Target Weight Section =======================
//   final RxDouble currentTargetWeight = 40.0.obs; // Target weight in kg
//   final RxList<RulerRange> targetWeightRanges = [
//     const RulerRange(begin: 0, end: 300, scale: 0.1)
//   ].obs; // Range for target weight
//   final RxString targetWeightUnit = "kg".obs; // Target weight unit
//
//   // ===================== Height and Weight Section ====================
//   RxDouble currentHeight = 170.0.obs; // Initial height in cm
//   RxDouble currentWeight = 70.0.obs; // Initial weight in kg
//   RxString heightUnit = 'cm'.obs;
//   RxString weightUnit = 'kg'.obs;
//   final RxString calculatedBmi = "0.0".obs;
//
//   final RxList<RulerRange> heightRanges = [
//     const RulerRange(begin: 0, end: 300, scale: 0.1)
//   ].obs; // Range for height
//
//   final RxList<RulerRange> weightRanges = [
//     const RulerRange(begin: 0, end: 300, scale: 0.1)
//   ].obs; // Range for weight
//
//   // BMI Calculation
//   double calculateBMI(
//       double weight, String weightUnit, double height, String heightUnit)
//   {
//     if (height == 0) {
//       return 0; // Return 0 for invalid height
//     }
//
//     // Convert weight to kg if in lbs
//     if (weightUnit.toLowerCase() == 'lbs') {
//       weight = weight * 0.453592;
//     }
//
//     // Convert height to meters based on the unit
//     if (heightUnit.toLowerCase() == 'ft') {
//       height = height * 0.3048; // feet to meters
//     } else if (heightUnit.toLowerCase() == 'cm') {
//       height = height / 100; // cm to meters
//     }
//     double bmi = weight / (height * height); // BMI formula
//     return double.parse(
//         bmi.toStringAsFixed(2)); // Return BMI with 2 decimal precision
//   }
//
//   @override
//   void onInit() {
//     // TODO: implement onInit
//     super.onInit();
//     calculatedBmi.value = calculateBMI(currentWeight.value, weightUnit.value,
//             currentHeight.value, heightUnit.value)
//         .toString();
//   }
//
//
//   ProfileRepository profileRepository = ProfileRepository();
//
//
//   Future<void> updateTargetWeight(BuildContext context) async {
//     isUpdateLoading.value = true;
//     try {
//       // Prepare the request body
//       MapSS body = {
//         "weight_goal": currentTargetWeight.value.toString(),
//         "weight_goal_unit": targetWeightUnit.value
//       };
//
//       // Call your repository method (replace with your actual repo and method)
//       final response = await profileRepository.updateTargetWeight(body);
//
//       // Check response success
//       if (response != null || response['success'] == "success") {
//         print('Update target weight failed: $response');
//         AppSnackBar.showSnackbar(
//             context: context,
//             title: "Success",
//             message: response['message'],
//             type: SnackbarType.success);
//         Get.find<ProfileController>().getNewUser();
//
//         Future.delayed(Duration(milliseconds: 500), () {
//           context.pop();
//         }); // Optionally throw an exception or handle error accordingly
//         // throw Exception('Failed to update target weight.');
//       } else {
//         // // Update local state only on success
//         // currentTargetWeight.value = targetWeight;
//         // if (unit != null) {
//         //   targetWeightUnit.value = unit;
//         // }
//         AppSnackBar.showSnackbar(
//             context: context,
//             title: "Error",
//             message: response['message'],
//             type: SnackbarType.error);
//         print('Target weight updated successfully.');
//       }
//     } catch (e) {
//       AppSnackBar.showSnackbar(
//           context: context,
//           title: "Error",
//           message: "Something went wrong",
//           type: SnackbarType.error);
//
//       print('Error updating target weight: $e');
//       // Optionally rethrow or handle the error as needed
//     } finally {
//       isUpdateLoading.value = false;
//     }
//   }
//
// //update current weight and height
//   Future<void> updateCurrentWeightAndHeight(BuildContext context) async {
//     isUpdateLoading.value = true;
//     try {
//       // Prepare the request body
//       Map<String, String> body = {
//         "weight": currentWeight.value.toString(),
//         "height": currentHeight.value.toString(),
//         "weight_unit": weightUnit.value,
//         "height_unit": heightUnit.value
//       };
//
//       // Call your repository method (replace with your actual repo and method)
//       final response =
//           await profileRepository.updateCurrentHeightAndWeight(body);
//
//       // Check response success
//       if (response != null || response['success'] == "success") {
//         print('Update current weight and height failed: $response');
//         AppSnackBar.showSnackbar(
//             context: context,
//             title: "Success",
//             message: response['message'],
//             type: SnackbarType.success);
//         Get.find<ProfileController>().getNewUser();
//
//         Future.delayed(Duration(milliseconds: 500), () {
//           context.pop();
//         });
//         // Optionally throw or handle error
//       } else {
//         AppSnackBar.showSnackbar(
//             context: context,
//             title: "Error",
//             message: response['message'],
//             type: SnackbarType.error);
//         print('Current weight and height updated successfully.');
//       }
//     } catch (e) {
//       AppSnackBar.showSnackbar(
//           context: context,
//           title: "Error",
//           message: "Something went wrong",
//           type: SnackbarType.error);
//
//       print('Error updating current weight and height: $e');
//       // Optionally handle error further
//     } finally {
//       isUpdateLoading.value = false;
//     }
//   }
//
//   //update userbasicinfo
//   Future<void> updateUserBasicInfo(BuildContext context) async {
//     isUpdateLoading.value = true;
//     try {
//       // Prepare the request body
//       MapSS body = {
//         "first_name": firstNameController.text,
//         "last_name": lastNameController.text,
//         "gender": selectedGender.value.toLowerCase(),
//         "mobileNo": phoneController.text
//       };
//
//       // Call your repository method (replace with your actual repo and method)
//       final response = await profileRepository.updateUserInfo(body);
//
//       if (response != null || response['success'] == "success") {
//         print('Update current weight and height failed: $response');
//         AppSnackBar.showSnackbar(
//             context: context,
//             title: "Success",
//             message: response['message'],
//             type: SnackbarType.success);
//         Get.find<ProfileController>().getNewUser();
//         Future.delayed(Duration(milliseconds: 500), () {
//           context.pop();
//         });
//         // Optionally throw or handle error
//       } else {
//         AppSnackBar.showSnackbar(
//             context: context,
//             title: "Error",
//             message: response['message'],
//             type: SnackbarType.error);
//         print('Current weight and height updated successfully.');
//       }
//     } catch (e) {
//       AppSnackBar.showSnackbar(
//           context: context,
//           title: "Error",
//           message: "Something went wrong",
//           type: SnackbarType.error);
//
//       print('Error updating current weight and height: $e');
//       // Optionally handle error further
//     } finally {
//       isUpdateLoading.value = false;
//     }
//   }
// }

// void setUserData() {
//   print(newUserData.value?.data?.firstName);
//   print("((((((((((object))))))))))");
//   // firstNameController.text = newUserData.value?.data?.firstName ?? '';
//   // lastNameController.text = newUserData.value?.data?.lastName ?? '';
//   // phoneController.text = newUserData.value?.data?.mobileNo ?? '';
//
//   print(newUserData.value?.data?.gender);
//   currentHeight.value =
//       double.parse(newUserData.value?.data?.height ?? '0.0');
//   currentWeight.value =
//       double.parse(newUserData.value?.data?.weight ?? '0.0');
//   currentTargetWeight.value =
//       double.parse(newUserData.value?.data?.weightGoal ?? "0.0");
//   heightUnit.value = newUserData.value?.data?.heightUnit ?? 'cm';
//   weightUnit.value = newUserData.value?.data?.weightUnit ?? 'kg';
//   print(newUserData.value?.data?.heightUnit);
//   print(newUserData.value?.data?.weightUnit);
//   print(newUserData.value?.data?.height);
//   print(newUserData.value?.data?.weight);
//   print("((((((((((objecttt))))))))))");
//
//   print("((((((((((object))))dfsfdfdsfdsf))))))");
//   print(newUserData.value?.data?.weightGoalUnit);
//   print(newUserData.value?.data?.weightGoal);
//   print("((((((((((object))))))))))");
//   // currentTargetWeight.value =
//   //     double.parse(newUserData.value?.data?.weightGoal ?? "0.0");
//   // targetWeightUnit.value = newUserData.value?.data?.weightGoalUnit ?? "kg";
// }
//Get New User
//   final Rx<NewUserModel?> newUserData = Rx<NewUserModel?>(null);
//   final RxBool newUserLoading = false.obs;
//   final RxString newUserErrorMessage = ''.obs;
//
//   Future<void> getNewUser() async {
//     newUserLoading.value = true; // Start loading indicatorl
//
//     print(
//         "-------------*/*********************///8/*////*////*//////////////////*/*/*/*/*/*/**/*");
//     newUserData.value = null; // Reset previous user data
//     newUserErrorMessage.value = ''; // Clear previous error
//     try {
//       final response = await profileRepository.getNewUser();
//
//       print(response);
//       if (response.isNotEmpty) {
//         newUserData.value = NewUserModel.fromJson(response);
//         setUserData();
//       }
//     } catch (e) {
//       newUserErrorMessage.value = '${e.toString()} Please try again later.';
//       print('Error getNewUser: $e');
//     } finally {
//       newUserLoading.value = false; // Stop loading indicator
//     }
//   }

//update target weight method
