
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:desa/features/chatBoat/controller/food_scan_controller.dart';
import 'package:desa/features/chatBoat/model/scanned_meal_data.dart';
import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/buttons/customeElevatedButton.dart';
import 'package:desa/utils/components/customeBottomSheet/custome_bottom_sheet.dart';
import 'package:desa/utils/components/image/app_cache_image.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class MealConfirmationScreen extends StatelessWidget {
  final FoodScanController controller = Get.put(FoodScanController());

  MealConfirmationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    final List<Color> cardColors = [
      AppColor.caloriesRed,
      AppColor.proteinBlue,
      AppColor.fatsYellow,
      AppColor.carbsGreen,
    ];

    return Scaffold(
      appBar: const TransparentAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          // padding: const EdgeInsets.all(16.0),
          child: Obx(() {
            final ScannedMealData? meal = controller.scannedData.value;

            final gridData = [
              {'title': 'Calories', 'value': "${meal?.calories} kcal"},
              {'title': 'Protein', 'value': "${meal?.protein} g"},
              {'title': 'Fat', 'value': "${meal?.fats} g"},
              {'title': 'Carbs', 'value': "${meal?.carbs} g"},
            ];

            if (meal == null) {
              return const Center(child: Text("No meal data found."));
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                controller.scannedImage != null
                ? Container(
                  height: AppSizer.height * 0.4,
                  width: AppSizer.width,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: FileImage(File(controller.scannedImage!.path)),
                    ),
                  )
                )
                : Container(
                  height: AppSizer.height * 0.3,
                  width: AppSizer.width,
                  color: AppColor.greyTextColor.withOpacity(0.2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: height * 0.06),
                      Icon(
                        Icons.image,
                        color: AppColor.greyTextColor,
                        size: AppSizer.width * 0.1,
                      ),
                      SizedBox(height: height * 0.01),
                      MyManropeText(
                        text: 'Image not available',
                        color: AppColor.black,
                        fontSize: AppSizer.fontSize12,
                      ),
                    ],
                  ),
                ),


                // AppCacheImage(
                //   image: controller.imageUrl.value,
                //   height: AppSizer.height * 0.3,
                //   width: AppSizer.width,
                //   fit: BoxFit.fill,
                //   isNetworkImage: true,
                //   errorWidget: Container(
                //     height: AppSizer.height * 0.3,
                //     width: AppSizer.width,
                //     color: AppColor.greyTextColor.withOpacity(0.2),
                //     child: Column(
                //       crossAxisAlignment: CrossAxisAlignment.center,
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         SizedBox(height: height * 0.06),
                //         Icon(
                //           Icons.image,
                //           color: AppColor.greyTextColor,
                //           size: AppSizer.width * 0.1,
                //         ),
                //         SizedBox(height: height * 0.01),
                //         MyManropeText(
                //           text: 'Image not available',
                //           color: AppColor.black,
                //           fontSize: AppSizer.fontSize12,
                //         ),
                //       ],
                //     ),
                //   ),
                // ),

                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppSizer.horizontal20,
                      vertical: AppSizer.vertical15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyManropeText(
                        text: meal.title ?? '',
                        color: AppColor.primaryColor2,
                        fontSize: AppSizer.fontSize18,
                      ),

                      SizedBox(height: height * 0.01),
                      const Divider(),
                      SizedBox(height: height * 0.01),

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          MyManropeText(
                            text: 'Nutritional Information',
                            color: AppColor.primaryColor2,
                            fontSize: width * 0.038,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: height * 0.005,
                                horizontal: width * 0.02),
                            decoration: BoxDecoration(
                                color: AppColor.cardBackGroundBlueColor,
                                border: Border.all(
                                    color: AppColor.primaryColor2),
                                borderRadius: BorderRadius.circular(
                                    width * 0.02)),
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  "assets/nutritionIcons/serving.svg",
                                  width: width * 0.05,
                                  height: height * 0.02,
                                ),
                                SizedBox(
                                  width: width * 0.015,
                                ),
                                MyManropeText(
                                  text: 'Serving(s): ',
                                  color: AppColor.primaryColor1,
                                  fontSize: width * 0.032,
                                  fontWeight: FontWeight.w700,
                                ),
                                Obx(
                                  () => MyManropeText(
                                    text: '${controller.numberOfServing.value}',
                                    color: AppColor.primaryColor1,
                                    fontSize: width * 0.032,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: height * 0.015),
                      GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: width * 0.05,
                          mainAxisSpacing: height * 0.02,
                          childAspectRatio: width / (height * 0.135),
                        ),
                        itemCount: gridData.length,
                        itemBuilder: (context, index) {
                          final item = gridData[index];
                          return Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: AppSizer.horizontal10),
                            decoration: BoxDecoration(
                                color: cardColors[index].withOpacity(0.2),
                                borderRadius:
                                BorderRadius.circular(width * 0.025),
                                border: Border.all(color: cardColors[index])),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                MyManropeText(
                                  text: "${item['title']!}:",
                                  color: AppColor.greyTextColor,
                                  fontWeight: FontWeight.w800,
                                ),
                                SizedBox(width: width * 0.015),
                                SizedBox(
                                  width: width * 0.2,
                                  child: MyManropeText(
                                    text: item['value']!,
                                    color: AppColor.greyTextColor,
                                    fontWeight: FontWeight.w500,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      SizedBox(height: height * 0.01),

                      // _buildNutritionCard(meal),
                    ],
                  ),
                ),

                ///
                // Text(
                //   meal.title,
                //   textAlign: TextAlign.center,
                //   style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                // ),
                // const SizedBox(height: 24),
                //
                // _buildNutritionCard(meal),
                //
                // const SizedBox(height: 24),
                // _buildMealTypeSelector(),
                // const SizedBox(height: 24),

                /// button
                // ElevatedButton.icon(
                //   icon: const Icon(Icons.add_circle_outline),
                //   label: const Text("Add to Diary"),
                //   style: ElevatedButton.styleFrom(
                //     padding: const EdgeInsets.symmetric(vertical: 16),
                //     textStyle: const TextStyle(fontSize: 18),
                //   ),
                //   onPressed: () {
                //     controller.addScannedMealToDiary(context);
                //   },
                // ),
              ],
            );
          },),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: AppSizer.horizontal20,
          right: AppSizer.horizontal20,
          bottom: Platform.isIOS ? AppSizer.vertical10 : AppSizer.vertical5,
          top: AppSizer.vertical10,
        ),
        child: CustomeButton(
          text: "Add to Meal",
          onPressed: () {
            // controller.addScannedMealToDiary(context);
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(AppSizer.width * 0.05)),
              ),
              builder: (BuildContext contextt) {
                return AddMealBottomSheet(
                  mealTypes: const ['Breakfast', 'Lunch', 'Dinner', 'Snacks'],
                  quantities: const ['50 g', '100 g', '150 g', '250 g'],
                  initialServings: 1,
                  selectedServings: controller.numberOfServing.value,
                  selectedMealType: controller.selectedMealType.value,
                  selectedQuantity: controller.selectedQuantity.value,
                  onMealTypeSelected: (selectedMeal) {
                    controller.selectedMealType.value = selectedMeal;
                  },
                  onQuantitySelected: (selectedQuantity) {
                    controller.selectedQuantity.value = selectedQuantity;
                  },
                  onServingsChanged: (newServings) {
                    controller.numberOfServing.value = newServings;
                  },
                  onTap: () {
                    print("111111");
                    // controller.addMeal(mealId, contextt);
                    contextt.pop();
                    controller.addScannedMealToDiary(context);
                  },
                );
              },
            );
          },
          horizontalPadding: width * 0.35,
        ),
      ),
    );
  }

  Widget _buildNutritionCard(ScannedMealData meal) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("Estimated Nutritional Info", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const Divider(height: 20),
            _nutritionRow("Calories", "${meal.calories} kcal"),
            _nutritionRow("Protein", "${meal.protein} g"),
            _nutritionRow("Fats", "${meal.fats} g"),
            _nutritionRow("Carbs", "${meal.carbs} g"),
          ],
        ),
      ),
    );
  }

  Widget _nutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildMealTypeSelector() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: controller.selectedMealType.value,
            isExpanded: true,
            items: ['Breakfast', 'Lunch', 'Dinner', 'Snacks']
                .map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              if (newValue != null) {
                controller.selectedMealType.value = newValue;
              }
            },
          ),
        ),
      ),
    );
  }
}