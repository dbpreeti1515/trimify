import 'package:desa/features/nutrition/controller/food_recieps_detail_controller.dart';
import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/expandableTextWidget/expandableTextWidget.dart';
import 'package:desa/utils/components/image/custome_network_image.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:desa/utils/customeDropDown/search_meal_drop_down.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class FoodRecipesDetailScreen extends StatelessWidget {
  final String id;

  FoodRecipesDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    FoodRecipesDetailController controller =
        Get.put(FoodRecipesDetailController());

    controller.fetchFoodRecipesFood(id);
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
          child: Obx(
            () {
              if (controller.isLoading.value) {
                return _buildShimmerLoading(
                    context, width, height); // Show shimmer while loading
              }
              if (controller.errorMessage.value.isNotEmpty) {
                return ErrorDisplay(
                    onTap: () {
                      controller.fetchFoodRecipesFood(id);
                    },
                    errorMessage: controller.errorMessage.value);
              }
              var foodData = controller.foodRecipesFoodData.value?.data;
              if (foodData == null) {
                return const WarningDisplay();
              }

              final gridData = [
                {'title': 'Calories', 'value': foodData.mealCaloriesInGm ?? ''},
                {'title': 'Protein', 'value': foodData.mealProtienInGm ?? ''},
                {'title': 'Fat', 'value': foodData.mealFatsInGm ?? ''},
                {'title': 'Carbs', 'value': foodData.mealCarbsInGm ?? ''},
              ];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomNetworkImage(
                    imageUrl: foodData.mealImageUrl ?? '',
                    height: AppSizer.height * 0.3,
                    width: AppSizer.width,
                    fit: BoxFit.fill,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: AppSizer.horizontal20,
                        vertical: AppSizer.vertical15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyManropeText(
                          text: foodData.mealTitle ?? '',
                          color: AppColor.primaryColor2,
                          fontSize: AppSizer.fontSize18,
                        ),
                        SizedBox(height: height * 0.006),
                        ExpandableText(
                          description: foodData.mealDescription ?? '',
                        ),
                        // MyManropeText(
                        //   text: foodData.mealDescription ?? '',
                        //   color: AppColor.greyTextColor,
                        //   fontSize: AppSizer.fontSize12,
                        //   fontWeight: FontWeight.w500,
                        // ),
                        SizedBox(height: height * 0.01),
                        const Divider(),
                        SizedBox(height: height * 0.01),
                        MyManropeText(
                          text: 'Nutritional Information (per serving)',
                          color: AppColor.primaryColor2,
                          fontSize: AppSizer.fontSize18,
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
                        const Divider(),
                        SizedBox(height: height * 0.015),
                        MyManropeText(
                          text: 'Ingredients:',
                          color: AppColor.primaryColor2,
                          fontSize: AppSizer.fontSize18,
                        ),
                        SizedBox(height: height * 0.01),
                        ListView.builder(
                          itemCount: controller.foodRecipesFoodData.value!.data!
                              .ingredients!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final item = controller.foodRecipesFoodData.value!
                                .data!.ingredients![index];
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: AppSizer.horizontal10,
                                  vertical: AppSizer.vertical1),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyManropeText(
                                    text: "${(index + 1).toString()}.",
                                    fontSize: AppSizer.fontSize15,
                                    color: AppColor.greyTextColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  SizedBox(width: width * 0.025),
                                  Expanded(
                                    child: MyManropeText(
                                      text: item.steps!,
                                      fontSize: AppSizer.fontSize15,
                                      color: AppColor.greyTextColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        MyManropeText(
                          text: 'Instructions:',
                          color: AppColor.primaryColor2,
                          fontSize: AppSizer.fontSize18,
                        ),
                        SizedBox(height: height * 0.01),
                        ListView.builder(
                          itemCount: controller.foodRecipesFoodData.value!.data!
                              .instructions!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final item = controller.foodRecipesFoodData.value!
                                .data!.instructions![index];
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: AppSizer.horizontal10,
                                  vertical: AppSizer.vertical1),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyManropeText(
                                    text: "${(index + 1).toString()}.",
                                    fontSize: AppSizer.fontSize15,
                                    color: AppColor.greyTextColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  SizedBox(width: width * 0.025),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MyManropeText(
                                          text: item.title!,
                                          fontSize: AppSizer.fontSize15,
                                          color: AppColor.greyTextColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        MyManropeText(
                                          text: item.description!,
                                          fontSize: AppSizer.fontSize15,
                                          color: AppColor.greyTextColor,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          height: height * 0.05,
                        ),

                        Center(
                          child: SearchMealDropDown(
                            items: const ['50 g', '100 g', '150 g', "200 g"],
                            selectedValue: controller.selectedMeal.value,
                            onSelected: (value) {
                              controller.selectedMeal2.value = value;
                              String quantity =
                                  value.replaceAll(RegExp(r'\s|g'), '');

                              // Check if the new quantity is the same as the previously selected quantity
                              if (value == controller.selectedMeal.value) {
                                // If the same quantity is selected, print a warning message
                                AppSnackBar.showSnackbar(
                                    type: SnackbarType.warning,
                                    title:
                                        "Warning: You have already selected this quantity.",
                                    context: context);
                                print(
                                    'Warning: You have already selected this quantity.');
                              } else {
                                // If it's a new quantity, call the addMeal method
                                controller
                                    .addMeal(quantity, id, context)
                                    .then((value) {
                                  controller.selectedMeal.value =
                                      controller.selectedMeal2.value;
                                });
                              }
                              // controller.addMeal(value, id, context);

                              // setState(() {
                              //   selectedValue = value;
                              //   widget.onChange(value);
                              // });
                            },
                          ),
                        ),
                        SizedBox(
                          height: height * 0.2,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerLoading(
      BuildContext context, double width, double height) {
    return Shimmer.fromColors(
      baseColor: AppColor.shimmerBaseColor,
      highlightColor: AppColor.shimmerHighlightColor,
      // color: AppColor.shimmerContentColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: width,
            height: height * 0.3,
            color: AppColor.shimmerContentColor,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: AppSizer.horizontal20,
                vertical: AppSizer.vertical15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: width * 0.5,
                  height: height * 0.02,
                  color: Colors.white,
                ),
                SizedBox(height: height * 0.01),
                Container(
                  width: width * 0.8,
                  height: height * 0.015,
                  color: Colors.white,
                ),
                SizedBox(height: height * 0.01),
                const Divider(),
                SizedBox(height: height * 0.01),
                Container(
                  width: width * 0.6,
                  height: height * 0.02,
                  color: Colors.white,
                ),
                SizedBox(height: height * 0.015),
                GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: width * 0.05,
                    mainAxisSpacing: height * 0.02,
                    childAspectRatio: width / (height * 0.135),
                  ),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Container(
                      color: Colors.white,
                      height: height * 0.08,
                    );
                  },
                ),
                SizedBox(height: height * 0.01),
                const Divider(),
                SizedBox(height: height * 0.015),
                Container(
                  width: width * 0.6,
                  height: height * 0.02,
                  color: Colors.white,
                ),
                SizedBox(height: height * 0.01),
                ListView.builder(
                  itemCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: AppSizer.vertical1),
                      child: Row(
                        children: [
                          Container(
                            width: width * 0.05,
                            height: height * 0.02,
                            color: Colors.white,
                          ),
                          SizedBox(width: width * 0.025),
                          Expanded(
                            child: Container(
                              height: height * 0.02,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
