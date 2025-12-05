import 'dart:convert';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/chatBoat/model/scanned_meal_data.dart';
import 'package:desa/features/progress/repository/nutrition_diary_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:loader_overlay/loader_overlay.dart';
import '../view/meal_confirmation_screen.dart'; // We will create this next

class FoodScanController extends GetxController {
  String GEMINI_API_KEY = "AIzaSyBToYe6pQMOh8ugFK5P3umrLrfTqBcJF8k";

  final RxBool isLoading = false.obs;
  RxInt selectedMealOption = 0.obs;
  final Rxn<ScannedMealData> scannedData = Rxn<ScannedMealData>();
  final RxString errorMessage = ''.obs;
  final RxString imageUrl = ''.obs;
  File? scannedImage;

  final String _modelUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent';

  final String _systemPrompt =
      "Analyze the food in the image. Your response MUST ONLY be a valid JSON object. Do not include any other text, greetings, or markdown. The JSON object must contain these exact keys with string values: 'title', 'calories', 'protein', 'fats', 'carbs'. Example: {\"title\": \"Chicken Salad\", \"calories\": \"350\", \"protein\": \"30\", \"fats\": \"15\", \"carbs\": \"25\"}";

  // final String _systemPrompt =
  //     "Analyze the image. Your response MUST ONLY be a valid JSON object. "
  //     "If the image contains food, return a JSON with 'is_food: true' and the nutritional data ('title', 'calories', 'protein', 'fats', 'carbs'). "
  //     "If the image does NOT contain food, return a JSON with 'is_food: false' and a brief 'reason' (e.g., 'This is a landscape.', 'This is a car.'). "
  //     "Example (Food): {\"is_food\": true, \"title\": \"Chicken Salad\", \"calories\": \"350\", \"protein\": \"30\", \"fats\": \"15\", \"carbs\": \"25\"} "
  //     "Example (Not Food): {\"is_food\": false, \"reason\": \"The image appears to be an animal.\"}";

  Future<void> scanImageAndGetData(File imageFile, BuildContext context) async {
    isLoading.value = true;
    errorMessage.value = '';
    scannedData.value = null;
    imageUrl.value = imageFile.path;

    try {
      // --- STEP 5: Read the image file into bytes and encode it ---
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);

      // --- STEP 6: Create the API payload, embedding the encoded image ---
      final Map<String, dynamic> payload = {
        "contents": [
          {
            "role": "user",
            "parts": [
              // The picked image data is placed right here for the API to process.
              {"inlineData": {"mimeType": "image/jpeg", "data": base64Image}},
              {"text": "Analyze this food."}
            ]
          }
        ],
        "systemInstruction": {
          "parts": [
            {"text": _systemPrompt}
          ]
        },
      };

      // --- STEP 7: Send the request with the image to the Gemini API ---
      final response = await http.post(
        Uri.parse('$_modelUrl?key=$GEMINI_API_KEY'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(payload),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final String botResponseText =
        data['candidates'][0]['content']['parts'][0]['text'];
        final Map<String, dynamic> mealJson = json.decode(botResponseText);
        scannedData.value = ScannedMealData.fromJson(mealJson);

        // context.pushNamed(AppRoutes.mealConfirmationSCreen);
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => MealConfirmationScreen()));
      } else {
        errorMessage.value = "Error from API: ${response.statusCode}";
        Get.snackbar("Error", "Could not analyze the image. Please try again.");
      }
    } catch (e) {
      errorMessage.value = "An error occurred: $e";
      Get.snackbar("Error", "An unexpected error occurred. Please check your connection.");
      print("Error in scanImageAndGetData: $e");
    } finally {
      isLoading.value = false;
      context.loaderOverlay.hide();
    }
  }

  // --- Logic for the confirmation screen ---
  var selectedMealType = 'Breakfast'.obs;
  var numberOfServing = 1.obs;

  Future<void> addScannedMealToDiary(BuildContext context) async {
    if (scannedData.value == null) {
      AppSnackBar.showToast(message: "No meal data available.");
      return;
    }

    context.loaderOverlay.show();

    switch (selectedMealOption.value) {
      case 0:
        selectedMealType.value = 'Breakfast';
        break;
      case 1:
        selectedMealType.value = 'Lunch';
        break;
      case 2:
        selectedMealType.value = 'Dinner';
        break;
      case 3:
        selectedMealType.value = 'Snacks';
        break;
    }

    final meal = scannedData.value!;
    MapSS body = {
      "quantity": "100", // You can add a text field for this on the confirmation screen if needed
      "meal_type": selectedMealType.value.trim(),
      "servings": numberOfServing.value.toString(),
      "Meal_title": meal.title,
      "Meal_Image_url": imageUrl.value, // No image URL from Gemini
      "Meal_Protien_In_gm": meal.protein,
      "Meal_Fats_In_gm": meal.fats,
      "Meal_Carbs_In_gm": meal.carbs,
      "Meal_Calories_In_gm": meal.calories,
    };

    try {
      final ResponseType response = await NutritionDiaryRepository().addScannedMeal(body);
      if (response['status'] == 'success') {
        AppSnackBar.showSnackbar(
            type: SnackbarType.success, title: response['message'], context: context);
        // Navigate back two screens (past confirmation and scanner)
        // Get.close(2);
        context.pop();
        context.pop();
      } else {
        AppSnackBar.showSnackbar(
            type: SnackbarType.warning, title: response['message'], context: context);
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
          type: SnackbarType.error, title: "Failed to add meal.", context: context);
    } finally {
      context.loaderOverlay.hide();
    }
  }
}


// import 'dart:convert';
// import 'dart:io';
// import 'package:camera/camera.dart';
// import 'package:desa/data/datasources/remote/network_api_service.dart';
// import 'package:desa/features/chatBoat/model/scanned_meal_data.dart';
// import 'package:desa/features/progress/repository/nutrition_diary_repository.dart';
// import 'package:desa/utils/components/snackbar/app_snackbar.dart';
// import 'package:desa/utils/constants/enum.dart';
// import 'package:desa/utils/routes/app_pages.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:http/http.dart' as http;
// import 'package:loader_overlay/loader_overlay.dart';
// import '../view/meal_confirmation_screen.dart'; // We will create this next
//
// class FoodScanController extends GetxController {
//   String GEMINI_API_KEY = "AIzaSyBToYe6pQMOh8ugFK5P3umrLrfTqBcJF8k";
//
//   final RxBool isLoading = false.obs;
//   RxInt selectedMealOption = 0.obs;
//   final Rxn<ScannedMealData> scannedData = Rxn<ScannedMealData>();
//   final RxString errorMessage = ''.obs;
//   final RxString imageUrl = ''.obs;
//   File? scannedImage;
//
//   final String _modelUrl =
//       'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent'; //https://ai.google.dev/gemini-api/docs/models#gemini-2.0-flash
//
//   // final String _systemPrompt =
//   //     "Analyze the food in the image. Your response MUST ONLY be a valid JSON object. Do not include any other text, greetings, or markdown. The JSON object must contain these exact keys with string values: 'title', 'calories', 'protein', 'fats', 'carbs'. Example: {\"title\": \"Chicken Salad\", \"calories\": \"350\", \"protein\": \"30\", \"fats\": \"15\", \"carbs\": \"25\"}";
//
//   final String _systemPrompt =
//       "Analyze the image. Your response MUST ONLY be a valid JSON object. "
//       "If the image contains food, return a JSON with 'is_food: true' and the nutritional data ('title', 'calories', 'protein', 'fats', 'carbs'). "
//       "If the image does NOT contain food, return a JSON with 'is_food: false' and a brief 'reason' (e.g., 'This is a landscape.', 'This is a car.'). "
//       "Example (Food): {\"is_food\": true, \"title\": \"Chicken Salad\", \"calories\": \"350\", \"protein\": \"30\", \"fats\": \"15\", \"carbs\": \"25\"} "
//       "Example (Not Food): {\"is_food\": false, \"reason\": \"The image appears to be an animal.\"}";
//
//   Future<void> scanImageAndGetData(File imageFile, BuildContext context) async {
//     isLoading.value = true;
//     errorMessage.value = '';
//     scannedData.value = null;
//     imageUrl.value = imageFile.path;
//
//     try {
//       // --- STEP 5: Read the image file into bytes and encode it ---
//       final bytes = await imageFile.readAsBytes();
//       final base64Image = base64Encode(bytes);
//
//       // --- STEP 6: Create the API payload, embedding the encoded image ---
//       final Map<String, dynamic> payload = {
//         "contents": [
//           {
//             "role": "user",
//             "parts": [
//               // The picked image data is placed right here for the API to process.
//               {"inlineData": {"mimeType": "image/jpeg", "data": base64Image}},
//               {"text": "Analyze this food."}
//             ]
//           }
//         ],
//         "systemInstruction": {
//           "parts": [
//             {"text": _systemPrompt}
//           ]
//         },
//       };
//
//       // --- STEP 7: Send the request with the image to the Gemini API ---
//       final response = await http.post(
//         Uri.parse('$_modelUrl?key=$GEMINI_API_KEY'),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode(payload),
//       );
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final String botResponseText =
//         data['candidates'][0]['content']['parts'][0]['text'];
//         final Map<String, dynamic> mealJson = json.decode(botResponseText);
//         scannedData.value = ScannedMealData.fromJson(mealJson);
//
//         // --- NEW LOGIC: Check if the image is actually food ---
//         if (scannedData.value!.isFood) {
//           isLoading.value = false;
//           Navigator.of(context).push(MaterialPageRoute(builder: (context) => MealConfirmationScreen()));
//           // return true; // Success!
//         } else {
//           // It's not food, set an error message and return failure
//           errorMessage.value = scannedData.value!.reason ?? "The image does not appear to contain food.";
//           isLoading.value = false;
//
//           /// Write logic to show a bottom sheet for no food image response.
//           // return false;
//         }
//
//
//         // context.pushNamed(AppRoutes.mealConfirmationSCreen);
//         // Navigator.of(context).push(MaterialPageRoute(builder: (context) => MealConfirmationScreen()));
//       } else {
//         errorMessage.value = "Error from API: ${response.statusCode}";
//         Get.snackbar("Error", "Could not analyze the image. Please try again.");
//       }
//     } catch (e) {
//       errorMessage.value = "An error occurred: $e";
//       Get.snackbar("Error", "An unexpected error occurred. Please check your connection.");
//       print("Error in scanImageAndGetData: $e");
//     } finally {
//       isLoading.value = false;
//       context.loaderOverlay.hide();
//     }
//   }
//
//   // --- Logic for the confirmation screen ---
//   var selectedMealType = 'Breakfast'.obs;
//   var numberOfServing = 1.obs;
//
//   Future<void> addScannedMealToDiary(BuildContext context) async {
//     if (scannedData.value == null) {
//       AppSnackBar.showToast(message: "No meal data available.");
//       return;
//     }
//
//     context.loaderOverlay.show();
//
//     // switch (selectedMealOption.value) {
//     //   case
//     // }
//
//     final meal = scannedData.value!;
//     MapSS body = {
//       "quantity": "100", // You can add a text field for this on the confirmation screen if needed
//       "meal_type": selectedMealType.value.trim(),
//       "servings": numberOfServing.value.toString(),
//       "Meal_title": meal.title,
//       "Meal_Image_url": imageUrl.value, // No image URL from Gemini
//       "Meal_Protien_In_gm": meal.protein,
//       "Meal_Fats_In_gm": meal.fats,
//       "Meal_Carbs_In_gm": meal.carbs,
//       "Meal_Calories_In_gm": meal.calories,
//     };
//
//     print("Scanned Image Data : $body");
//
//     try {
//       final ResponseType response = await NutritionDiaryRepository().addScannedMeal(body);
//       if (response['status'] == 'success') {
//         AppSnackBar.showSnackbar(
//             type: SnackbarType.success, title: response['message'], context: context);
//         // Navigate back two screens (past confirmation and scanner)
//         // Get.close(2);
//         context.pop();
//         context.pop();
//       } else {
//         AppSnackBar.showSnackbar(
//             type: SnackbarType.warning, title: response['message'], context: context);
//       }
//     } catch (e) {
//       AppSnackBar.showSnackbar(
//           type: SnackbarType.error, title: "Failed to add meal.", context: context);
//     } finally {
//       context.loaderOverlay.hide();
//     }
//   }
// }