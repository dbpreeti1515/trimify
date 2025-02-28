import 'package:desa/features/weight/controllers/weight_controller.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:google_fonts/google_fonts.dart';

class RecordWeightSection extends StatelessWidget {
  const RecordWeightSection({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = WeightController.intance;
    return Column(
      children: [
        Container(
          width: width,
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.01,
          ),
          margin: EdgeInsets.symmetric(
            horizontal: AppSizer.horizontal15,
            vertical: AppSizer.vertical10,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withOpacity(0.08),
                blurRadius: 6,
              )
            ],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              WeightRulerPicker(),
              SizedBox(height: height * 0.02),
              Align(
                alignment: Alignment.center,
                child: InkWell(
                  onTap: () => controller.recordWeight(context),
                  child: controller.isRecordingWeight
                      ? SizedBox(
                          height: height * 0.054,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: width * 0.05,
                                height: width * 0.05,
                                child: const CircularProgressIndicator(
                                  color: AppColor.primaryColor1,
                                  strokeWidth: 3,
                                ),
                              ),
                              SizedBox(width: width * 0.04),
                              MyManropeText(
                                text: "Recording Weight...",
                                fontSize: AppSizer.fontSize10,
                                color: AppColor.primaryColor1,
                              )
                            ],
                          ),
                        )
                      : Container(
                          width: width * 0.4,
                          height: height * 0.054,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizer.horizontal20,
                            vertical: AppSizer.vertical5,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1.5,
                              color: AppColor.primaryColor1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: AppColor.cardBackGroundBlueColor,
                          ),
                          child: Center(
                            child: MyManropeText(
                              text: "Record Weight",
                              color: AppColor.primaryColor1,
                              fontWeight: FontWeight.w800,
                              fontSize: AppSizer.fontSize14,
                            ),
                          ),
                        ),
                ),
              ),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ],
    );
  }
}

class WeightRulerPickerController extends GetxController {
  RxDouble currentValue = 40.0.obs;
  RxList<RulerRange> ranges =
      const [RulerRange(begin: 0, end: 300, scale: 0.1)].obs;

  final _rulerPickerController = RulerPickerController();

  @override
  void onInit() {
    _rulerPickerController.value = currentValue.value;
    super.onInit();
  }

  void onValueChanged(double value) {
    currentValue.value = value;
  }
}

class WeightRulerPicker extends StatelessWidget {
  const WeightRulerPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = WeightController.intance;
    // final controller = Get.put(WeightRulerPickerController());
    return Center(
        child: Obx(
      () => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          SizedBox(height: height * 0.03),
          Text(
            "${controller.currentValue.value.toStringAsFixed(1)} kg",
            style: GoogleFonts.sofiaSans(
              color: const Color(0xFF009DEE),
              fontWeight: FontWeight.w800,
              fontSize: width * 0.09,
            ),
          ),
          SizedBox(height: height * 0.02),
          RulerPicker(
            controller: controller.rulerPickerController,
            ranges: controller.ranges,
            scaleLineStyleList: [
              ScaleLineStyle(
                color: Colors.black,
                width: 1.5,
                height: height * 0.042,
                scale: 0,
              ),
              ScaleLineStyle(
                color: Colors.black.withOpacity(0.75),
                width: 1,
                height: height * 0.026,
                scale: 5,
              ),
              ScaleLineStyle(
                color: Colors.grey,
                width: 1,
                height: height * 0.016,
                scale: -1,
              )
            ],
            onBuildRulerScaleText: (index, value) {
              return value.toInt().toString();
            },
            onValueChanged: (value) {
              controller.onValueChanged(double.parse(value.toString()));
            },
            rulerMarginTop: height * 0.038,
            height: height * 0.1,
            width: MediaQuery.of(context).size.width,
            rulerScaleTextStyle: GoogleFonts.montserrat(
              color: Colors.grey.shade400,
              fontWeight: FontWeight.w700,
              fontSize: width * 0.035,
            ),
          ),
        ],
      ),
    ));
  }
}
