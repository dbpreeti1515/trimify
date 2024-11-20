import 'package:desa/utils/cards/Image_title_subtitle_card.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class NutritionProgramScreen extends StatelessWidget {
  const NutritionProgramScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Widget space = SizedBox(
      height: AppSizer.height * 0.002,
    );
    return ReusableScreenStructure(

      title: AppStrings.nutritionProgramTitle,
      backgroundImage: AppSvg.leftRightGreenBackGround,
      bodyContent: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIntroductionSection(context),
            space,
            _buildApprovedFoodsSection(context),
            space,
            _buildNonApprovedFoodsSection(context),
            space,
            _buildDietMealPlanSection(context),
          ],
        ),

      ),
    );
  }
  Widget _buildIntroductionSection(BuildContext context) {
    return ImageTitleSubtitleCard(
      svg: AppSvg.introductionIcon,
      heading: AppStrings.introductionHeading,
      subHeading: AppStrings.introductionSubheading,
      onTap: () => context.push(AppRoutes.fitnessIntroScreen),
    );
  }
  Widget _buildApprovedFoodsSection(BuildContext context) {
    return ImageTitleSubtitleCard(
      svg: AppSvg.approvedFoodIcon,
      heading: AppStrings.approvedFoodsHeading,
      subHeading: AppStrings.approvedFoodsSubheading,
      onTap: () => context.push(AppRoutes.APPROVE_FOOD_SCREEN),
    );
  }
  Widget _buildNonApprovedFoodsSection(BuildContext context) {
    return ImageTitleSubtitleCard(
      svg: AppSvg.nonApprovedFoodIcon,
      heading: AppStrings.nonApprovedFoodsHeading,
      subHeading: AppStrings.nonApprovedFoodsSubheading,
      onTap: () => context.push(AppRoutes.NON_APPROVE_FOOD_SCREEN),
    );
  }
  Widget _buildDietMealPlanSection(BuildContext context) {
    return ImageTitleSubtitleCard(
      svg: AppSvg.dietMealPlanIcon,
      heading: AppStrings.dietMealPlanHeading,
      subHeading: AppStrings.dietMealPlanSubheading,
      onTap: () => context.push(AppRoutes.DIET_MEAL_PLAN_RECIPES_SCREEN),
    );
  }
}

// class NutritionProgramScreen extends StatelessWidget {
//   const NutritionProgramScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return ReusableScreenStructure(
//       title: '8-week weight loss program',
//       backgroundImage: 'assets/backGroundImages/8-week weight loss program.png',
//       bodyContent: Padding(
//         padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           // mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             ImageTitleSubtitleCard(
//                 svg: 'assets/nutritionIcons/introductionIcon.svg',
//                 heading: "Introduction",
//                 subHeading:
//                 "Increase your energy, and become a healthier version of yourself.",
//                 onTap: () {
//                   context.push(AppRoutes.fitnessIntroScreen);
//                 }),
//             ImageTitleSubtitleCard(
//                 svg: 'assets/nutritionIcons/aproveFoodIconP.svg',
//                 heading: "Approved Foods",
//                 subHeading:
//                 "Discover nutrient-dense foods that power your weight loss.",
//                 onTap: () {
//                   context.push(AppRoutes.APPROVE_FOOD_SCREEN);
//                 }),
//             ImageTitleSubtitleCard(
//                 svg: 'assets/nutritionIcons/nonAproveFoodP.svg',
//                 heading: "Non-Approved Foods",
//                 subHeading:
//                 "Cut out the factors that are blocking your nutrition progress.",
//                 onTap: () {
//                   context.push(AppRoutes.NON_APPROVE_FOOD_SCREEN);
//                 }),
//             ImageTitleSubtitleCard(
//                 svg: 'assets/nutritionIcons/dietMealPlanReacipyP.svg',
//                 heading: "Diet Meal Plan / Recipes",
//                 subHeading:
//                 "Balanced meals and easy-to-follow recipes for lasting results.",
//                 onTap: () {
//                   context.push(AppRoutes.DIET_MEAL_PLAN_RECIPES_SCREEN);
//                 }),
//           ],
//         ),
//       ),
//     );
//   }
//
// }
// @override
// Widget build(BuildContext context) {
//   final height = MediaQuery.sizeOf(context).height;
//   final width = MediaQuery.sizeOf(context).width;
//   return SafeArea(
//     child: Stack(
//       children: [
//         Image.asset(
//           'assets/backGroundImages/nutritionProgram.png',
//           width: width,
//           height: height,
//           fit: BoxFit.fill,
//         ),
//         Scaffold(
//           backgroundColor: Colors.transparent,
//           appBar: AppBar(
//             backgroundColor: Colors.transparent,
//             surfaceTintColor: Colors.transparent,
//             leading: IconButton(
//               icon: Icon(
//                 Icons.arrow_back_ios_new,
//                 size: width * 0.04,
//               ),
//               onPressed: () {
//                 context.pop();
//               },
//             ),
//           ),
//           body: Padding(
//             padding: EdgeInsets.symmetric(
//                 vertical: height * 0.015, horizontal: AppSizer.horizontal20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 MyManropeText(
//                   text: '8-week weight loss program',
//                   fontSize: AppSizer.fontSize20,
//                   fontWeight: FontWeight.w800,
//                 ),
//                 SizedBox(
//                   height: height * 0.025,
//                 ),
//                 SizedBox(
//                   height: AppSizer.height * 0.475,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       ImageTitleSubtitleCard(
//                           svg: 'assets/nutritionIcons/introductionIcon.svg',
//                           heading: "Introduction",
//                           subHeading:
//                               "Increase your energy, and become a healthier version of yourself.",
//                           onTap: () {
//
//                           }),
//                       ImageTitleSubtitleCard(
//                           svg: 'assets/nutritionIcons/aproveFoodIconP.svg',
//                           heading: "Approved Foods",
//                           subHeading:
//                               "Discover nutrient-dense foods that power your weight loss.",
//                           onTap: () {
//                             context.push(AppRoutes.APPROVE_FOOD_SCREEN);
//
//                           }),
//                       ImageTitleSubtitleCard(
//                           svg: 'assets/nutritionIcons/nonAproveFoodP.svg',
//                           heading: "Non-Approved Foods",
//                           subHeading:
//                               "Cut out the factors that are blocking your nutrition progress.",
//                           onTap: () {
//                             context.push(AppRoutes.NON_APPROVE_FOOD_SCREEN);
//
//                           }),
//                       ImageTitleSubtitleCard(
//                           svg: 'assets/nutritionIcons/dietMealPlanReacipyP.svg',
//                           heading: "Diet Meal Plan / Recipes",
//                           subHeading:
//                               "Balanced meals and easy-to-follow recipes for lasting results.",
//                           onTap: () {
//
//                             context.push(AppRoutes.DIET_MEAL_PLAN_RECIPES_SCREEN);
//
//                           }),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }
