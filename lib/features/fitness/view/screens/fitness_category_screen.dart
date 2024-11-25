import 'package:desa/features/fitness/controllers/fitness_controller.dart';
import 'package:desa/utils/components/background/custom_background_widget.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_strings.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class FitnessCategoryScreen extends StatefulWidget {
  final String id;
  const FitnessCategoryScreen({
    super.key,
    required this.id,
  });

  @override
  State<FitnessCategoryScreen> createState() => _FitnessCategoryScreenState();
}

class _FitnessCategoryScreenState extends State<FitnessCategoryScreen> {
  late FitnessController controller;
  @override
  void initState() {
    controller = FitnessController.instance;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchCategory(context, widget.id);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return CustomWidgetFromBackGround(
      backgroundImage: "assets/fitness/Exerise.svg",
      child: Obx(
        () {
          // If loading
          if (controller.isCategoryLoading) {
            return const CategoryShimmer();
          }
          // If error
          else if (controller.categoryErrorMesssage != "") {
            return Center(
                child: MyManropeText(
              text: controller.categoryErrorMesssage,
              fontSize: AppSizer.fontSize16,
              color: Colors.red,
            ));
          }
          // If No Data
          // if (!controller.isCategoriesLoading &&
          //     controller.categories.isEmpty) {}
          else {
            // If Data
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.18),
                MySofiaSansText(
                  text: controller.category.categoryHeading ?? "",
                  // text: AppStrings.fitzone,
                  fontSize: AppSizer.fontSize30,
                  height: width * 0.0027,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(height: height * 0.01),
                MyManropeText(
                  text: controller.category.categorySubHeading ?? "",
                  //    text: AppStrings.fitzoneTitle,
                  color: AppColor.bodyTextColor,
                  height: width * 0.004,
                  fontWeight: FontWeight.w700,
                  fontSize: AppSizer.fontSize12,
                ),
                SizedBox(height: height * 0.05),
                buildSections(
                  context: context,
                  svg: AppSvg.book,
                  heading: controller.category.introduction?.heading ?? "Null",
                  subHeading:
                      controller.category.introduction?.subHeading ?? "Null",
                  // heading: "Introduction",
                  // subHeading:
                  //     "Ignite your fitness journey with dynamic workouts and training tips.",
                  onTap: () => context.push(
                    AppRoutes.fitnessIntroScreen,
                    extra: widget.id,
                  ),
                  isDataNull: controller.category.introduction != null,
                ),
                SizedBox(height: height * 0.022),
                buildSections(
                  context: context,
                  svg: AppSvg.play,
                  heading: controller.category.session?.heading ?? "Null",
                  subHeading: controller.category.session?.subHeading ?? "Null",
                  onTap: () => context.push(
                    AppRoutes.fitnessSessionsScreen,
                    extra: widget.id,
                  ),
                  isDataNull: controller.category.session != null,
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget buildSections({
    required BuildContext context,
    required String svg,
    required String heading,
    required String subHeading,
    required VoidCallback onTap,
    required bool isDataNull,
  }) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: !isDataNull
          ? () {
              AppSnackBar.showWarning(
                context: context,
                title: "OnSnap!",
                message: "Data is Null",
              );
            }
          : onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.horizontal15,
          vertical: AppSizer.vertical8,
        ),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.1),
              offset: Offset.zero,
              blurRadius: 3.0,
              spreadRadius: 0.0,
            ),
          ],
        ),
        child: Row(
          children: [
            SvgPicture.asset(svg),
            SizedBox(width: width * 0.04),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MySofiaSansText(
                  text: heading,
                  fontSize: AppSizer.fontSize15,
                  fontWeight: FontWeight.w900,
                ),
                SizedBox(height: height * 0.004),
                SizedBox(
                  width: width * 0.6,
                  child: MyManropeText(
                    text: subHeading,
                    color: AppColor.bodyTextColor,
                    height: width * 0.004,
                    fontWeight: FontWeight.w700,
                    fontSize: AppSizer.fontSize10,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Visibility(
              visible: isDataNull,
              child: SvgPicture.asset(AppSvg.arrow),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryShimmer extends StatelessWidget {
  const CategoryShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.18),
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: width * 0.6, // Adjust width for heading shimmer
            height: height * 0.05, // Adjust height for heading shimmer
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        SizedBox(height: height * 0.01),
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: width * 0.8, // Adjust width for sub-heading shimmer
            height: height * 0.03, // Adjust height for sub-heading shimmer
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        SizedBox(height: height * 0.05),
        _buildSectionShimmer(width, height),
        SizedBox(height: height * 0.022),
        _buildSectionShimmer(width, height),
      ],
    );
  }

  Widget _buildSectionShimmer(double width, double height) {
    return Row(
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: width * 0.1, // Adjust width for icon shimmer
            height: width * 0.1, // Use square for the icon
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        SizedBox(width: width * 0.04),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  width:
                      width * 0.5, // Adjust width for section heading shimmer
                  height: height * 0.02, // Adjust height for section heading
                  color: Colors.grey.withOpacity(0.5),
                ),
              ),
              SizedBox(height: height * 0.008),
              Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  width: width * 0.7, // Adjust width for section sub-heading
                  height: height * 0.015, // Adjust height for sub-heading
                  color: Colors.grey.withOpacity(0.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
