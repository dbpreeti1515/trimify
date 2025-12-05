import 'dart:convert';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/chatBoat/model/scanned_meal_data.dart';
import 'package:desa/features/progress/repository/nutrition_diary_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/constants/app_colors.dart';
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
  XFile? scannedImage;

  final String _modelUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent';

  final String _systemPrompt =
      "Analyze the food in the image. Your response MUST ONLY be a valid JSON object. Do not include any other text, greetings, or markdown. The JSON object must contain these exact keys with string values: 'is_food', 'title', 'calories', 'protein', 'fats', 'carbs', 'no_of_servings', 'approx_quantity'. Example: {\"is_food\": \"true\", \"title\": \"Chicken Salad\", \"calories\": \"350\", \"protein\": \"30\", \"fats\": \"15\", \"carbs\": \"25\", \"no_of_servings\": \"1\", \"approx_quantity\": \"100\"}";

  // final String _systemPrompt =
  //     "Analyze the food in the image. Your response MUST ONLY be a valid JSON object. Do not include any other text, greetings, or markdown. The JSON object must contain these exact keys with string values: 'is_food', 'title', 'calories', 'protein', 'fats', 'carbs', 'no_of_servings', 'approx_quantity'."
  //     " "
  //     "**CRITICAL RULE: The 'approx_quantity' value MUST be rounded to the nearest multiple of 50 (e.g., 50, 100, 150).**"
  //     " "
  //     "Example: {\"is_food\": \"true\", \"title\": \"Chicken Salad\", \"calories\": \"350\", \"protein\": \"30\", \"fats\": \"15\", \"carbs\": \"25\", \"no_of_servings\": \"1\", \"approx_quantity\": \"100\"}";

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

        if(scannedData.value!.isFood){
          // context.pushNamed(AppRoutes.mealConfirmationSCreen);
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => MealConfirmationScreen()));
        } else {
          print("Given Image is not a Food Image------------------");
          showNoFoodDetectedBottomSheet(context);
        }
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
      "quantity": meal.quantity,  // "100", // You can add a text field for this on the confirmation screen if needed
      "meal_type": selectedMealType.value.trim(),
      "servings": meal.servings, // numberOfServing.value.toString(),
      "Meal_title": meal.title,
      "Meal_Protien_In_gm": meal.protein,
      "Meal_Fats_In_gm": meal.fats,
      "Meal_Carbs_In_gm": meal.carbs,
      "Meal_Calories_In_gm": meal.calories,
    };

    try {
      if(scannedImage != null){
        final ResponseType response = await NutritionDiaryRepository().addScannedMeal(body, scannedImage!);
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
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
          type: SnackbarType.error, title: "Failed to add meal.", context: context);
    } finally {
      context.loaderOverlay.hide();
    }
  }
}

/// Displays a custom bottom sheet when no food is detected in an image.
///
/// [context] is the BuildContext from which to show the sheet.
/// [onSearch] is a callback for when the user taps "Search & Log Food".
void showNoFoodDetectedBottomSheet(BuildContext context, {VoidCallback? onSearch}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColor.white, // Dark gray background
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(24),
        topRight: Radius.circular(24),
      ),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. Custom Icon
            SizedBox(
              height: 80,
              width: 80,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black45, width: 2),
                    ),
                    child: const Center(
                      // An icon that represents food
                      child: Icon(
                        Icons.restaurant_menu_outlined,
                        color: Colors.black45,
                        size: 40,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Color(0xFF2E2E2E), // Match background to create a cutout effect
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.priority_high_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2. Title
            const Text(
              "No Foods Detected",
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // 3. Subtitle
            const Text(
              "Unable to identify any foods. Please retake the photo from a different angle or with better lighting.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                fontSize: 16,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),

            // 4. Primary Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Simply dismisses the sheet, allowing the user to use the camera again.
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor2, // Blue color from image
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  "Take a Picture Again",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 5. Secondary Button
            // SizedBox(
            //   width: double.infinity,
            //   child: OutlinedButton(
            //     onPressed: () {
            //       Navigator.pop(context); // Dismiss the sheet first
            //       if (onSearch != null) {
            //         onSearch(); // Execute the search callback
            //       }
            //     },
            //     style: OutlinedButton.styleFrom(
            //       side: const BorderSide(color: Color(0xFF4AA0D5), width: 2),
            //       padding: const EdgeInsets.symmetric(vertical: 16),
            //       shape: const StadiumBorder(),
            //     ),
            //     child: const Text(
            //       "Search & Log Food",
            //       style: TextStyle(
            //         fontSize: 16,
            //         fontWeight: FontWeight.bold,
            //         color: Color(0xFF4AA0D5),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      );
    },
  );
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