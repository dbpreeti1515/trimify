// ignore_for_file: avoid_unnecessary_containers

import 'package:desa/features/introduction/controllers/introduction_controller.dart';
import 'package:desa/utils/components/background/custom_background_widget.dart';
import 'package:desa/utils/components/error_display/erroe_dispaly.dart';
import 'package:desa/utils/components/image/app_cache_image.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

class IntroductionScreen extends StatefulWidget {
  final String id;
  final String from;

  const IntroductionScreen({super.key, required this.id, required this.from});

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
    return CustomWidgetFromBackGround(
      backgroundImage: AppSvg.introExerciseBg,
      padding: EdgeInsets.zero,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Obx(
          () {
            // ----  If Loading
            if (controller.isLoading) {
              return SizedBox(
                height: height * 0.8,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }
            // ----  If Error
// <<<<<<< feature/rajat_api_integration
//             else if (controller.errorMessage.value != "") {
//               return ErrorDisplay(
//                 onTap: () => controller.fetchIntroduction(context, widget.id),
//                 errorMessage: controller.errorMessage.value,
//                 boxHeight: height * 0.7,
//               );
// =======
            else if (controller.errorMessage.value.isNotEmpty) {
            
              return ErrorDisplay(
                  boxHeight: height * 0.8,
                  onTap: () {
                    controller.fetchIntroduction(
                        context, widget.id, widget.from);
                  },
                  errorMessage: controller.errorMessage.value);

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
                  Visibility(
                    visible: controller.introduction.html?.isNotEmpty ?? false,
                    child: AppCacheImage(
                      image: controller.introduction.illustrators!.first,
                      isNetworkImage: true,
                      width: width,
                      height: height * 0.25,
                      fit: BoxFit.contain,
                    ),
                  ),
                  // Align(
                  //   alignment: Alignment.center,
                  //   child: SvgPicture.asset(
                  //     AppSvg.exercise_01,
                  //     width: width * 0.8,
                  //   ),
                  // ),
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

                  Visibility(
                    visible: controller.introduction.html!.isNotEmpty &&
                        controller.introduction.illustrators!.length > 1,
                    child: AppCacheImage(
                      image: controller.introduction.illustrators!.last,
                      isNetworkImage: true,
                      width: width,
                      height: height * 0.25,
                      fit: BoxFit.contain,
                    ),
                  )
                  // SvgPicture.asset(
                  //   AppSvg.exercise_02,
                  //   fit: BoxFit.cover,
                  // ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
