import 'package:desa/features/progress/controllers/my_nutrition_diary_controller.dart';
import 'package:desa/features/progress/view/widgets/my_nutrition_consumed_food_section.dart';
import 'package:desa/features/progress/view/widgets/my_nutrition_diet_summary_section.dart';
import 'package:desa/utils/cards/search_meal_card.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/textfields/search_text_fielt.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class MyNutritionDiaryScreen extends StatelessWidget {
  const MyNutritionDiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(MyNutritionDiaryController());

    return Scaffold(
        body: Obx(
      () => SingleChildScrollView(
        physics: controller.isSearchFocused.value
            ? const NeverScrollableScrollPhysics()
            : const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -- Back Button
            Obx(
              () => Padding(
                padding: EdgeInsets.only(
                  top: AppSizer.height * 0.02,
                  left: AppSizer.width * 0.03,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    controller.isSearchFocused.value
                        ? IconButton(
                            icon: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: AppSizer.width * 0.04,
                            ),
                            onPressed: () {
                              controller.onSearchFocusLost();
                            },
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            ),
            // -- Heading
            Obx(
              () => Padding(
                padding: EdgeInsets.only(
                  top: controller.isSearchFocused.value
                      ? 1.5
                      : AppSizer.vertical15,
                  left: AppSizer.horizontal20,
                  right: AppSizer.horizontal20,
                ),
                child: controller.isSearchFocused.value
                    ? const SizedBox()
                    : FadeTransition(
                        opacity: controller.fadeAnimation,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MySofiaSansText(
                              text: AppStrings.myNutritionDiaryHeading,
                              fontSize: AppSizer.fontSize30,
                              fontWeight: FontWeight.w800,
                            ),
                            SizedBox(height: height * 0.01),
                            MyManropeText(
                              text: AppStrings.myNutritionDiarySubheading,
                              color: AppColor.bodyTextColor,
                              height: width * 0.004,
                              fontWeight: FontWeight.w700,
                              fontSize: AppSizer.fontSize12,
                            ),
                            SizedBox(height: AppSizer.height * 0.04),
                            MyManropeText(
                              text: "Search Your Meals",
                              color: AppColor.primaryColor2,
                              fontWeight: FontWeight.w900,
                              fontSize: AppSizer.fontSize16,
                            ),
                            SizedBox(height: height * 0.01),
                            MyManropeText(
                              text:
                                  "Find the foods you’ve eaten to log them into your diary.",
                              color: AppColor.bodyTextColor,
                              height: width * 0.004,
                              fontWeight: FontWeight.w700,
                              fontSize: AppSizer.fontSize12,
                            ),
                            SizedBox(height: height * 0.02),
                          ],
                        ),
                      ),
              ),
            ),
            // -- Search Field
            Container(
              color: Colors.transparent,
              height: AppSizer.height * 0.066,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizer.horizontal20,
                ),
                child: Stack(
                  children: [
                    AnimatedBuilder(
                      animation: controller.positionAnimation,
                      builder: (context, child) {
                        return Obx(
                          () => Positioned(
                            top: controller.isSearchFocused.value
                                ? AppSizer.height *
                                    controller.positionAnimation.value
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
                          prifix: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: AppSizer.height * 0.009,
                              horizontal: AppSizer.width * 0.025,
                            ),
                            child: SvgPicture.asset(
                              'assets/nutritionIcons/searchIcon.svg',
                              width: AppSizer.width * 0.01,
                              height: AppSizer.height * 0.025,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // -- Content
            Obx(
              () => controller.isSearchFocused.value
                  ?
                  // Meal Card
                  SizedBox(
                      height: height * 0.85,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: AppSizer.horizontal20,
                          right: AppSizer.horizontal20,
                        ),
                        child: ListView.builder(
                          itemCount: 10,
                          itemBuilder: (context, index) {
                            return SearchMealCard(
                              title: 'Chicken Fry',
                              imageUrl: '',
                              description:
                                  '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.

Why do we use it?
It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).


Where does it come from?
Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of "de Finibus Bonorum et Malorum" (The Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during the Renaissance. The first line of Lorem Ipsum, "Lorem ipsum dolor sit amet..", comes from a line in section 1.10.32.

The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form, accompanied by English versions from the 1914 translation by H. Rackham.

Where can I get some?
There are many variations ofred alteration in some form, by injected humour, or randomised words which don't look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn't anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet. It uses a dictionary of over 200 Latin words, combined with a handful of model sentence structures, to generate Lorem Ipsum which looks reasonable. The generated Lorem Ipsum is therefore always free from repetition, injected humour, or non-characteristic words etc.''',
                              protein: "10g",
                              fats: "18g",
                              carbs: "20g",
                              calories: "250 kcal",
                              onChange: (value) {},
                            );
                          },
                        ),
                      ),
                    )
                  :
                  // Consumed Food And Diet Summary
                  Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: AppSizer.horizontal15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const MyNutritionConsumedFoodSection(),
                          SizedBox(height: height * 0.04),
                          const MyNutritionDietSummarySection(),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    ));
  }
}
