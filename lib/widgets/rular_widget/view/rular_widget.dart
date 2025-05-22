import 'dart:async';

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

class RulerPickerWidget extends StatefulWidget {
  final String label;
  final RxDouble currentValue;
  final RxList<RulerRange> ranges;
  final Function(double) onValueChanged;
  final String unit;
  final double minValue;
  final double maxValue;
  final Color backgroundColor;
  final Color backgroundColor2;

  const RulerPickerWidget({
    Key? key,
    required this.label,
    required this.currentValue,
    required this.ranges,
    required this.onValueChanged,
    required this.unit,
    required this.minValue,
    required this.maxValue,
    this.backgroundColor = AppColor.cardBackGroundBlueColor,
    this.backgroundColor2 = AppColor.cardBackGroundBlueColor,
  }) : super(key: key);

  @override
  _RulerPickerWidgetState createState() => _RulerPickerWidgetState();
}

class _RulerPickerWidgetState extends State<RulerPickerWidget> {
  late RulerPickerController _controller;
  late RxDouble currentValueSub;
  bool _isUserInteracting = false;
  Timer? _interactionResetTimer;

  @override
  void initState() {
    super.initState();
    _controller = RulerPickerController(value: 0.0);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.value = widget.currentValue.value;
    });

    currentValueSub = widget.currentValue;
    ever(currentValueSub, (double val) {
      if (!_isUserInteracting && _controller.value != val) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!_isUserInteracting && _controller.value != val) {
            _controller.value = val;
          }
        });
      }
    });
  }


  @override
  void didUpdateWidget(covariant RulerPickerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentValue != widget.currentValue) {
      currentValueSub = widget.currentValue;
      ever(currentValueSub, (double val) {
        if (!_isUserInteracting && _controller.value != val) {
          _controller.value = val;
        }
      });
    }
  }

  void _onValueChanged(double val) {
    // User started interacting — prevent programmatic updates for a short time
    _isUserInteracting = true;

    // Cancel previous timer if still running
    _interactionResetTimer?.cancel();

    // Reset flag after user stops interacting for 300ms
    _interactionResetTimer = Timer(const Duration(milliseconds: 300), () {
      _isUserInteracting = false;
    });

    // Notify parent of the value change
    widget.onValueChanged(val);
  }

  @override
  void dispose() {
    _interactionResetTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    print(widget.currentValue.value);
    print("++++${widget.currentValue.value}");
    return Center(
      child: Obx(
            () => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              height: height * 0.034,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  MyManropeText(
                    text: widget.currentValue.value.toString(),
                    fontSize: width * 0.06,
                    color: AppColor.primaryColor2,
                  ),
                  SizedBox(width: width * 0.02),
                  MyManropeText(
                    text: widget.unit,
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
                    rulerBackgroundColor: widget.backgroundColor,
                    controller: _controller,
                    ranges: widget.ranges,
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
                      ),
                    ],
                    onBuildRulerScaleText: (index, value) {
                      return value.toInt().toString();
                    },
                    onValueChanged: (value) {
                      _onValueChanged(double.parse(value.toString()));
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
                  color: widget.backgroundColor2,
                  height: height * 0.025,
                  width: width,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// class RulerPickerWidget extends StatelessWidget {
//   final String label;
//   final RxDouble currentValue;
//   final RxList<RulerRange> ranges;
//   final Function(double) onValueChanged;
//   final String unit;
//   final double minValue;
//   final double maxValue;
//   final Color backgroundColor;
//   final Color backgroundColor2;
//
//   RulerPickerWidget(
//       {required this.label,
//       required this.currentValue,
//       required this.ranges,
//       required this.onValueChanged,
//       required this.unit,
//       required this.minValue,
//       required this.maxValue,
//       this.backgroundColor = AppColor.cardBackGroundBlueColor,
//       this.backgroundColor2 = AppColor.cardBackGroundBlueColor});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Center(
//       child: Obx(
//         () => Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             SizedBox(
//               height: height * 0.034,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   MyManropeText(
//                     text: currentValue.value.toStringAsFixed(1),
//                     fontSize: width * 0.06,
//                     color: AppColor.primaryColor2,
//                   ),
//                   SizedBox(width: width * 0.02),
//                   MyManropeText(
//                     text: unit,
//                     fontSize: width * 0.035,
//                     color: AppColor.black,
//                   ),
//                 ],
//               ),
//             ),
//             Stack(
//               children: [
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: RulerPicker(
//                     rulerBackgroundColor: backgroundColor,
//                     controller: RulerPickerController(value: currentValue.value),
//                     ranges: ranges,
//                     scaleLineStyleList: [
//                       ScaleLineStyle(
//                         color: Colors.black,
//                         width: 1.5,
//                         height: height * 0.042,
//                         scale: 0,
//                       ),
//                       ScaleLineStyle(
//                         color: Colors.black.withOpacity(0.75),
//                         width: 1,
//                         height: height * 0.026,
//                         scale: 5,
//                       ),
//                       ScaleLineStyle(
//                         color: Colors.grey,
//                         width: 1,
//                         height: height * 0.016,
//                         scale: -1,
//                       )
//                     ],
//                     onBuildRulerScaleText: (index, value) {
//                       return value.toInt().toString();
//                     },
//                     onValueChanged: (value) {
//                       onValueChanged(double.parse(
//                           value.toString())); // Ensure it's a double
//                     },
//                     rulerMarginTop: height * 0.029,
//                     height: height * 0.125,
//                     width: MediaQuery.of(context).size.width,
//                     rulerScaleTextStyle: GoogleFonts.montserrat(
//                       color: Colors.grey,
//                       fontWeight: FontWeight.w700,
//                       fontSize: width * 0.03,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   color: backgroundColor2,
//                   height: height * 0.025,
//                   width: width,
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
