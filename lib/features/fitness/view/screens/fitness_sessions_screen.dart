import 'package:desa/features/fitness/controllers/fitness_controller.dart';
import 'package:desa/features/fitness/controllers/fitness_session_controller.dart';
import 'package:desa/utils/components/background/custom_background_widget.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class FitnessSessionsScreen extends StatefulWidget {
  final String id;
  const FitnessSessionsScreen({super.key, required this.id});

  @override
  State<FitnessSessionsScreen> createState() => _FitnessSessionsScreenState();
}

class _FitnessSessionsScreenState extends State<FitnessSessionsScreen> {
  late FitnessController controller;

  @override
  void initState() {
    controller = FitnessController.instance;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchSessions(context, widget.id);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return CustomWidgetFromBackGround(
        backgroundImage: AppSvg.workoutSessionsBg,
        child: Obx(() {
          // If loading
          if (controller.isSessionsLoading) {
            return const FitnessSessionsShimmer();
          }
          // If error
          else if (controller.sessionsErrorMesssage != "") {
            return Center(
                child: MyManropeText(
              text: controller.sessionsErrorMesssage,
              fontSize: AppSizer.fontSize16,
              color: Colors.red,
            ));
          }
          // If No Data
          else if (controller.sessions.sessions == null ||
              controller.sessions.sessions!.isEmpty) {
            return Center(
                child: MyManropeText(
              text: "No data found",
              fontSize: AppSizer.fontSize16,
              color: Colors.red,
            ));
          }
          // If Data
          else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.02),
                MySofiaSansText(
                  text: controller.sessions.heading ?? "",
                  fontSize: AppSizer.fontSize30,
                  height: width * 0.0027,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(height: height * 0.04),
                Expanded(
                  child: ListView.builder(
                    itemCount: controller.sessions.sessions?.length ?? 0,
                    itemBuilder: (context, index) {
                      final session = controller.sessions.sessions?[index];
                      return buildSections(
                        context: context,
                        svg: AppSvg.book,
                        heading: session?.title ?? "",
                        subHeading: session?.description ?? "",
                        onTap: () => context.push(
                          AppRoutes.fitnessSessionScreen,
                          extra: session!.id.toString(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
        }));
  }

  Widget buildSections({
    required BuildContext context,
    required String svg,
    required String heading,
    required String subHeading,
    required VoidCallback onTap,
  }) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.horizontal15,
          vertical: height * 0.02,
        ),
        margin: EdgeInsets.only(bottom: AppSizer.vertical10),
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
                  width: width * 0.7,
                  child: MyManropeText(
                    text: subHeading,
                    color: AppColor.bodyTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: AppSizer.fontSize10,
                  ),
                ),
              ],
            ),
            const Spacer(),
            SvgPicture.asset(AppSvg.arrow),
          ],
        ),
      ),
    );
  }
}

class FitnessSessionsShimmer extends StatelessWidget {
  const FitnessSessionsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.02),
        Shimmer.fromColors(
          baseColor: Colors.grey.shade200,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: width * 0.8, // Placeholder for the title
            height: height * 0.05,
            color: Colors.white.withOpacity(0.5),
          ),
        ),
        SizedBox(height: height * 0.04),
        Expanded(
          child: ListView.builder(
            itemCount: 7,
            itemBuilder: (context, index) {
              return _buildSectionShimmer(height, width);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSectionShimmer(double height, double width) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade200,
      highlightColor: Colors.grey.shade100,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 15.0,
          vertical: height * 0.045,
        ),
        margin: EdgeInsets.only(bottom: 10.0),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.5),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: Offset.zero,
              blurRadius: 3.0,
            ),
          ],
        ),
      ),
    );
  }
}
