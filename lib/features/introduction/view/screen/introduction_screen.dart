// ignore_for_file: avoid_unnecessary_containers

import 'package:desa/features/introduction/controllers/introduction_controller.dart';
import 'package:desa/utils/components/background/custom_background_widget.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/image/app_cache_image.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/loaders/loader/animated_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

class IntroductionScreen extends StatefulWidget {
  final String id;
  final String from;

  const IntroductionScreen({
    super.key,
    required this.id,
    required this.from,
  });

  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  late IntroductionController controller;

  @override
  void initState() {
    controller = Get.put(IntroductionController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchIntroduction(context, widget.id, widget.from);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final scrollController = ScrollController();
    return CustomWidgetFromBackGround(
      backgroundImage: AppSvg.introExerciseBg,
      padding: EdgeInsets.zero,
      child: Scrollbar(
        controller: scrollController,
        thickness: 5,
        child: SingleChildScrollView(
          controller: scrollController,
          physics: const BouncingScrollPhysics(),
          child: Obx(
            () {
              // ----  If Loading
              if (controller.isLoading) {
                return SizedBox(
                  height: height * 0.8,
                  child: const Center(
                    child: AnimatedLoading(
                      text: "Loading Introduction",
                    ),
                  ),
                );
              }
              // ----  If Error
              else if (controller.errorMessage.value.isNotEmpty) {
                return ErrorDisplay(
                  boxHeight: height * 0.8,
                  errorMessage: controller.errorMessage.value,
                  onTap: () {
                    controller.fetchIntroduction(
                      context,
                      widget.id,
                      widget.from,
                    );
                  },
                );
              }
              // ----  If No Data Found
              else if (controller.introduction.html == null ||
                  controller.introduction.illustrators == null) {
                return WarningDisplay(boxHeight: height * 0.7);
              }
              // ----  If Data Found
              else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if ((controller.introduction.illustrators?.length ?? 0) > 1)
                      AppCacheImage(
                        image:
                            controller.introduction.illustrators?.first ?? "",
                        isNetworkImage: true,
                        width: width,
                        height: height * 0.25,
                        fit: BoxFit.contain,
                      )
                    else
                      Align(
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          AppSvg.exercise_01,
                          width: width * 0.8,
                        ),
                      ),
                    if (controller.introduction.html != null &&
                        controller.introduction.html!.isNotEmpty)
                      // -- HTML Data render here
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizer.horizontal15,
                          vertical: AppSizer.vertical20,
                        ),
                        child: HtmlWidget(
                          controller.introduction.html ?? "",
                          textStyle: const TextStyle(color: Colors.black),
                        ),
                      )
                    else
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizer.horizontal15,
                          vertical: AppSizer.vertical20,
                        ),
                        child: Center(
                            child: MyManropeText(
                          text: "HTML Not Found",
                          fontSize: AppSizer.fontSize16,
                          color: Colors.red,
                        )),
                      ),
                    if (controller.introduction.html!.isNotEmpty &&
                        controller.introduction.illustrators!.length > 1)
                      AppCacheImage(
                        image: controller.introduction.illustrators!.last,
                        isNetworkImage: true,
                        width: width,
                        height: height * 0.25,
                        fit: BoxFit.contain,
                      )
                    else
                      SvgPicture.asset(
                        AppSvg.exercise_02,
                        fit: BoxFit.cover,
                      ),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
