import 'package:desa/features/nutrition/controller/food_recieps_detail_controller.dart';
import 'package:desa/features/progress/controllers/my_nutrition_diary_controller.dart';
import 'package:desa/features/progress/view/widgets/my_nutrition_consumed_food_section.dart';
import 'package:desa/features/progress/view/widgets/my_nutrition_diet_summary_section.dart';
import 'package:desa/utils/cards/search_meal_card.dart';
import 'package:desa/utils/components/appbar/transparent_appBar.dart';
import 'package:desa/utils/components/buttons/how_we_make_recommendations_button.dart';
import 'package:desa/utils/components/customeBottomSheet/custome_bottom_sheet.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/headings/heading_subheading_widget.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/textfields/search_text_fielt.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class MyNutritionDiaryScreen extends StatelessWidget {
  const MyNutritionDiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(MyNutritionDiaryController());
    ScrollController scrollController = ScrollController();
    Future.microtask(() {
      controller.fetchConsumedMealData();
      controller.fetchDietSummaryData();
    });

    // Example refresh function
    Future<void> refreshData() async {
      controller.fetchConsumedMealData();
      controller.fetchDietSummaryData();
    }

    return Scaffold(
      appBar: _buildAppBar(context, controller),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: refreshData,
          color: AppColor.primaryColor1,
          child: SingleChildScrollView(
            controller: scrollController,
            // physics: _getScrollPhysics(controller),
            //  physics: NeverScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeadingSection(controller),
                _buildSearchField(controller, width, height),
                _buildContentSection(controller, width, height),
                // const RecommendationsButton(),
                // SizedBox(height: height * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // App Bar
  PreferredSizeWidget _buildAppBar(
      BuildContext context, MyNutritionDiaryController controller) {
    return TransparentAppBar(
      onTap: () => controller.isSearchFocused.value
          ? controller.onSearchFocusLost()
          : context.pop(),
    );
  }

  // Determine Scroll Physics
  ScrollPhysics _getScrollPhysics(MyNutritionDiaryController controller) {
    return controller.isSearchFocused.value
        ? const NeverScrollableScrollPhysics()
        : const BouncingScrollPhysics();
  }

  // Heading Section
  Widget _buildHeadingSection(MyNutritionDiaryController controller) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
        child: controller.isSearchFocused.value
            ? const SizedBox()
            : FadeTransition(
                opacity: controller.fadeAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeadingSubheadingWidget(
                      heading: AppStrings.myNutritionDiaryHeading,
                      subHeading: AppStrings.myNutritionDiarySubheading,
                    ),
                    SizedBox(height: AppSizer.height * 0.04),
                    MyManropeText(
                      text: "Search Your Meals",
                      color: AppColor.primaryColor2,
                      fontWeight: FontWeight.w900,
                      fontSize: AppSizer.fontSize16,
                    ),
                    MyManropeText(
                      text:
                          "Find the foods you’ve eaten to log them into your diary.",
                      color: AppColor.bodyTextColor,
                      height: AppSizer.height * 0.004,
                      fontWeight: FontWeight.w700,
                      fontSize: AppSizer.fontSize12,
                    ),
                    SizedBox(height: AppSizer.height * 0.01),
                  ],
                ),
              ),
      ),
    );
  }

  // Search Field
  Widget _buildSearchField(
      MyNutritionDiaryController controller, double width, double height) {
    return Container(
      color: Colors.transparent,
      height: AppSizer.height * 0.066,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: controller.positionAnimation,
              builder: (context, child) {
                return Obx(
                  () => Positioned(
                    top: controller.isSearchFocused.value
                        ? AppSizer.height * controller.positionAnimation.value
                        : 0,
                    left: 0,
                    right: 0,
                    child: child!,
                  ),
                );
              },
              child: Obx(
                () => MySearchTextFeild(
                  hintText: controller.isSearchFocused.value
                      ? "Search products..."
                      : 'Search for food, meals, or ingredients...',
                  onTap: controller.onSearchTap,
                  controller: controller.searchController,
                  onChange: (value) {
                    controller.fetchSearchMeal(value);
                  },
                  prifix: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.009,
                      horizontal: width * 0.025,
                    ),
                    child: SvgPicture.asset(
                      'assets/nutritionIcons/searchIcon.svg',
                      width: width * 0.01,
                      height: height * 0.025,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Content Section (Switch between search results and summary)
  Widget _buildContentSection(
      MyNutritionDiaryController controller, double width, double height) {
    return Obx(
      () => controller.isSearchFocused.value
          ? _buildSearchResults(controller, height)
          : _buildSummaryContent(width, height, controller),
    );
  }

  // Search Results
  Widget _buildSearchResults(
    MyNutritionDiaryController controller,
    double height,
  ) {
    return Obx(() {
      if (controller.isLoadingSearch.value) {
        // Display shimmer while loading
        return _buildShimmerList(height);
      } else if (controller.errorMessageSearch.value.isNotEmpty) {
        // Display error message if there's an error
        return ErrorDisplay(
          errorMessage: controller.errorMessageSearch.value,
          onTap: () => controller
              .fetchSearchMeal(controller.searchController.text), // Retry logic
        );
      } else if (controller.searchMealData.value?.data?.isEmpty ?? true) {
        // Display a "no data" message if the list is empty
        return Center(
            child: SizedBox(
          width: AppSizer.width,
          height: AppSizer.height * 0.65,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/nutritionIcons/searchMealIcon.svg',
                width: AppSizer.width * 0.12,
              ),
              SizedBox(
                height: AppSizer.height *
                    0.01, // Increased spacing between the icon and text
              ),
              MyManropeText(
                text: 'No Meals Found!',
                fontWeight: FontWeight.w800,
                fontSize:
                    AppSizer.fontSize18, // Larger font size for the heading
                color: AppColor
                    .primaryColor1, // Use a primary color to highlight the message
              ),
              SizedBox(
                height: AppSizer.height *
                    0.005, // Slightly larger spacing for readability
              ),
              SizedBox(
                width: AppSizer.width * 0.7,
                // Slightly wider for better layout
                child: MyManropeText(
                  text:
                      'Try searching for a different meal or adjust your filters.',
                  textAlign: TextAlign.center,
                  fontSize: AppSizer.fontSize12,
                  // Slightly larger text for easier reading
                  fontWeight: FontWeight.w500,
                  color: AppColor
                      .greyTextColor, // Subtle text color for the description
                ),
              ),
            ],
          ),
        ));
      } else {
        return ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.symmetric(
            horizontal: AppSizer.horizontal20,
          ),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.searchMealData.value?.data?.length ?? 0,
          itemBuilder: (context, index) {
            final meal = controller.searchMealData.value!.data![index];
            return SearchMealCard(
              title: meal.mealTitle ?? 'Unnamed Meal',
              imageUrl: meal.mealImageUrl ?? '',
              description: meal.mealDescription ?? 'No description available.',
              protein: '${meal.mealProtienInGm ?? 0}g',
              fats: '${meal.mealFatsInGm ?? 0}g',
              carbs: '${meal.mealCarbsInGm ?? 0}g',
              calories: '${meal.mealCaloriesInGm ?? 0} kcal',
              selectedValue: (meal.quantity != 0 && meal.quantity != null)
                  ? '${meal.quantity}g'
                  : '',
              // onServingChange: (value) {
              //   controller.numberOfServing.value = value;
              //   // // Remove spaces and 'g' from the selected value
              //   // String quantity = value.replaceAll(RegExp(r'\s|g'), '');
              //   //
              //   // // Check if the new quantity is the same as the previously selected quantity
              //   // if (quantity == meal.quantity.toString()) {
              //   //   // If the same quantity is selected, print a warning message
              //   //   AppSnackBar.showSnackbar(
              //   //       type: SnackbarType.warning,
              //   //       title:
              //   //           "Warning: You have already selected this quantity.",
              //   //       context: context);
              //   //   print('Warning: You have already selected this quantity.');
              //   // } else {
              //   //   // If it's a new quantity, call the addMeal method
              //   //   controller
              //   //       .addMeal(quantity, meal.id.toString(), context)
              //   //       .then((value) {
              //   //     meal.quantity = int.parse(quantity);
              //   //   });
              //   // }
              //   // // Handle any other onChange logic if needed
              // },
              // onMealTypeChange: (value) {
              //   controller.selectedMealType.value = value;
              // },
              // onQuantityChange: (value) {
              //   controller.selectedQuantity.value = value;
              // },

              addMeal: () {
                controller.selectedQuantity.value = '';
                controller.selectedMealType.value = '';
                controller.numberOfServing.value = 1;
                showAddMealBottomSheet(context, controller, meal.id.toString());
                // showModalBottomSheet(
                //   context: context,
                //   shape: RoundedRectangleBorder(
                //     borderRadius:
                //         BorderRadius.vertical(top: Radius.circular(16)),
                //   ),
                //   builder: (BuildContext context) {
                //     return AddMealBottomSheet(
                //       mealTypes: ['Breakfast', 'Lunch', 'Dinner', 'Snack'],
                //       quantities: ['50 g', '100 g', '150 g', '250 g'],
                //       initialServings: 1,
                //       onMealTypeSelected: (value) {},
                //       onQuantitySelected: (value) {},
                //       onServingsChanged: (value) {},
                //       onTap: () {},
                //     );
                //   },
                // );
              },

              onTap: () {
                context.push(AppRoutes.FOOD_RECIPES_DETAIL_SCREEN, extra: {
                  'id': meal.id.toString(),
                  // 'mealType': mealType
                });
              },
            );
          },
        );
      }
    });
  }

  void showAddMealBottomSheet(BuildContext contextt,
      MyNutritionDiaryController controller, String mealId) {
    showModalBottomSheet(
      context: contextt,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(AppSizer.width * 0.05)),
      ),
      builder: (BuildContext context) {
        return AddMealBottomSheet(
          mealTypes: const ['Breakfast', 'Lunch', 'Dinner', 'Snacks'],
          quantities: const ['50 g', '100 g', '150 g', '250 g'],
          initialServings: 1,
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
            // Handle any other onChange logic if needed

            controller.addMeal(mealId, contextt);

            print(controller.selectedQuantity.value);
            print(controller.numberOfServing.value);
            print(controller.selectedMealType.value);
            context.pop();
          },
        );
      },
    );
  }

// Shimmer Effect for Loading State
  Widget _buildShimmerList(double height) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3, // Number of shimmer placeholders
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: AppSizer.height * 0.01),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: height * 0.15,
              margin: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(AppSizer.width * 0.02),
              ),
            ),
          ),
        );
      },
    );
  }

  // Widget _buildSearchResults(
  //     MyNutritionDiaryController controller, double height) {
  //   return SizedBox(
  //     height: height * 0.85,
  //     child: Padding(
  //       padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
  //       child: ListView.builder(
  //         itemCount: 10, // Example static data, replace with actual length
  //         itemBuilder: (context, index) {
  //           return SearchMealCard(
  //             title: 'Chicken Fry',
  //             imageUrl: '',
  //             description: 'A detailed description about Chicken Fry.',
  //             protein: "10g",
  //             fats: "18g",
  //             carbs: "20g",
  //             calories: "250 kcal",
  //             onChange: (value) {},
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }

  // Summary Content (Consumed Food + Diet Summary)
  Widget _buildSummaryContent(
    double width,
    double height,
    MyNutritionDiaryController controller,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: height * .01,
          ),
          MyNutritionConsumedFoodSection(
            controller: controller,
          ),
          SizedBox(height: height * 0.035),
          MyNutritionDietSummarySection(
            controller: controller,
          ),
        ],
      ),
    );
  }
}

// class MyNutritionDiaryScreen extends StatelessWidget {
//   const MyNutritionDiaryScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     final controller = Get.put(MyNutritionDiaryController());
//
//     return Obx(() => Scaffold(
//           appBar: TransparentAppBar(
//             onTap: () => controller.isSearchFocused.value
//                 ? controller.onSearchFocusLost()
//                 : context.pop(),
//           ),
//           body: SafeArea(
//             child: SingleChildScrollView(
//               physics: controller.isSearchFocused.value
//                   ? const NeverScrollableScrollPhysics()
//                   : const BouncingScrollPhysics(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // -- Heading
//                   Obx(
//                     () => Padding(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: AppSizer.horizontal20),
//                       child: controller.isSearchFocused.value
//                           ? const SizedBox()
//                           : FadeTransition(
//                               opacity: controller.fadeAnimation,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const HeadingSubheadingWidget(
//                                     heading: AppStrings.myNutritionDiaryHeading,
//                                     subHeading:
//                                         AppStrings.myNutritionDiarySubheading,
//                                   ),
//                                   SizedBox(height: AppSizer.height * 0.04),
//                                   MyManropeText(
//                                     text: "Search Your Meals",
//                                     color: AppColor.primaryColor2,
//                                     fontWeight: FontWeight.w900,
//                                     fontSize: AppSizer.fontSize16,
//                                   ),
//                                   SizedBox(height: height * 0.01),
//                                   MyManropeText(
//                                     text:
//                                         "Find the foods you’ve eaten to log them into your diary.",
//                                     color: AppColor.bodyTextColor,
//                                     height: width * 0.004,
//                                     fontWeight: FontWeight.w700,
//                                     fontSize: AppSizer.fontSize12,
//                                   ),
//                                   SizedBox(height: height * 0.02),
//                                 ],
//                               ),
//                             ),
//                     ),
//                   ),
//                   // -- Search Field
//                   Container(
//                     color: Colors.transparent,
//                     height: AppSizer.height * 0.066,
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: AppSizer.horizontal20,
//                       ),
//                       child: Stack(
//                         children: [
//                           AnimatedBuilder(
//                             animation: controller.positionAnimation,
//                             builder: (context, child) {
//                               return Obx(
//                                 () => Positioned(
//                                   top: controller.isSearchFocused.value
//                                       ? AppSizer.height *
//                                           controller.positionAnimation.value
//                                       : 0,
//                                   left: 0,
//                                   right: 0,
//                                   child: child!,
//                                 ),
//                               );
//                             },
//                             child: Obx(
//                               () => MySearchTextFeild(
//                                 hintText: controller.isSearchFocused.value
//                                     ? "Search products..."
//                                     : 'Search for food, meals, or ingredients...',
//                                 onTap: controller.onSearchTap,
//                                 prifix: Padding(
//                                   padding: EdgeInsets.symmetric(
//                                     vertical: AppSizer.height * 0.009,
//                                     horizontal: AppSizer.width * 0.025,
//                                   ),
//                                   child: SvgPicture.asset(
//                                     'assets/nutritionIcons/searchIcon.svg',
//                                     width: AppSizer.width * 0.01,
//                                     height: AppSizer.height * 0.025,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   // -- Content
//                   Obx(
//                     () => controller.isSearchFocused.value
//                         ?
//                         // Meal Card
//                         SizedBox(
//                             height: height * 0.85,
//                             child: Padding(
//                               padding: EdgeInsets.only(
//                                 left: AppSizer.horizontal20,
//                                 right: AppSizer.horizontal20,
//                               ),
//                               child: ListView.builder(
//                                 itemCount: 10,
//                                 itemBuilder: (context, index) {
//                                   return SearchMealCard(
//                                     title: 'Chicken Fry',
//                                     imageUrl: '',
//                                     description:
//                                         '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.
//
//                     Why do we use it?
//                     It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).
//
//
//                     Where does it come from?
//                     Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of "de Finibus Bonorum et Malorum" (The Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during the Renaissance. The first line of Lorem Ipsum, "Lorem ipsum dolor sit amet..", comes from a line in section 1.10.32.
//
//                     The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form, accompanied by English versions from the 1914 translation by H. Rackham.
//
//                     Where can I get some?
//                     There are many variations ofred alteration in some form, by injected humour, or randomised words which don't look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn't anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet. It uses a dictionary of over 200 Latin words, combined with a handful of model sentence structures, to generate Lorem Ipsum which looks reasonable. The generated Lorem Ipsum is therefore always free from repetition, injected humour, or non-characteristic words etc.''',
//                                     protein: "10g",
//                                     fats: "18g",
//                                     carbs: "20g",
//                                     calories: "250 kcal",
//                                     onChange: (value) {},
//                                   );
//                                 },
//                               ),
//                             ),
//                           )
//                         :
//                         // Consumed Food And Diet Summary
//                         Padding(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: AppSizer.horizontal15),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const MyNutritionConsumedFoodSection(),
//                                 SizedBox(height: height * 0.04),
//                                 const MyNutritionDietSummarySection(),
//                               ],
//                             ),
//                           ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ));
//   }
// }
