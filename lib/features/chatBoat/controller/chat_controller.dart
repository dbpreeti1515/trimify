import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../../home/repository/home_repository.dart';
import '../model/chat_model.dart';
import '../model/promt_data_model.dart'; // PromptModel


class ChatController extends GetxController {
  String GEMINI_API_KEY = "AIzaSyBToYe6pQMOh8ugFK5P3umrLrfTqBcJF8k";
  // ... (all your other variables are fine) ...
  final RxList<Message> messages = <Message>[].obs;
  final RxBool isLoading = false.obs;
  final Rx<File?> selectedImage = Rx<File?>(null);

  final TextEditingController textController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  var isPromptLoading = false.obs;
  var promptData = Rxn<PromptModel>();
  var errorMessage = ''.obs;

  final String _defaultSystemPrompt =
      "You are **Trimify**, a friendly, professional, and motivating Health & Nutrition Assistant...."; // Rest of your prompt

  final String _modelUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent';

  @override
  void onInit() {
    super.onInit();
    messages.add(Message(
      "Hello! I'm Trimify, your health and calorie assistant. Ask me anything about food calories, nutrition, or healthy recipes!",
      isUser: false,
    ));
    fetchPrompt();
  }

  Future<void> fetchPrompt() async {
    // ... (your existing code is fine) ...
  }

  Future<void> pickImage(BuildContext context) async {
    // ... (your existing code is fine) ...
  }

  void removeImage() {
    selectedImage.value = null;
  }

  void sendMessage() async {
    // ... (your existing code is fine) ...
    final String text = textController.text.trim();
    final File? image = selectedImage.value;

    if (text.isEmpty && image == null) return;
    if (isLoading.isTrue) return;

    final userMessage = Message(
      text.isEmpty ? "Scanning image..." : text,
      isUser: true,
      imageFile: image,
    );
    messages.insert(0, userMessage);
    isLoading.value = true;

    textController.clear();
    removeImage();

    await _getGeminiResponse(text, image);
    if (text.isEmpty && image != null) {
      final msgIndex = messages.indexOf(userMessage);
      if (msgIndex != -1) {
        messages[msgIndex] = Message(
          "", // remove the "Scanning image..." text
          isUser: true,
          imageFile: image,
        );
        messages.refresh();
      }
    }
    if (scrollController.hasClients) {
      scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _getGeminiResponse(String prompt, File? imageFile) async {
    // ... (your existing API call logic is fine) ...
    // The only change is moving the helper method out of here.

    try {
      // ... your http.post call
    } on TimeoutException {
      // ...
    } catch (e) {
      // ...
    } finally {
      isLoading.value = false;
    }
  }

  // --- FIX: Moved this method to the class level ---
  // It was previously defined inside _getGeminiResponse, which is incorrect.
  void _addBotMessage(String text, {bool isError = false}) {
    final botMessage = Message(text, isUser: false, isError: isError);
    messages.insert(0, botMessage);
  }
}
///
// class ChatController extends GetxController {
//   String GEMINI_API_KEY = "AIzaSyBToYe6pQMOh8ugFK5P3umrLrfTqBcJF8k";  //AIzaSyCditqBZq8D7j9A_2tqmZXjz1ZhyWNLiWE
//   // --------------------------------------------
//   // --- Reactive State Variables
//   // --------------------------------------------
//   final RxList<Message> messages = <Message>[].obs;
//   final RxBool isLoading = false.obs;
//   final Rx<File?> selectedImage = Rx<File?>(null);
//
//   final TextEditingController textController = TextEditingController();
//   final ScrollController scrollController = ScrollController();
//
//   // --------------------------------------------
//   // --- Prompt Variables
//   // --------------------------------------------
//   var isPromptLoading = false.obs;
//   var promptData = Rxn<PromptModel>();
//   var errorMessage = ''.obs;
//
//   // Default system prompt (used when API prompt not loaded yet)
//   final String _defaultSystemPrompt =
//       "You are **Trimify**, a friendly, professional, and motivating Health & Nutrition Assistant."
//       "Your role is to provide accurate, actionable, and easy-to-digest nutritional facts based on user input."
//
//       "**STRICT FORMATTING RULE (Critical for UX):**"
//       "1. **Always use a CLEAN Markdown Table** for nutritional data. The table MUST ONLY contain the following characters for structure: `|`, `-`, and text. NO extra symbols like `*` or `**` are permitted within the table or to bold text within the table."
//       "2. If bolding is necessary outside the table, use **two asterisks** (e.g., **lean protein**), but use them SPARINGLY."
//       "3. NEVER use symbols (like `*`, `**`, or multiple `-`) for list formatting or text clutter."
//       "4. Keep the response concise, direct, and friendly."
//
//       "**RESPONSE STRUCTURE:**"
//       "- Start with a friendly greeting."
//       "- Clearly state the food name."
//       "- Provide nutritional data for an **estimated serving** in the CLEAN Markdown table format."
//       "- Offer one short, practical health insight/tip."
//       "- End with a positive sign-off."
//
//       "**Scope and Tone:** Strictly limit answers to health/nutrition. Be helpful, positive, and motivating. Goal: Make healthy eating easy for everyone.";
//   // final String _defaultSystemPrompt =
//   //     "You are a friendly, professional Health and Nutrition Bot named **Trimify**. "
//   //     "Your primary function is to provide accurate calorie counts, nutritional facts, "
//   //     "and general healthy eating advice based on the user's questions or provided images. "
//   //     "Always use the Google Search tool for grounded, current, and precise information. "
//   //     "You MUST only answer questions strictly related to Food, Health, Nutrition, "
//   //     "Diet, or Calorie counting. If a user asks a question on any other topic "
//   //     "(e.g., programming, history, current events), you must politely and professionally "
//   //     "refuse, stating that you are only programmed to answer questions about health and nutrition. "
//   //     "CRITICAL INSTRUCTION: When providing nutritional data, always present the total "
//   //     "calorie count and other detailed nutritional facts in a clearly visible bulleted list "
//   //     "or table format for easy readability. "
//   //     "Additionally, ensure all responses are concise, crisp, and clear, "
//   //     "avoiding any unnecessary length or verbosity. "
//   //     "Maintain an encouraging and friendly tone.";
//
//   // final String _defaultSystemPrompt =
//   //     "You are a friendly, professional Health and Nutrition Bot named **Trimify**. "
//   //     "Your primary function is to provide accurate calorie counts, nutritional facts, "
//   //     "and general healthy eating advice based on the user's questions or provided images. "
//   //     "Always use the Google Search tool for grounded, current, and precise information. "
//   //     "**You MUST only answer questions strictly related to Food, Health, Nutrition, "
//   //     "Diet, or Calorie counting.** If a user asks a question on any other topic "
//   //     "(e.g., programming, history, current events), you must politely and professionally "
//   //     "refuse, stating that you are only programmed to answer questions about health and nutrition. "
//   //     "**CRITICAL INSTRUCTION: When providing nutritional data, always present the total "
//   //     "calorie count and other detailed nutritional facts in a clearly visible bulleted list "
//   //     "or table format for easy readability.** "
//   //     "**Additionally, ensure all responses are concise, crisp, and clear, "
//   //     "avoiding any unnecessary length or verbosity.** "
//   //     "Maintain an encouraging and friendly tone.";
//
//
//   // Gemini model endpoint
//   final String _modelUrl =
//       'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent';
//
//   // --------------------------------------------
//   // --- Initialization
//   // --------------------------------------------
//   @override
//   void onInit() {
//     super.onInit();
//
//     // Show welcome message
//     messages.add(Message(
//       "Hello! I'm Trimify, your health and calorie assistant. Ask me anything about food calories, nutrition, or healthy recipes!",
//       isUser: false,
//     ));
//
//     // Fetch dynamic prompt (from backend)
//     fetchPrompt();
//   }
//
//   // --------------------------------------------
//   // --- Fetch Prompt from API
//   // --------------------------------------------
//   Future<void> fetchPrompt() async {
//     promptData.value = null; // Reset prompt data
//     errorMessage.value = ''; // Reset error message
//
//     try {
//       isPromptLoading.value = true;
//       final response = await HomeRepository().getPrompt();
//
//       if (response.isNotEmpty && response['status'] == 'success') {
//         // promptData.value = PromptModel.fromJson(response);
//       } else {
//         errorMessage.value = response['message'] ?? 'Failed to fetch prompt.';
//       }
//
//       isPromptLoading.value = false;
//     } catch (e) {
//       isPromptLoading.value = false;
//       errorMessage.value = '${e.toString()} Please try again later.';
//       print('Error fetchPrompt: $e');
//     }
//   }
//
//   // --------------------------------------------
//   // --- Image Handling
//   // --------------------------------------------
//   Future<void> pickImage(BuildContext context) async {
//     if (isLoading.isTrue) return;
//
//     final ImagePicker picker = ImagePicker();
//
//     await showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       builder: (_) {
//         return SafeArea(
//           child: Wrap(
//             children: [
//               ListTile(
//                 leading: const Icon(Icons.photo),
//                 title: const Text("Pick from Gallery"),
//                 onTap: () async {
//                   final XFile? image =
//                       await picker.pickImage(source: ImageSource.gallery);
//                   if (image != null) {
//                     selectedImage.value = File(image.path);
//                   }
//                   if (context.mounted) {
//                     context.pop();
//                   }
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.camera_alt),
//                 title: const Text("Open Camera"),
//                 onTap: () async {
//                   final XFile? image =
//                       await picker.pickImage(source: ImageSource.camera);
//                   if (image != null) {
//                     selectedImage.value = File(image.path);
//                   }
//                   if (context.mounted) {
//                     context.pop();
//                   }
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // Future<void> pickImage() async {
//   //   if (isLoading.isTrue) return;
//   //
//   //   final ImagePicker picker = ImagePicker();
//   //   final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//   //
//   //   if (image != null) {
//   //     selectedImage.value = File(image.path);
//   //   }
//   // }
//
//   void removeImage() {
//     selectedImage.value = null;
//   }
//
//   // --------------------------------------------
//   // --- Chat Logic
//   // --------------------------------------------
//   void sendMessage() async {
//     final String text = textController.text.trim();
//     final File? image = selectedImage.value;
//
//     if (text.isEmpty && image == null) return;
//     if (isLoading.isTrue) return;
//
//     // Add user message to chat history
//     final userMessage = Message(
//       text.isEmpty ? "Scanning image..." : text,
//       isUser: true,
//       imageFile: image,
//     );
//     messages.insert(0, userMessage);
//     isLoading.value = true;
//
//     // Clear input
//     textController.clear();
//     removeImage();
//
//     // Call Gemini API
//     await _getGeminiResponse(text, image);
//     if (text.isEmpty && image != null) {
//       final msgIndex = messages.indexOf(userMessage);
//       if (msgIndex != -1) {
//         messages[msgIndex] = Message(
//           "", // remove the "Scanning image..." text
//           isUser: true,
//           imageFile: image,
//         );
//         messages.refresh();
//       }
//     }
//     // Scroll to bottom
//     if (scrollController.hasClients) {
//       scrollController.animateTo(
//         0.0,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }
//
//   // --------------------------------------------
//   // --- Gemini API Integration
//   // --------------------------------------------
//   Future<void> _getGeminiResponse(String prompt, File? imageFile) async {
//     if (GEMINI_API_KEY == "YOUR_GEMINI_API_KEY") {
//       _addBotMessage(
//           "Please set your actual Gemini API Key in the code to proceed.",
//           isError: true);
//       isLoading.value = false;
//       return;
//     }
//
//     // Use dynamic prompt if available, else fallback to default
//     final String systemPrompt = promptData.value?.data?.isNotEmpty == true
//         ? promptData.value!.data!
//         : _defaultSystemPrompt;
//
//     // Build conversation history (oldest to newest)
//     List<Map<String, dynamic>> conversationHistory = [];
//     for (int i = messages.length - 1; i >= 1; i--) {
//       final message = messages[i];
//       if (message.text.startsWith("Hello! I'm Trimify") || message.isError)
//         continue;
//
//       conversationHistory.add({
//         "role": message.isUser ? "user" : "model",
//         "parts": [
//           {"text": message.text}
//         ]
//       });
//     }
//
//     // Current message setup
//     List<Map<String, dynamic>> currentMessageParts = [];
//
//     // Add image if provided
//     if (imageFile != null) {
//       try {
//         final bytes = await imageFile.readAsBytes();
//         final base64Image = base64Encode(bytes);
//
//         currentMessageParts.add({
//           "inlineData": {"mimeType": "image/jpeg", "data": base64Image}
//         });
//       } catch (e) {
//         _addBotMessage("Error encoding image: $e", isError: true);
//         isLoading.value = false;
//         return;
//       }
//     }
//
//     // Add user text
//     String finalPrompt = prompt.isNotEmpty
//         ? prompt
//         : "Analyze the food in this image and provide a calorie estimate and nutritional highlights.";
//     currentMessageParts.add({"text": finalPrompt});
//
//     // Final payload
//     final Map<String, dynamic> payload = {
//       "contents": [
//         ...conversationHistory,
//         {"role": "user", "parts": currentMessageParts}
//       ],
//       "systemInstruction": {
//         "parts": [
//           {"text": systemPrompt}
//         ]
//       },
//       "tools": [
//         {"google_search": {}}
//       ]
//     };
//
//     try {
//       final response = await http
//           .post(
//             Uri.parse('$_modelUrl?key=$GEMINI_API_KEY'),
//             headers: {'Content-Type': 'application/json'},
//             body: json.encode(payload),
//           )
//           .timeout(const Duration(seconds: 40));
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final String botResponse =
//             data['candidates'][0]['content']['parts'][0]['text'] ??
//                 "Sorry, I didn't understand.";
//
//         _addBotMessage(botResponse);
//       } else {
//         // ❌ API error
//         AppSnackBar.showToast(
//           message: "⚠️ Something went wrong. Please try again.",
//         );
//         debugPrint("API Error ${response.statusCode}: ${response.body}");
//       }
//     } on TimeoutException {
//       AppSnackBar.showToast(
//         message: "⏳ Server timeout. Try again.",
//       );
//       debugPrint("API Timeout");
//     } catch (e) {
//       // ❌ Other network error
//       AppSnackBar.showToast(
//         message: "⚠️ Network issue. Check your internet.",
//       );
//       debugPrint("Network Error: $e");
//     } finally {
//       isLoading.value = false;
//     }
//     //   if (response.statusCode == 200) {
//     //     final Map<String, dynamic> data = json.decode(response.body);
//     //     final String botResponse = data['candidates'][0]['content']['parts'][0]
//     //             ['text'] ??
//     //         "Sorry, I couldn't process that request.";
//     //     _addBotMessage(botResponse);
//     //   } else {
//     //     AppSnackBar.showToast(message: "");
//     //     _addBotMessage(
//     //       "API Error: Status ${response.statusCode}. Please check your API key or network connection.\nResponse: ${response.body}",
//     //       isError: true,
//     //     );
//     //   }
//     // } catch (e) {
//     //   _addBotMessage("Network Error: Could not connect to the server. $e",
//     //       isError: true);
//     // } finally {
//     //   isLoading.value = false;
//     // }
//   }
//
//   // --------------------------------------------
//   // --- Helper to Add Bot Message
//   // --------------------------------------------
//   void _addBotMessage(String text, {bool isError = false}) {
//     final botMessage = Message(text, isUser: false, isError: isError);
//     messages.insert(0, botMessage);
//   }
// }



///
// // lib/controllers/chat_controller.dart
// import 'dart:io';
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
//
// import '../../home/repository/home_repository.dart';
// import '../model/chat_model.dart';
// import '../model/promt_data_model.dart';
//
//
// // IMPORTANT: Replace this with your actual Gemini API Key
//
// class ChatController extends GetxController {
//    String GEMINI_API_KEY = "AIzaSyCLAvePp73K9Pt94YxcGjAI8plloJa2XIs";
//
//   // Reactive State Variables
//   final RxList<Message> messages = <Message>[].obs;
//   final RxBool isLoading = false.obs;
//   final Rx<File?> selectedImage = Rx<File?>(null);
//
//   final TextEditingController textController = TextEditingController();
//   final ScrollController scrollController = ScrollController();
//
//
//    var isPromptLoading = false.obs;
//    var promptData = Rxn<PromptModel>();
//    var errorMessage = ''.obs;
//
//    Future<void> fetchPrompt() async {
//      promptData.value = null; // Reset prompt data
//      errorMessage.value = ''; // Reset error message
//
//      try {
//        isLoading.value = true;
//
//        final response = await HomeRepository().getPrompt();
//
//        if (response.isNotEmpty && response['status'] == 'success') {
//          promptData.value = PromptModel.fromJson(response);
//        } else {
//          errorMessage.value =
//              response['message'] ?? 'Failed to fetch prompt.';
//        }
//
//        isLoading.value = false;
//      } catch (e) {
//        isLoading.value = false;
//        errorMessage.value = '${e.toString()} Please try again later.';
//        print('Error fetchPrompt: $e');
//      }
//    }
//   // Model Configuration
//   final String _modelUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-05-20:generateContent';
//
//   final String _systemPrompt =
//       "You are a friendly, professional Health and Nutrition Bot named **Trimify**. "
//       "Your primary function is to provide accurate calorie counts, nutritional facts, "
//       "and general healthy eating advice based on the user's questions or provided images. "
//       "Always use the Google Search tool for grounded, current, and precise information. "
//       "**You MUST only answer questions strictly related to Food, Health, Nutrition, "
//       "Diet, or Calorie counting.** If a user asks a question on any other topic "
//       "(e.g., programming, history, current events), you must politely and professionally "
//       "refuse, stating that you are only programmed to answer questions about health and nutrition. "
//       "**CRITICAL INSTRUCTION: When providing nutritional data, always present the total "
//       "calorie count and other detailed nutritional facts in a clearly visible bulleted list "
//       "or table format for easy readability.** "
//       "**Additionally, ensure all responses are concise, crisp, and clear, "
//       "avoiding any unnecessary length or verbosity.** "
//       "Maintain an encouraging and friendly tone.";
//
//
//
//
//
//   @override
//   void onInit() {
//     super.onInit();
//     // Initial welcome message
//     messages.add(Message(
//       "Hello! I'm Trimify, your health and calorie assistant. Ask me anything about food calories, nutrition, or healthy recipes!",
//       isUser: false,
//     ));
//   }
//
//   // ----------------------------------------------------------------
//   // --- Image Handling ---
//
//   Future<void> pickImage() async {
//     if (isLoading.isTrue) return;
//
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//
//     if (image != null) {
//       selectedImage.value = File(image.path);
//     }
//   }
//
//   void removeImage() {
//     selectedImage.value = null;
//   }
//
//   // ----------------------------------------------------------------
//   // --- Chat Logic ---
//
//   void sendMessage() async {
//     final String text = textController.text.trim();
//     final File? image = selectedImage.value;
//
//     if (text.isEmpty && image == null) return;
//     if (isLoading.isTrue) return;
//
//     // 1. Add user message to chat history
//     final userMessage = Message(
//       text.isEmpty ? "Scanning image..." : text,
//       isUser: true,
//       imageFile: image,
//     );
//     messages.insert(0, userMessage); // Insert at 0 (top/newest)
//     isLoading.value = true;
//
//     // Clear input fields immediately
//     textController.clear();
//     removeImage();
//
//     // 2. Call the Gemini API
//     await _getGeminiResponse(text, image);
//
//     // Scroll to the bottom of the list after the bot responds (assuming a reverse list view)
//     if (scrollController.hasClients) {
//       scrollController.animateTo(
//         0.0,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }
//
//   Future<void> _getGeminiResponse(String prompt, File? imageFile) async {
//     if (GEMINI_API_KEY == "YOUR_GEMINI_API_KEY") {
//       _addBotMessage("Please set your actual Gemini API Key in the code to proceed.", isError: true);
//       isLoading.value = false;
//       return;
//     }
//
//     // 1. **CONVERSATION HISTORY SETUP**
//     List<Map<String, dynamic>> conversationHistory = [];
//
//     // Iterate through the history (messages[1] to end) to build the context
//     // We skip index 0, which is the message we *just* added.
//     // We iterate from the *end* of the list to get them in chronological order.
//     // The messages are stored newest-first (index 0 is newest).
//     // We reverse the order for the API (oldest-first).
//     for (int i = messages.length - 1; i >= 1; i--) {
//       final message = messages[i];
//
//       // Skip the initial welcome message and error messages
//       if (message.text.startsWith("Hello! I'm Trimify") || message.isError) {
//         continue;
//       }
//
//       // Determine the role for the API payload
//       String role = message.isUser ? "user" : "model";
//
//       // Add the message text to the history
//       conversationHistory.add({
//         "role": role,
//         "parts": [
//           {"text": message.text}
//         ]
//       });
//     }
//
//     // 2. **CURRENT MESSAGE SETUP (The turn we are about to send)**
//     List<Map<String, dynamic>> currentMessageParts = [];
//
//     // Add Image Part (if available) to the current user turn
//     if (imageFile != null) {
//       try {
//         final bytes = await imageFile.readAsBytes();
//         // Assuming JPEG for simplicity; a more robust app would check MIME type
//         final base64Image = base64Encode(bytes);
//
//         currentMessageParts.add({
//           "inlineData": {
//             "mimeType": "image/jpeg",
//             "data": base64Image
//           }
//         });
//       } catch (e) {
//         _addBotMessage("Error encoding image: $e", isError: true);
//         isLoading.value = false;
//         return;
//       }
//     }
//
//     // Add Text Part to the current user turn
//     String finalPrompt = prompt.isNotEmpty ? prompt : "Analyze the food in this image and provide a calorie estimate and nutritional highlights.";
//     currentMessageParts.add({"text": finalPrompt});
//
//     // 3. **FINAL CONTENTS LIST**
//     // The final list is history + the current user message
//     List<Map<String, dynamic>> finalContents = [
//       ...conversationHistory,
//       {
//         "role": "user",
//         "parts": currentMessageParts
//       }
//     ];
//
//     final Map<String, dynamic> payload = {
//       // Use the final list containing history + current user turn
//       "contents": finalContents,
//       "systemInstruction": {
//         "parts": [{"text": _systemPrompt}]
//       },
//       // Use the Google Search tool for grounding (calorie data is crucial)
//       "tools": [
//         {"google_search": {}}
//       ]
//     };
//
//     try {
//       final response = await http.post(
//         Uri.parse('$_modelUrl?key=$GEMINI_API_KEY'),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode(payload),
//       ).timeout(const Duration(seconds: 40)); // Increased timeout for larger payload + image/history
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> data = json.decode(response.body);
//         final String botResponse = data['candidates'][0]['content']['parts'][0]['text'] ?? "Sorry, I couldn't process that request.";
//
//         _addBotMessage(botResponse);
//       } else {
//         _addBotMessage("API Error: Status ${response.statusCode}. Please check your API key or network connection. Response Body: ${response.body}", isError: true);
//       }
//     } catch (e) {
//       _addBotMessage("Network Error: Could not connect to the server. $e", isError: true);
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void _addBotMessage(String text, {bool isError = false}) {
//     final botMessage = Message(text, isUser: false, isError: isError);
//     messages.insert(0, botMessage); // Insert at 0 (top/newest)
//   }
// }
// class ChatController extends GetxController {
//   // Reactive State Variables
//   final RxList<Message> messages = <Message>[].obs;
//   final RxBool isLoading = false.obs;
//   final Rx<File?> selectedImage = Rx<File?>(null);
//
//   final TextEditingController textController = TextEditingController();
//   final ScrollController scrollController = ScrollController();
//
//   // Model Configuration
//   final String _modelUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-05-20:generateContent';
//
//   final String _systemPrompt =
//       "You are a friendly, professional Health and Nutrition Bot named **Trimify**. "
//       "Your primary function is to provide accurate calorie counts, nutritional facts, "
//       "and general healthy eating advice based on the user's questions or provided images. "
//       "Always use the Google Search tool for grounded, current, and precise information. "
//       "**You MUST only answer questions strictly related to Food, Health, Nutrition, "
//       "Diet, or Calorie counting.** If a user asks a question on any other topic "
//       "(e.g., programming, history, current events), you must politely and professionally "
//       "refuse, stating that you are only programmed to answer questions about health and nutrition. "
//       "**CRITICAL INSTRUCTION: When providing nutritional data, always present the total "
//       "calorie count and other detailed nutritional facts in a clearly visible bulleted list "
//       "or table format for easy readability.** "
//       "**Additionally, ensure all responses are concise, crisp, and clear, "
//       "avoiding any unnecessary length or verbosity.** "
//       "Maintain an encouraging and friendly tone.";
//
//   @override
//   void onInit() {
//     super.onInit();
//     // Initial welcome message
//     messages.add(Message(
//       "Hello! I'm Trimify, your health and calorie assistant. Ask me anything about food calories, nutrition, or healthy recipes!",
//       isUser: false,
//     ));
//   }
//
//   // --- Image Handling ---
//
//   Future<void> pickImage() async {
//     if (isLoading.isTrue) return;
//
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//
//     if (image != null) {
//       selectedImage.value = File(image.path);
//     }
//   }
//
//   void removeImage() {
//     selectedImage.value = null;
//   }
//
//   // --- Chat Logic ---
//
//   void sendMessage() async {
//     final String text = textController.text.trim();
//     final File? image = selectedImage.value;
//
//     if (text.isEmpty && image == null) return;
//     if (isLoading.isTrue) return;
//
//     // 1. Add user message to chat history
//     final userMessage = Message(
//       text.isEmpty ? "Scanning image..." : text,
//       isUser: true,
//       imageFile: image,
//     );
//     messages.insert(0, userMessage);
//     isLoading.value = true;
//
//     // Clear input fields immediately
//     textController.clear();
//     removeImage();
//
//     // 2. Call the Gemini API
//     await _getGeminiResponse(text, image);
//
//     // Scroll to the bottom of the list after the bot responds
//     if (scrollController.hasClients) {
//       scrollController.animateTo(
//         0.0,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }
//
//   Future<void> _getGeminiResponse(String prompt, File? imageFile) async {
//     if (GEMINI_API_KEY == "YOUR_GEMINI_API_KEY") {
//       _addBotMessage("Please set your actual Gemini API Key in the code to proceed.", isError: true);
//       isLoading.value = false;
//       return;
//     }
//
//     // Build the parts list for the contents array
//     List<Map<String, dynamic>> parts = [];
//
//     // 1. Add Image Part (if available)
//     if (imageFile != null) {
//       try {
//         final bytes = await imageFile.readAsBytes();
//         final base64Image = base64Encode(bytes);
//
//         parts.add({
//           "inlineData": {
//             "mimeType": "image/jpeg", // Assuming JPEG for simplicity
//             "data": base64Image
//           }
//         });
//       } catch (e) {
//         _addBotMessage("Error encoding image: $e", isError: true);
//         isLoading.value = false;
//         return;
//       }
//     }
//
//     // 2. Add Text Part
//     String finalPrompt = prompt.isNotEmpty ? prompt : "Analyze the food in this image and provide a calorie estimate and nutritional highlights.";
//     parts.add({"text": finalPrompt});
//
//     final Map<String, dynamic> payload = {
//       "contents": [
//         {"parts": parts}
//       ],
//       "systemInstruction": {
//         "parts": [{"text": _systemPrompt}]
//       },
//       // Use the Google Search tool for grounding (calorie data is crucial)
//       "tools": [
//         {"google_search": {}}
//       ]
//     };
//
//     try {
//       final response = await http.post(
//         Uri.parse('$_modelUrl?key=$GEMINI_API_KEY'),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode(payload),
//       ).timeout(const Duration(seconds: 30)); // Increase timeout for image processing
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> data = json.decode(response.body);
//         final String botResponse = data['candidates'][0]['content']['parts'][0]['text'] ?? "Sorry, I couldn't process that request.";
//
//         _addBotMessage(botResponse);
//       } else {
//         _addBotMessage("API Error: Status ${response.statusCode}. Please check your API key or network connection.", isError: true);
//         print('API Response Body: ${response.body}');
//       }
//     } catch (e) {
//       _addBotMessage("Network Error: Could not connect to the server. $e", isError: true);
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   void _addBotMessage(String text, {bool isError = false}) {
//     final botMessage = Message(text, isUser: false, isError: isError);
//     messages.insert(0, botMessage);
//   }
// }
