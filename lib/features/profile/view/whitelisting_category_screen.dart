import 'package:desa/features/profile/controllers/whitelisting_category_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import GetX
import 'package:shimmer/shimmer.dart' show Shimmer;
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/components/error_display/erroe_dispaly.dart' show ErrorDisplay;
import '../../../utils/components/snackbar/app_snackbar.dart' show AppSnackBar;
import '../../../utils/components/text/app_text.dart';
import '../../../utils/components/warning_dispaly.dart' show WarningDisplay;
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_sizer.dart';
import '../../../utils/constants/enum.dart' show SnackbarType;
import '../../../utils/resuableScreenStructure/resuable_screen_structure.dart' show ReusableScreenStructure;
import '../models/whitelisting_model.dart' show WhitelistingData; // Adjust import path for MyManropeText
class WhitelistingCategoryScreen extends StatefulWidget {
  const WhitelistingCategoryScreen({super.key});

  @override
  State<WhitelistingCategoryScreen> createState() =>
      _WhitelistingCategoryScreenState();
}

class _WhitelistingCategoryScreenState
    extends State<WhitelistingCategoryScreen> {
  final WhiteListingController controller = Get.put(WhiteListingController());

  @override
  void initState() {
    super.initState();
    // Fetch data when the screen initializes
    controller.fetchWhiteListingData(context);
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;

    // Set a dummy value for AppSizer.width and height for the shimmer effect to work


    return ReusableScreenStructure(
      title: 'Whitelisting Categories', // Title for your screen
      description: 'Explore various whitelisting categories.', // Description
      bodyContent: Obx(() {
        if (controller.isLoading.value) {
          return buildShimmer(context); // Show shimmer effect while loading
        }
        if (controller.errorMessage.isNotEmpty) {
          return ErrorDisplay(
            onTap: () {
              controller.fetchWhiteListingData(context);
            },
            errorMessage: controller.errorMessage.value,
          );
        }

        if (controller.whiteListingData.value == null ||
            controller.whiteListingData.value!.data == null ||
            controller.whiteListingData.value!.data!.isEmpty) {
          return const WarningDisplay(
            warningMessage: 'No Whitelisting Categories Available.',
          );
        }

        // Display the list of categories
        return ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const BouncingScrollPhysics(), // Use bouncing physics for better UX
          itemCount: controller.whiteListingData.value?.data?.length,
          itemBuilder: (context, index) {
            final category = controller.whiteListingData.value?.data?[index];
            if (category == null) {
              return const SizedBox.shrink(); // Should not happen with checks above
            }
            return _buildCategoryItem(
                width, height, category, index, controller, context);
          },
        );
      }),
    );
  }

  // Shimmer effect for loading state
  Widget buildShimmer(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4, // Placeholder count for shimmer
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: height * 0.01),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[200]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: height * 0.1,
              width: width,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(AppSizer.width * 0.013),
              ),
            ),
          ),
        );
      },
    );
  }

  // Widget to display a single whitelisting category item
  Widget _buildCategoryItem(
      double width, double height, WhitelistingData category, int index,
      WhiteListingController controller, BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      child: GestureDetector( // <--- Wrap with GestureDetector
        onTap: () { // Call the controller's method on tap
          controller.downloadAndOpenPdf(context, category.pdfUrl, index);
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.015),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(width * 0.02),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // You can add an icon here if you have one for categories
              // Example:
              // SvgPicture.asset(
              //   'assets/category_icon.svg', // Replace with your actual icon path
              //   height: height * 0.04,
              //   width: height * 0.04,
              //   color: AppColor.primaryColor1,
              // ),
              // SizedBox(width: width * 0.04),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyManropeText(
                      text: category.title ?? 'No Title',
                      color: AppColor.primaryColor1,
                      fontWeight: FontWeight.w700,
                      fontSize: width * 0.04,
                    ),




                   // SizedBox(height: height * 0.005),
                    // MyManropeText(
                    //   text: category.pdfUrl ?? 'No PDF URL',
                    //   color: AppColor.greyTextColor,
                    //   fontWeight: FontWeight.w500,
                    //   fontSize: width * 0.032,
                    //   maxLines: 2,
                    // ),
                  ],
                ),
              ),
              Obx(() { // Observe downloadingIndexes to show loading indicator on the icon
                final isDownloading = controller.downloadingIndexes.contains(index);
                return isDownloading
                    ? SizedBox(
                  width: width * 0.06,
                  height: width * 0.06,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColor.primaryColor5),
                  ),
                )
                    : IconButton(
                  icon: Icon(Icons.picture_as_pdf, color: AppColor.primaryColor1, size: width * 0.06),
                  onPressed: () {
                    // This onPressed will still work for the icon itself.
                    // It calls the same controller method.
                    controller.downloadAndOpenPdf(context, category.pdfUrl, index);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
// class WhitelistingCategoryScreen extends StatefulWidget {
//   const WhitelistingCategoryScreen({super.key});
//
//   @override
//   State<WhitelistingCategoryScreen> createState() =>
//       _WhitelistingCategoryScreenState();
// }
//
// class _WhitelistingCategoryScreenState
//     extends State<WhitelistingCategoryScreen> {
//   final WhiteListingController controller =
//   Get.put(WhiteListingController());
//
//   @override
//   void initState() {
//     super.initState();
//     // Fetch data when the screen initializes
//     controller.fetchWhiteListingData(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.sizeOf(context).width;
//     var height = MediaQuery.sizeOf(context).height;
//
//     return ReusableScreenStructure(
//       title: 'Whitelisting Categories', // Title for your screen
//       description: 'Explore various whitelisting categories.', // Description
//       bodyContent: Obx(() {
//         if (controller.isLoading.value) {
//           return buildShimmer(context); // Show shimmer effect while loading
//         }
//         if (controller.errorMessage.isNotEmpty) {
//           return ErrorDisplay(
//             onTap: () {
//               controller.fetchWhiteListingData(context);
//             },
//             errorMessage: controller.errorMessage.value,
//           );
//         }
//
//         if (controller.whiteListingData.value == null ||
//             controller.whiteListingData.value!.data == null ||
//             controller.whiteListingData.value!.data!.isEmpty) {
//           return const WarningDisplay(
//             warningMessage: 'No Whitelisting Categories Available.',
//           );
//         }
//
//         // Display the list of categories
//         return ListView.builder(
//           shrinkWrap: true,
//           padding: EdgeInsets.zero,
//           physics: const BouncingScrollPhysics(), // Use bouncing physics for better UX
//           itemCount: controller.whiteListingData.value?.data?.length,
//           itemBuilder: (context, index) {
//             final category = controller.whiteListingData.value?.data?[index];
//             if (category == null) {
//               return const SizedBox.shrink(); // Should not happen with checks above
//             }
//             return _buildCategoryItem(
//                 width, height, category, context);
//           },
//         );
//       }),
//     );
//   }
//
//   // Shimmer effect for loading state
//   Widget buildShimmer(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return ListView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: 4, // Placeholder count for shimmer
//       itemBuilder: (context, index) {
//         return Padding(
//           padding: EdgeInsets.symmetric(vertical: height * 0.01),
//           child: Shimmer.fromColors(
//             baseColor: Colors.grey[200]!,
//             highlightColor: Colors.grey[100]!,
//             child: Container(
//               height: height * 0.1,
//               width: width,
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(AppSizer.width * 0.013),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // Widget to display a single whitelisting category item
//   Widget _buildCategoryItem(
//       double width, double height, WhitelistingData category, BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: height * 0.01),
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.015),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(width * 0.02),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.1),
//               spreadRadius: 1,
//               blurRadius: 3,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             // You can add an icon here if you have one for categories
//             // Example:
//             // SvgPicture.asset(
//             //   'assets/category_icon.svg', // Replace with your actual icon path
//             //   height: height * 0.04,
//             //   width: height * 0.04,
//             //   color: AppColor.primaryColor1,
//             // ),
//             // SizedBox(width: width * 0.04),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   MyManropeText(
//                     text: category.title ?? 'No Title',
//                     color: AppColor.primaryColor1,
//                     fontWeight: FontWeight.w700,
//                     fontSize: width * 0.04,
//                   ),
//                   SizedBox(height: height * 0.005),
//                   MyManropeText(
//                     text: category.pdfUrl ?? 'No PDF URL',
//                     color: AppColor.greyTextColor,
//                     fontWeight: FontWeight.w500,
//                     fontSize: width * 0.032,
//                     maxLines: 2,
//                   ),
//                 ],
//               ),
//             ),
//             // You can add an action button, e.g., to view PDF
//             IconButton(
//               icon: Icon(Icons.picture_as_pdf, color: AppColor.primaryColor1, size: width * 0.06),
//               onPressed: () {
//                 // Handle opening the PDF URL
//                 // Example: Using url_launcher package
//                 // if (category.pdfUrl != null && category.pdfUrl!.isNotEmpty) {
//                 //   launchUrl(Uri.parse(category.pdfUrl!));
//                 // } else {
//                 //   AppSnackBar.showSnackbar(
//                 //       type: SnackbarType.warning, title: 'PDF URL not available', context: context);
//                 // }
//                 AppSnackBar.showSnackbar(
//                     type: SnackbarType.info, title: 'Opening PDF for ${category.title}', context: context);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }