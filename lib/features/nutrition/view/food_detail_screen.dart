import 'package:desa/features/nutrition/models/food_detail_model.dart';
import 'package:flutter/material.dart';

import 'widget/food_detail_widget.dart';

class FoodDetailScreen extends StatelessWidget {
  final bool isApproved;
  final String id;

  const FoodDetailScreen({
    super.key,
    required this.isApproved,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final title = isApproved ? 'Approved Foods' : 'Non-Approved Foods';
    final description = isApproved
        ? 'Hydration is key for metabolism and energy levels. Stick to water, herbal teas, and black coffee to keep you hydrated without added sugars.'
        : 'List of non-approved foods to avoid for better health.';

    // Approved food list
    final approvedFoodList = [
      FoodDetailModel(name: 'Mineral Water', quantity: '8-10 cups per day'),
      FoodDetailModel(name: 'Milk', quantity: '30mls per day'),
      FoodDetailModel(name: 'Herbal Tea', quantity: '1-2 cups per day'),
      FoodDetailModel(name: 'Black Coffee', quantity: '1-2 cups per day'),
    ];

    // Non-approved food list
    final nonApprovedFoodList = [
      FoodDetailModel(name: 'Sugary Drinks'),
      FoodDetailModel(name: 'Fried Foods'),
      FoodDetailModel(name: 'High-fat Dairy Products'),
      FoodDetailModel(name: 'Processed Snacks'),
    ];

    final listOfFood = isApproved ? approvedFoodList : nonApprovedFoodList;

    return FoodDetailWidget(
      title: title,
      isApproved: isApproved,
      description: description,
      listOfFood: listOfFood,
    );
  }
}

// Updated FoodDetailModel class with optional quantity

// FoodDetailModel class for defining food details

// class FoodDetailScreen extends StatelessWidget {
//   const FoodDetailScreen({
//     Key? key,
//   }) : super(key: key);
//
//
//   @override
//   Widget build(BuildContext context) {
//     return FoodDetailWidget(
//       title: 'Fluids',
//       isApproved: true,
//       description:
//           'Hydration is key for metabolism and energy levels. Stick to water, herbal teas, and black coffee to keep you hydrated without added sugars.',
//       listOfFood: [
//         FoodDetailModel(name: 'Mineral Water', quantity: '8-10 cups per day'),
//         FoodDetailModel(name: 'Milk', quantity: '30mls per day'),
//         FoodDetailModel(name: 'Thin Slice of Ginger', quantity: '1-2 pieces per day'),
//         FoodDetailModel(name: 'Herbal Tea', quantity: '1-2 cups per day'),
//         FoodDetailModel(name: 'Black Coffee', quantity: '1-2 cups per day'),
//         FoodDetailModel(name: 'Soda Water', quantity: '1-2 cups per day'),
//         FoodDetailModel(name: 'Soda Water', quantity: '1-2 cups per day'),
//         FoodDetailModel(name: 'Soda Water', quantity: '1-2 cups per day'),
//         FoodDetailModel(name: 'Soda Water', quantity: '1-2 cups per day'),
//         FoodDetailModel(name: 'Soda Water', quantity: '1-2 cups per day'),
//       ],
//     );
//   }
// }
// class FoodDetailWidget extends StatelessWidget {
//   final String title;
//   final String description;
//   final List<FoodDetailModel> listOfFood;
//
//   const FoodDetailWidget({
//     Key? key,
//     required this.title,
//     required this.description,
//     required this.listOfFood,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.appBackgroundColor,
//       appBar: const TransparentAppBar(),
//       body: Padding(
//         padding: EdgeInsets.symmetric(
//           vertical: AppSizer.vertical6,
//           horizontal: AppSizer.horizontal20,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Title and Description
//             MyManropeText(
//               text: title,
//               fontSize: AppSizer.fontSize22,
//               fontWeight: FontWeight.w900,
//             ),
//             SizedBox(height: AppSizer.height * 0.01),
//             MyManropeText(
//               text: description,
//               color: AppColor.greyTextColor,
//               fontWeight: FontWeight.w500,
//             ),
//             SizedBox(height: AppSizer.height * 0.025),
//
//             // Custom Table with Borders
//             Table(
//               border: TableBorder(
//                 top: BorderSide(color: AppColor.primaryColor1, width: 1.5),
//                 bottom: BorderSide(color: AppColor.primaryColor1, width: 1.5),
//                 left: BorderSide(color: AppColor.primaryColor1, width: 1.5),
//                 right: BorderSide(color: AppColor.primaryColor1, width: 1.5),
//                 horizontalInside: BorderSide(
//                   color: AppColor.primaryColor1.withOpacity(0.9),
//                   // Horizontal inner borders
//                   width: 1.5,
//                 ),
//                 verticalInside: BorderSide(
//                   color: AppColor.primaryColor1.withOpacity(0.9),
//                   // Vertical inner borders
//                   width: 1.5,
//                 ),
//               ),
//               columnWidths: const {
//                 0: FlexColumnWidth(1), // Adjusts width of the 'Name' column
//                 1: FlexColumnWidth(1), // Adjusts width of the 'Quantity' column
//               },
//               children: [
//                 // Header Row
//                 TableRow(
//                   decoration: BoxDecoration(
//                     color: AppColor.primaryColor1,
//                   ),
//                   children: [
//                     Center(
//                       child: Padding(
//                         padding:
//                             EdgeInsets.symmetric(vertical: AppSizer.vertical2),
//                         child: MySofiaSansText(
//                           text: 'Name',
//                           color: Colors.white,
//                           fontWeight: FontWeight.w700,
//                           fontSize: AppSizer.fontSize14,
//                         ),
//                       ),
//                     ),
//                     Center(
//                       child: Padding(
//                         padding:
//                             EdgeInsets.symmetric(vertical: AppSizer.vertical2),
//                         child: MySofiaSansText(
//                           text: 'Quantity',
//                           color: Colors.white,
//                           fontWeight: FontWeight.w700,
//                           fontSize: AppSizer.fontSize14,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 // Data Rows
//                 ...listOfFood.map((food) {
//                   return TableRow(
//                     decoration: BoxDecoration(
//                       color: AppColor.primaryColor4.withOpacity(0.7),
//                     ),
//                     children: [
//                       Center(
//                         child: Padding(
//                           padding: EdgeInsets.symmetric(
//                               vertical: AppSizer.vertical6),
//                           child: MyManropeText(
//                             text: food.name,
//                             color: AppColor.primaryColor1,
//                             fontSize: AppSizer.fontSize12,
//                           ),
//                         ),
//                       ),
//                       Center(
//                         child: Padding(
//                           padding: EdgeInsets.symmetric(
//                               vertical: AppSizer.vertical6),
//                           child: MyManropeText(
//                             text: food.quantity,
//                             color: AppColor.primaryColor1,
//                             fontSize: AppSizer.fontSize12,
//                           ),
//                         ),
//                       ),
//                     ],
//                   );
//                 }).toList(),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // Model class to hold fluid data
// class FoodDetailModel {
//   final String name;
//   final String quantity;
//
//   FoodDetailModel({
//     required this.name,
//     required this.quantity,
//   });
// }
