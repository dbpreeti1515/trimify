
import 'dart:async';

import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/helper/flutter_ruler_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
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
//         required this.currentValue,
//         required this.ranges,
//         required this.onValueChanged,
//         required this.unit,
//         required this.minValue,
//         required this.maxValue,
//         this.backgroundColor = AppColor.cardBackGroundBlueColor,
//         this.backgroundColor2 = AppColor.cardBackGroundBlueColor});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Center(
//       child: Obx(
//             () => Column(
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
// class RulerPickerWidget extends Sta tefulWidget {
//   final String label;
//   final RxDouble currentValue;
//   final RxList<RulerRange> ranges; // kept for compatibility
//   final Function(double) onValueChanged;
//   final String unit;
//   final double minValue;
//   final double maxValue;
//   final Color backgroundColor;
//   final Color backgroundColor2;
//   final double pixelsPerUnit;
//
//   const RulerPickerWidget({
//     Key? key,
//     required this.label,
//     required this.currentValue,
//     required this.ranges,
//     required this.onValueChanged,
//     required this.unit,
//     required this.minValue,
//     required this.maxValue,
//     this.backgroundColor = Colors.white,
//     this.backgroundColor2 = Colors.grey,
//     this.pixelsPerUnit = 10.0,
//   }) : super(key: key);
//
//   @override
//   State<RulerPickerWidget> createState() => _RulerPickerWidgetState();
// }
//
// class _RulerPickerWidgetState extends State<RulerPickerWidget> {
//   late ScrollController _scrollController;
//   late RxDouble currentValueSub;
//   bool _isUserInteracting = false;
//   Timer? _interactionResetTimer;
//
//   double get rulerWidth =>
//       (widget.maxValue - widget.minValue) * widget.pixelsPerUnit + MediaQuery.of(context).size.width;
//
//   @override
//   void initState() {
//     super.initState();
//
//     currentValueSub = widget.currentValue;
//
//     final initialOffset =
//         (currentValueSub.value - widget.minValue) * widget.pixelsPerUnit;
//     _scrollController = ScrollController(initialScrollOffset: initialOffset.clamp(0, double.infinity));
//
//     _scrollController.addListener(_onScroll);
//
//     ever(currentValueSub, (val) {
//       if (!_isUserInteracting) {
//         print('[DEBUG] External value change detected: ${val.toDouble()}');
//         _animateToValue(val);
//       }
//     });
//   }
//
//   bool _isAnimatingProgrammatically = false;
//
//   void _onUserInteractionStart() {
//     print("[DEBUG] User interaction started");
//     _isUserInteracting = true;
//
//     if (_isAnimatingProgrammatically && _scrollController.hasClients) {
//       print("[DEBUG] User interrupted programmatic animation");
//       _scrollController.position.hold(() {}); // cancels current animation
//       _isAnimatingProgrammatically = false;
//     }
//
//     _interactionResetTimer?.cancel();
//   }
//
//
//   void _onScroll() {
//     if (!_scrollController.hasClients || _isAnimatingProgrammatically) {
//       print("[DEBUG] Scroll ignored: hasClients=${_scrollController.hasClients} isAnimating=$_isAnimatingProgrammatically");
//       return;
//     }
//
//     double scrollPos = _scrollController.offset;
//     final maxExtent = _scrollController.position.maxScrollExtent;
//
//     if (scrollPos < 0) scrollPos = 0;
//     if (scrollPos > maxExtent) scrollPos = maxExtent;
//
//     double val = (scrollPos / widget.pixelsPerUnit) + widget.minValue;
//     val = val.clamp(widget.minValue, widget.maxValue);
//
//     if ((val - currentValueSub.value).abs() > 0.005) {
//       print("[DEBUG] ScrollPos: ${scrollPos.toDouble()} -> val: ${val.toDouble()}");
//       currentValueSub.value = val;
//       widget.onValueChanged(val);
//     } else {
//       print("[DEBUG] ScrollPos: ${scrollPos.toDouble()} -> val: ${val.toDouble()} (no update, diff too small)");
//     }
//   }
//
//   void _animateToValue(double val) {
//     final pos = (val - widget.minValue) * widget.pixelsPerUnit;
//     if (_scrollController.hasClients) {
//       final maxScroll = _scrollController.position.maxScrollExtent;
//       final targetPos = pos.clamp(0.0, maxScroll);
//       print('[DEBUG] Animating to scroll position: ${targetPos.toDouble()} for value: ${val.toDouble()}');
//
//       _isAnimatingProgrammatically = true;
//       _scrollController
//           .animateTo(
//         targetPos,
//         duration: const Duration(milliseconds: 250),
//         curve: Curves.easeOut,
//       )
//           .then((_) {
//         print("[DEBUG] Programmatic animation ended");
//         _isAnimatingProgrammatically = false;
//       });
//     }
//   }
//
//
//   void _onUserInteractionEnd() {
//     print("[DEBUG] User interaction ended");
//     _interactionResetTimer = Timer(const Duration(milliseconds: 300), () {
//       print("[DEBUG] User interaction flag reset");
//       _isUserInteracting = false;
//     });
//   }
//
//   @override
//   void dispose() {
//     _interactionResetTimer?.cancel();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Center(
//       child: Obx(() => Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           SizedBox(
//             height: height * 0.034,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 MyManropeText(
//                   text: currentValueSub.value.toStringAsFixed(2),
//                   fontSize: width * 0.06,
//                   color: AppColor.primaryColor2,
//                 ),
//                 SizedBox(width: width * 0.02),
//                 MyManropeText(
//                   text: widget.unit,
//                   fontSize: width * 0.035,
//                   color: AppColor.black,
//                 ),
//               ],
//             ),
//           ),
//           GestureDetector(
//             behavior: HitTestBehavior.opaque,
//             onPanDown: (_) => _onUserInteractionStart(),
//             onPanCancel: _onUserInteractionEnd,
//             onPanEnd: (_) => _onUserInteractionEnd(),
//             child: Stack(
//               children: [
//                 SingleChildScrollView(
//                   controller: _scrollController,
//                   scrollDirection: Axis.horizontal,
//                   physics: const ClampingScrollPhysics(),
//                   child: CustomPaint(
//                     size: Size(rulerWidth, height * 0.1),
//                     painter: _RulerPainter(
//                       minValue: widget.minValue,
//                       maxValue: widget.maxValue,
//                       pixelsPerUnit: widget.pixelsPerUnit,
//                       height: height * 0.1,
//                     ),
//                   ),
//                 ),
//
//                 // Fixed center marker that does NOT block touches
//                 Positioned.fill(
//                   child: IgnorePointer(
//                     child: Align(
//                       alignment: Alignment.center,
//                       child: Container(
//                         width: 2,
//                         height: height * 0.1,
//                         color: AppColor.primaryColor2,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             color: widget.backgroundColor2,
//             height: height * 0.025,
//             width: width,
//           ),
//         ],
//       )),
//     );
//   }
// }
//
// class _RulerPainter extends CustomPainter {
//   final double minValue;
//   final double maxValue;
//   final double pixelsPerUnit;
//   final double height;
//
//   _RulerPainter({
//     required this.minValue,
//     required this.maxValue,
//     required this.pixelsPerUnit,
//     required this.height,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.black
//       ..strokeWidth = 1;
//
//     final textPainter = TextPainter(
//       textAlign: TextAlign.center,
//       textDirection: TextDirection.ltr,
//     );
//
//     for (double val = minValue; val <= maxValue; val++) {
//       final x = (val - minValue) * pixelsPerUnit;
//
//       double tickHeight;
//       if (val % 10 == 0) {
//         tickHeight = height * 0.5;
//       } else if (val % 5 == 0) {
//         tickHeight = height * 0.3;
//       } else {
//         tickHeight = height * 0.15;
//       }
//
//       canvas.drawLine(Offset(x, size.height), Offset(x, size.height - tickHeight), paint);
//
//       if (val % 10 == 0) {
//         final span = TextSpan(
//           text: val.toInt().toString(),
//           style: TextStyle(color: Colors.black, fontSize: 12),
//         );
//         textPainter.text = span;
//         textPainter.layout();
//         textPainter.paint(canvas, Offset(x - textPainter.width / 2, size.height - tickHeight - 18));
//       }
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant _RulerPainter oldDelegate) => false;
// }
//




// second one
// class RulerPickerWidget extends StatefulWidget {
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
//   const RulerPickerWidget({
//     Key? key,
//     required this.label,
//     required this.currentValue,
//     required this.ranges,
//     required this.onValueChanged,
//     required this.unit,
//     required this.minValue,
//     required this.maxValue,
//     this.backgroundColor = AppColor.cardBackGroundBlueColor,
//     this.backgroundColor2 = AppColor.cardBackGroundBlueColor,
//   }) : super(key: key);
//
//   @override
//   _RulerPickerWidgetState createState() => _RulerPickerWidgetState();
// }
//
// class _RulerPickerWidgetState extends State<RulerPickerWidget> {
//   late RulerPickerController _controller;
//   late RxDouble currentValueSub;
//   bool _isUserInteracting = false;
//   Timer? _interactionResetTimer;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = RulerPickerController(value: 0);
//
//     currentValueSub = widget.currentValue;
//
//     // Listen to external changes and update internal controller safely
//     ever(currentValueSub, (val) {
//       if (!_isUserInteracting && _controller.value != val) {
//         _setControllerValueSafely(val);
//       }
//     });
//
//     // Initialize controller value after first frame
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _setControllerValueSafely(currentValueSub.value);
//     });
//   }
//
//   Future<void> _setControllerValueSafely(double val, {int retries = 5}) async {
//     for (int i = 0; i < retries; i++) {
//       try {
//         _controller.value = val;
//         return; // success
//       } catch (e) {
//         await Future.delayed(const Duration(milliseconds: 50));
//       }
//     }
//     // Final attempt, may throw
//     _controller.value = val;
//   }
//
//   // Accept dynamic value from RulerPicker, convert to double
//   void _onValueChanged(dynamic val) {
//     final doubleValue = double.tryParse(val.toString()) ?? 0.0;
//     _isUserInteracting = true;
//
//     _interactionResetTimer?.cancel();
//     _interactionResetTimer = Timer(const Duration(milliseconds: 300), () {
//       _isUserInteracting = false;
//     });
//
//     if (doubleValue != currentValueSub.value) {
//       currentValueSub.value = doubleValue;
//       widget.onValueChanged(doubleValue);
//     }
//   }
//
//   @override
//   void didUpdateWidget(covariant RulerPickerWidget oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.currentValue != widget.currentValue) {
//       currentValueSub.value = widget.currentValue.value;
//     }
//   }
//
//   @override
//   void dispose() {
//     _interactionResetTimer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Center(
//       child: Obx(() => Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           SizedBox(
//             height: height * 0.034,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 MyManropeText(
//                   text: currentValueSub.value.toStringAsFixed(2),
//                   fontSize: width * 0.06,
//                   color: AppColor.primaryColor2,
//                 ),
//                 SizedBox(width: width * 0.02),
//                 MyManropeText(
//                   text: widget.unit,
//                   fontSize: width * 0.035,
//                   color: AppColor.black,
//                 ),
//               ],
//             ),
//           ),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: RulerPicker(
//               width: width,
//               height: height * 0.1,
//               rulerBackgroundColor: widget.backgroundColor,
//               controller: _controller,
//               ranges: widget.ranges,
//               onBuildRulerScaleText: (index, value) {
//                 return value.toInt().toString();
//               },
//               onValueChanged: _onValueChanged,
//               rulerMarginTop: height * 0.029,
//               rulerScaleTextStyle: GoogleFonts.montserrat(
//                 color: Colors.grey,
//                 fontWeight: FontWeight.w700,
//                 fontSize: width * 0.03,
//               ),
//               scaleLineStyleList: [
//                 ScaleLineStyle(
//                   color: Colors.black,
//                   width: 1.5,
//                   height: height * 0.042,
//                   scale: 0,
//                 ),
//                 ScaleLineStyle(
//                   color: Colors.black.withOpacity(0.75),
//                   width: 1,
//                   height: height * 0.026,
//                   scale: 5,
//                 ),
//                 ScaleLineStyle(
//                   color: Colors.grey,
//                   width: 1,
//                   height: height * 0.016,
//                   scale: -1,
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             color: widget.backgroundColor2,
//             height: height * 0.025,
//             width: width,
//           ),
//         ],
//       )),
//     );
//   }
// }



