import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

// class RulerPickerWidget extends StatelessWidget {
//   final String label;
//   final RxDouble currentValue;
//   final RxList<RulerRange> ranges;
//   final Function(double) onValueChanged;
//   final String unit;
//   final double minValue;
//   final double maxValue;
//
//   RulerPickerWidget({
//     required this.label,
//     required this.currentValue,
//     required this.ranges,
//     required this.onValueChanged,
//     required this.unit,
//     required this.minValue,
//     required this.maxValue,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Center(
//       child: Obx(
//             () => Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             // Adjust the spacing here
//             SizedBox(height: height * 0.03),
//             // Display the current value with the unit
//             Text(
//               "${currentValue.value.toStringAsFixed(1)} $unit",
//               style: GoogleFonts.sofiaSans(
//                 color: const Color(0xFF009DEE),
//                 fontWeight: FontWeight.w800,
//                 fontSize: width * 0.09,
//               ),
//             ),
//             // Add some spacing between the value text and ruler
//             SizedBox(height: height * 0.05),
//             // Adjust the RulerPicker widget position here to ensure it doesn't overlap with the value text
//             RulerPicker(
//               controller: RulerPickerController(),
//               ranges: ranges,
//               // scaleLineStyleList: [
//               //   ScaleLineStyle(
//               //     color: Colors.black,
//               //     width: 1.5,
//               //     height: height * 0.02,
//               //     scale: 0,
//               //   ),
//               //   ScaleLineStyle(
//               //     color: Colors.black.withOpacity(0.75),
//               //     width: 1,
//               //     height: height * 0.02,
//               //     scale: 5,
//               //   ),
//               //   ScaleLineStyle(
//               //     color: Colors.grey,
//               //     width: 1,
//               //     height: height * 0.01,
//               //     scale: -1,
//               //   )
//               // ],
//               onBuildRulerScaleText: (index, value) {
//                 return value.toInt().toString();
//               },
//               onValueChanged: (value) {
//                 onValueChanged(double.parse(value.toString())); // Ensure it's a double
//               },
//               rulerMarginTop: height * 0.1, // Adjust ruler margin for better positioning
//               height: height * 0.1, // Set appropriate height for the ruler
//               width: MediaQuery.of(context).size.width,
//               rulerScaleTextStyle: GoogleFonts.montserrat(
//                 color: Colors.grey.shade400,
//                 fontWeight: FontWeight.w700,
//                 fontSize: width * 0.035,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//

class RulerPickerWidget extends StatelessWidget {
  final String label;
  final RxDouble currentValue;
  final RxList<RulerRange> ranges;
  final Function(double) onValueChanged;
  final String unit;
  final double minValue;
  final double maxValue;

  RulerPickerWidget({
    required this.label,
    required this.currentValue,
    required this.ranges,
    required this.onValueChanged,
    required this.unit,
    required this.minValue,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Center(
      child: Obx(
        () => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox
              (
              height: height*0.034,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center ,
                crossAxisAlignment: CrossAxisAlignment.end
                ,
                children: [
                  MyManropeText(
                    text: currentValue.value.toStringAsFixed(1),
                    fontSize: width * 0.06,
                    color: AppColor.primaryColor2,
                  ),
                  SizedBox(width: width*0.02),
                  MyManropeText(
                    text: unit,
                    fontSize: width * 0.035,
                    color: AppColor.black,
                  ),
                ],
              ),
            ),
            Stack(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: RulerPicker(
                    rulerBackgroundColor: AppColor.cardBackGroundBlueColor,
                    controller:
                        RulerPickerController(value: currentValue.value),
                    ranges: ranges,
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
                      onValueChanged(double.parse(
                          value.toString())); // Ensure it's a double
                    },
                    rulerMarginTop: height * 0.029,
                    height: height * 0.125,
                    width: MediaQuery.of(context).size.width,

                    rulerScaleTextStyle: GoogleFonts.montserrat(
                      color: Colors.grey,
                      fontWeight: FontWeight.w700,
                      fontSize: width * 0.03,
                    ),
                  ),
                ),
                Container(
                  color: AppColor.cardBackGroundBlueColor,
                  height: height * 0.025,
                  width: width,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
