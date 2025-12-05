import 'dart:io';
import 'package:desa/features/chatBoat/controller/food_scan_controller.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:camera/camera.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart'; // <-- ADD THIS IMPORT for navigation
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '../controller/chat_controller.dart';

class FoodScannerScreen extends StatefulWidget {
  const FoodScannerScreen({Key? key}) : super(key: key);

  @override
  _FoodScannerScreenState createState() => _FoodScannerScreenState();
}

class _FoodScannerScreenState extends State<FoodScannerScreen> {
  // --- Find the ChatController instance using GetX
  final ChatController chatController = Get.put(ChatController());
  final FoodScanController controller = Get.put(FoodScanController());

  CameraController? _cameraController;
  late Future<void> _initializeControllerFuture;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final firstCamera = cameras.first;

    _cameraController = CameraController(
      firstCamera,
      ResolutionPreset.high,
    );

    _initializeControllerFuture = _cameraController!.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  // --- HELPER FUNCTION TO PROCESS THE IMAGE AND NAVIGATE ---
  // This avoids code duplication for gallery and camera actions.
  // void _processImageAndNavigate(XFile imageFile) {
  //   if (mounted) {
  //     // 1. Set the image in the ChatController
  //     chatController.selectedImage.value = File(imageFile.path);
  //
  //     // 2. Call the sendMessage method to trigger the API call
  //     chatController.sendMessage();
  //
  //     // 3. Pop the scanner screen to return to the chat screen
  //     context.pop();
  //   }
  // }

  /// --- MODIFIED: Trigger the new controller ---
  // Future<void> _processImage(XFile imageFile) async {
  //   await controller.scanImageAndGetData(File(imageFile.path), context);
  // }

  Future<void> _pickImageFromGallery(BuildContext context) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      // --- UPDATE THIS ---
      // await _processImage(image);
      context.loaderOverlay.show();
      controller.scannedImage = File(image.path);
      await controller.scanImageAndGetData(File(image.path), context);
    }
  }

  Future<void> _takePicture(BuildContext context) async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) return;
    try {
      context.loaderOverlay.show();
      final XFile image = await _cameraController!.takePicture();
      // await _processImage(image);
      controller.scannedImage = File(image.path);
      await controller.scanImageAndGetData(File(image.path), context);
    } catch (e) {
      context.loaderOverlay.hide();
      print('Error taking picture: $e');
    }
  }

  /// Displays a custom bottom sheet when no food is detected in an image.
  ///
  /// [context] is the BuildContext from which to show the sheet.
  /// [onSearch] is a callback for when the user taps "Search & Log Food".
  void showNoFoodDetectedBottomSheet(BuildContext context, {VoidCallback? onSearch}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2E2E2E), // Dark gray background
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
                        border: Border.all(color: Colors.white54, width: 2),
                      ),
                      child: const Center(
                        // An icon that represents food
                        child: Icon(
                          Icons.restaurant_menu_outlined,
                          color: Colors.white54,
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
                  color: Colors.white,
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
                  color: Colors.white70,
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
                    backgroundColor: const Color(0xFF4AA0D5), // Blue color from image
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: const StadiumBorder(),
                  ),
                  child: const Text(
                    "Take a Picture Again",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // 5. Secondary Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context); // Dismiss the sheet first
                    if (onSearch != null) {
                      onSearch(); // Execute the search callback
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF4AA0D5), width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: const StadiumBorder(),
                  ),
                  child: const Text(
                    "Search & Log Food",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4AA0D5),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: InkWell(
            onTap: () {
              context.pop();
            },
            child: CircleAvatar(
              backgroundColor: Colors.black.withOpacity(0.5),
              child: Icon(
                Icons.close,
                color: Colors.white,
                size: 20,
              ),
              radius: 20,
            ),
          ),
        ),
        leadingWidth: 40,
        // actions: [
        //   IconButton(
        //     icon: const Icon(CupertinoIcons.light_max, color: Colors.white),
        //     onPressed: () {},
        //   ),
        // ],
      ),
      body: Stack(
        children: [
          _cameraController == null
              ? const Center(child: CircularProgressIndicator())
              : FutureBuilder<void>(
            future: _initializeControllerFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return Positioned.fill(
                  child: CameraPreview(_cameraController!),
                );
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),

          // --- NEW: Loading Overlay ---
          if (controller.isLoading.value)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text(
                      "Analyzing your meal...",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CupertinoSlidingSegmentedControl<int>(
              backgroundColor: Colors.black.withOpacity(0.5),
              thumbColor: AppColor.primaryColor2,
              groupValue: controller.selectedMealOption.value,
              onValueChanged: (int? value) {
                setState(() {
                  controller.selectedMealOption.value = value!;
                });
              },
              children: const {
                0: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Text('Breakfast', style: TextStyle(color: Colors.white)),
                ),
                1: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Text('Lunch', style: TextStyle(color: Colors.white)),
                ),
                2: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Text('Dinner', style: TextStyle(color: Colors.white)),
                ),
                3: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Text('Snacks', style: TextStyle(color: Colors.white)),
                ),
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Snap a photo, AI Meal Scan\nwill log your meal in seconds',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.image_outlined, size: 40, color: AppColor.primaryColor2),
                  onPressed: () {
                    _pickImageFromGallery(context);
                  },
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor2,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: SvgPicture.asset("assets/homePageIcons/ai_image_scan.svg"),
                    onPressed: () {
                      _takePicture(context);
                    }
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.help_outline, size: 40, color: AppColor.primaryColor2),
                  onPressed: () {
                    showNoFoodDetectedBottomSheet(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}


// import 'package:desa/utils/constants/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:camera/camera.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:image_picker/image_picker.dart';
//
// class FoodScannerScreen extends StatefulWidget {
//   const FoodScannerScreen({Key? key}) : super(key: key);
//
//   @override
//   _FoodScannerScreenState createState() => _FoodScannerScreenState();
// }
//
// class _FoodScannerScreenState extends State<FoodScannerScreen> {
//   int _selectedMealOption = 0;
//   int _selectedScanOption = 0;
//   CameraController? _cameraController;
//   late Future<void> _initializeControllerFuture;
//   final ImagePicker _picker = ImagePicker();
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeCamera();
//   }
//
//   Future<void> _initializeCamera() async {
//     // Obtain a list of the available cameras on the device.
//     final cameras = await availableCameras();
//     // Get a specific camera from the list of available cameras.
//     final firstCamera = cameras.first;
//
//     _cameraController = CameraController(
//       firstCamera,
//       ResolutionPreset.high,
//     );
//
//     // Next, initialize the controller. This returns a Future.
//     _initializeControllerFuture = _cameraController!.initialize();
//     // We need to call setState to rebuild the widget with the camera preview.
//     if (mounted) {
//       setState(() {});
//     }
//   }
//
//   @override
//   void dispose() {
//     // Dispose of the controller when the widget is disposed.
//     _cameraController?.dispose();
//     super.dispose();
//   }
//
//   Future<void> _pickImageFromGallery() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       // You can now use the picked image file
//       print('Image picked: ${image.path}');
//       // Navigate to a new screen to show the image or process it
//     }
//   }
//
//   Future<void> _takePicture() async {
//     try {
//       await _initializeControllerFuture;
//       final XFile image = await _cameraController!.takePicture();
//       print('Picture taken: ${image.path}');
//       // Navigate to a new screen to show the image or process it
//     } catch (e) {
//       print('Error taking picture: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.close, color: Colors.white),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(CupertinoIcons.light_max, color: Colors.white),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: Stack(
//         children: [
//           // Camera Preview
//           _cameraController == null
//               ? const Center(child: CircularProgressIndicator())
//               : FutureBuilder<void>(
//             future: _initializeControllerFuture,
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.done) {
//                 // If the Future is complete, display the preview.
//                 return Positioned.fill(
//                   child: CameraPreview(_cameraController!),
//                 );
//               } else {
//                 // Otherwise, display a loading indicator.
//                 return const Center(child: CircularProgressIndicator());
//               }
//             },
//           ),
//           // Overlay UI
//           // Column(
//           //   children: [
//           //     const Spacer(),
//           //     // Padding(
//           //     //   padding: const EdgeInsets.symmetric(horizontal: 20.0),
//           //     //   child: Row(
//           //     //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           //     //     children: [
//           //     //       const Text(
//           //     //         'Remaining Scans: 3',
//           //     //         style: TextStyle(color: Colors.white, fontSize: 16, shadows: [Shadow(blurRadius: 2.0)]),
//           //     //       ),
//           //     //       ElevatedButton(
//           //     //         onPressed: () {},
//           //     //         style: ElevatedButton.styleFrom(
//           //     //           backgroundColor: Colors.orange,
//           //     //           shape: RoundedRectangleBorder(
//           //     //             borderRadius: BorderRadius.circular(20),
//           //     //           ),
//           //     //         ),
//           //     //         child: const Text('Go Premium'),
//           //     //       ),
//           //     //     ],
//           //     //   ),
//           //     // ),
//           //     // const SizedBox(height: 20),
//           //     // Padding(
//           //     //   padding: const EdgeInsets.symmetric(horizontal: 20.0),
//           //     //   child: CupertinoSlidingSegmentedControl<int>(
//           //     //     backgroundColor: Colors.black.withOpacity(0.5),
//           //     //     thumbColor: Colors.blue,
//           //     //     groupValue: _selectedMealOption,
//           //     //     onValueChanged: (int? value) {
//           //     //       setState(() {
//           //     //         _selectedMealOption = value!;
//           //     //       });
//           //     //     },
//           //     //     children: const {
//           //     //       0: Padding(
//           //     //         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           //     //         child: Text('Meal', style: TextStyle(color: Colors.white)),
//           //     //       ),
//           //     //       1: Padding(
//           //     //         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           //     //         child: Text('Barcode', style: TextStyle(color: Colors.white)),
//           //     //       ),
//           //     //       2: Padding(
//           //     //         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           //     //         child: Text('Label', style: TextStyle(color: Colors.white)),
//           //     //       ),
//           //     //       3: Padding(
//           //     //         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           //     //         child: Text('Menu', style: TextStyle(color: Colors.white)),
//           //     //       ),
//           //     //     },
//           //     //   ),
//           //     // ),
//           //     // const SizedBox(height: 20),
//           //   ],
//           // ),
//         ],
//       ),
//       bottomSheet: Container(
//         padding: const EdgeInsets.all(20),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(20),
//             topRight: Radius.circular(20),
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             CupertinoSlidingSegmentedControl<int>(
//               backgroundColor: Colors.black.withOpacity(0.5),
//               thumbColor: AppColor.primaryColor2,
//               groupValue: _selectedMealOption,
//               onValueChanged: (int? value) {
//                 setState(() {
//                   _selectedMealOption = value!;
//                 });
//               },
//               children: const {
//                 0: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                   child: Text('Breakfast', style: TextStyle(color: Colors.white)),
//                 ),
//                 1: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                   child: Text('Lunch', style: TextStyle(color: Colors.white)),
//                 ),
//                 2: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                   child: Text('Dinner', style: TextStyle(color: Colors.white)),
//                 ),
//                 3: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                   child: Text('Snacks', style: TextStyle(color: Colors.white)),
//                 ),
//               },
//             ),
//             // CupertinoSlidingSegmentedControl<int>(
//             //   groupValue: _selectedScanOption,
//             //   onValueChanged: (int? value) {
//             //     setState(() {
//             //       _selectedScanOption = value!;
//             //     });
//             //   },
//             //   children: const {
//             //     0: Padding(
//             //       padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
//             //       child: Text('Photo'),
//             //     ),
//             //     1: Padding(
//             //       padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
//             //       child: Text('Photo & Hint'),
//             //     ),
//             //   },
//             // ),
//             const SizedBox(height: 20),
//             const Text(
//               'Snap a photo, AI Meal Scan\nwill log your meal in seconds',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16),
//             ),
//             const SizedBox(height: 30),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.image_outlined, size: 40, color: AppColor.primaryColor2),
//                   onPressed: _pickImageFromGallery,
//                 ),
//                 Container(
//                   padding: const EdgeInsets.all(4),
//                   decoration: BoxDecoration(
//                     color: AppColor.primaryColor2,
//                     shape: BoxShape.circle,
//                   ),
//                   child: IconButton(
//                     // icon: const Icon(Icons.center_focus_strong_outlined, size: 40, color: Colors.white),
//                     icon: SvgPicture.asset("assets/homePageIcons/ai_image_scan.svg"),
//                     onPressed: _takePicture,
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.help_outline, size: 40, color: AppColor.primaryColor2),
//                   onPressed: () {},
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }