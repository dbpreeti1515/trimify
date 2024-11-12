import 'dart:math';

import 'package:desa/features/home/views/widgets/dietSummeryList.dart';
import 'package:desa/features/home/views/widgets/diet_summery_container.dart';
import 'package:desa/utils/components/container/customeContiner.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import 'widgets/circuler_progress_indicator_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final height = size.height;
    final width = size.width;
    return Scaffold(
        backgroundColor: AppColor.appBackgroundColor,
        appBar: AppBar(
          elevation: 5,
          backgroundColor: Colors.white,
          surfaceTintColor: AppColor.appBackgroundColor,
          shadowColor: Colors.grey.withOpacity(0.5),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MySofiaSansText(
                text: 'Hello Omaid'.toUpperCase(),
                fontSize: width * 0.05,
                height: height * 0.001,
              ),
              MyManropeText(
                text: 'Have a good day!',
                color: AppColor.greyTextColor,
                fontSize: width * 0.038,
              )
            ],
          ),
          // centerTitle: true,
          automaticallyImplyLeading: false,
          leadingWidth: width * 0.172,

          toolbarHeight: height * 0.09,

          leading: Padding(
            padding: EdgeInsets.only(left: width * 0.035),
            child: SvgPicture.asset(
              'assets/homePageIcons/profileicon.svg',
              fit: BoxFit.contain,
            ),
          ),
          actions: [
            IconButton(
                onPressed: () {},
                icon:
                    SvgPicture.asset('assets/homePageIcons/notification.svg')),
            SizedBox(
              width: width * 0.015,
            )
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: height * 0.02,
            ),
            Center(
              child: CustomContainer(
                color: AppColor.cardBackGroundBlueColor,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: width * 0.6,
                      child: Stack(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                                top: height * 0.04, left: width * 0.06),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Today's Motivation",
                                  style: GoogleFonts.damion(
                                    fontSize: width * 0.055,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FontStyle.normal,
                                    color: AppColor.primaryColor1,
                                  ),
                                  textAlign: TextAlign.start,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                  height: height * 0.01,
                                ),
                                MyManropeText(
                                  text:
                                      'Stay strong, because you are stronger than you think.',
                                  color: AppColor.darkGreyColor,
                                  fontSize: width * 0.04,
                                  fontWeight: FontWeight.w600,
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: height * 0.03,
                                horizontal: width * 0.02),
                            child: SvgPicture.asset(
                                'assets/homePageIcons/tuneicon.svg'),
                          ),
                        ],
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/homePageIcons/banner1.svg',
                      height: height * 0.21,
                      fit: BoxFit.fill,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),
            CustomContainer(
                height: height * 0.3,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03, vertical: height * 0.01),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyManropeText(
                            text: "Today's Diet Summary",
                            fontWeight: FontWeight.w800,
                            fontSize: AppSizer.fontSize18,
                          ),
                          MyManropeText(
                            text: "View Report",
                            fontWeight: FontWeight.w800,
                            fontSize: AppSizer.fontSize11,
                            color: AppColor.primaryColor2,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: height * 0.01,
                      ),
                      MyManropeText(
                        text: 'Overview of Your Meals and Nutrients Today',
                        color: AppColor.greyTextColor,
                        fontSize: AppSizer.fontSize13,
                      ),
                      SizedBox(
                        height: height * 0.035,
                      ),
                      // Container(
                      //   width: width * 0.72,
                      //   height: height * 0.13,
                      //   decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(width * 0.025),
                      //     border: Border(
                      //       left: BorderSide(
                      //         color: AppColor.cardGreen,
                      //         width: width * 0.01, // Thicker left border
                      //       ),
                      //       top: BorderSide(
                      //         color: AppColor.cardGreen,
                      //         // Color for the top border
                      //         width: width * 0.002, // Thinner top border
                      //       ),
                      //       right: BorderSide(
                      //         color: AppColor.cardGreen,
                      //         // Color for the right border
                      //         width: width * 0.002, // Thinner top border
                      //       ),
                      //       bottom: BorderSide(
                      //         color: AppColor.cardGreen,
                      //         // Color for the bottom border
                      //         width: width * 0.002, // Thinner top border
                      //       ),
                      //     ),
                      //   ),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                      //     // crossAxisAlignment: CrossAxisAlignment.center,
                      //     children: [
                      //       Padding(
                      //         padding: EdgeInsets.symmetric(
                      //             vertical: AppSizer.vertical5,
                      //             horizontal: AppSizer.horizontal1),
                      //         child: Column(
                      //           crossAxisAlignment: CrossAxisAlignment.start,
                      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //           children: [
                      //             MyManropeText(
                      //               text: "Calories:",
                      //               color: AppColor.greyTextColor,
                      //               fontSize: AppSizer.fontSize14,
                      //             ),
                      //             MySofiaSansText(
                      //               text: "250 kcal",
                      //               color: AppColor.primaryColor1,
                      //               fontWeight: FontWeight.w800,
                      //               fontSize: AppSizer.fontSize28,
                      //             ),
                      //             MyManropeText(
                      //               text: "Goals: 2000 kcal",
                      //               color: AppColor.primaryColor2,
                      //               fontWeight: FontWeight.w600,
                      //               fontSize: AppSizer.fontSize11,
                      //
                      //             )
                      //           ],
                      //         ),
                      //       ),
                      //
                      //       Container(
                      //         width: width * 0.26,
                      //         margin: EdgeInsets.only(top: height*0.027),
                      //         child: CircularProgressGauge(
                      //           progress: 0.50, // 86% progress
                      //           backgroundColor: AppColor.greyTextColor,
                      //           progressColor: AppColor.cardGreen,
                      //           shadowColor: AppColor.cardGreen,
                      //         ),
                      //       ),
                      //
                      //
                      //
                      //       // SemiCircleProgressIndicator(
                      //       //   progress: 0.86, // 86% progress
                      //       //   width: 100,
                      //       //   height: 100,
                      //       //   backgroundColor:AppColor.greyTextColor,
                      //       //   progressColor: AppColor.cardGreen,
                      //       // ),
                      //
                      //       // SemiCircleProgressIndicator(progress: 0.05,height: height,width: width,backgroundColor: Colors.green,progressColor: Colors.red,)
                      //       // Container(
                      //       //   color: Colors.red,
                      //       //   width: width * 0.25,
                      //       //   height: width * 0.2,
                      //       //   child: Stack(
                      //       //     alignment: Alignment.center,
                      //       //     children: [
                      //       //       SizedBox(
                      //       //         width: width * 0.18,
                      //       //         height: width * 0.18,
                      //       //         child: CircularProgressIndicator(
                      //       //           value: 0.08,
                      //       //           strokeWidth: 2,
                      //       //           color: AppColor.cardGreen,
                      //       //
                      //       //           backgroundColor: AppColor.greyTextColor.withOpacity(0.2),
                      //       //           valueColor:
                      //       //               AlwaysStoppedAnimation<Color>(Colors.green),
                      //       //         ),
                      //       //       ),
                      //       //       // Column(
                      //       //       //   mainAxisAlignment: MainAxisAlignment.center,
                      //       //       //   children: [
                      //       //       //     MySofiaSansText(
                      //       //       //       text: "250 kcal",
                      //       //       //       color: AppColor.primaryColor1,
                      //       //       //       fontWeight: FontWeight.w800,
                      //       //       //       fontSize: AppSizer.fontSize24,
                      //       //       //       height: width * 0.0025,
                      //       //       //     ),
                      //       //       //     MyManropeText(
                      //       //       //       text: "Consumed",
                      //       //       //       color: AppColor.greyTextColor,
                      //       //       //       fontWeight: FontWeight.w600,
                      //       //       //       fontSize: AppSizer.fontSize8,
                      //       //       //     ),
                      //       //       //   ],
                      //       //       // ),
                      //       //     ],
                      //       //   ),
                      //       // ),
                      //     ],
                      //   ),
                      // ),
DietSummaryList()
                      // SizedBox(
                      //   height: height * 0.13,
                      //   child: ListView(
                      //     scrollDirection: Axis.horizontal,
                      //     children: [
                      //       DietSummaryContainer(
                      //         title: "Calories:",
                      //         mainContent: "250 kcal",
                      //         subtitle: "2000 kcal",
                      //         progress: 0.86,
                      //         // 86% progress
                      //         borderColor: AppColor.cardGreen,
                      //         progressColor: AppColor.cardGreen,
                      //         shadowColor: Colors.greenAccent,
                      //       ),
                      //       DietSummaryContainer(
                      //         title: "Protein:",
                      //         mainContent: "50 g",
                      //         subtitle: "100 g",
                      //         progress: 0.5,
                      //         // 50% progress
                      //         borderColor: AppColor.cardOrange,
                      //         progressColor: AppColor.cardOrange,
                      //         shadowColor: AppColor.cardOrange,
                      //       ),
                      //     ],
                      //   ),
                      // )
                    ],
                  ),
                ))
          ],
        ));
  }
}

// class CustomCircularProgressIndicator extends StatelessWidget {
//   final double progress;
//   final double width;
//   final double height;
//   final Color backgroundColor;
//   final Color progressColor;
//   final Color shadowColor;
//
//   const CustomCircularProgressIndicator({
//     Key? key,
//     required this.progress,
//     required this.width,
//     required this.height,
//     this.backgroundColor = Colors.grey,
//     this.progressColor = Colors.green,
//     this.shadowColor = Colors.greenAccent,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: width,
//       height: height,
//       child: CustomPaint(
//         painter: _ArcProgressPainter(
//           progress: progress,
//           backgroundColor: backgroundColor,
//           progressColor: progressColor,
//           shadowColor: shadowColor,
//         ),
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "${(progress * 100).toInt()}%",
//                 style: TextStyle(
//                   fontSize: width * 0.15,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//               Text(
//                 "Consumed",
//                 style: TextStyle(
//                   fontSize: width * 0.07,
//                   color: Colors.grey,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _ArcProgressPainter extends CustomPainter {
//   final double progress;
//   final Color backgroundColor;
//   final Color progressColor;
//   final Color shadowColor;
//
//   _ArcProgressPainter({
//     required this.progress,
//     required this.backgroundColor,
//     required this.progressColor,
//     required this.shadowColor,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final double strokeWidth = 8.0;
//
//     final Paint backgroundPaint = Paint()
//       ..color = backgroundColor
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWidth
//       ..strokeCap = StrokeCap.round;
//
//     final Paint shadowPaint = Paint()
//       ..color = shadowColor.withOpacity(0.3)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWidth + 6.0
//       ..strokeCap = StrokeCap.round
//       ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10);
//
//     final Paint progressPaint = Paint()
//       ..color = progressColor
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWidth
//       ..strokeCap = StrokeCap.round;
//
//     final Rect rect = Rect.fromCircle(
//       center: Offset(size.width / 2, size.height / 2),
//       radius: size.width / 2 - strokeWidth,
//     );
//
//     final double startAngle = 5 * pi / 4; // 225 degrees
//     final double sweepAngle = 3 * pi / 2 * progress; // 75% of the circle
//
//     // Draw the background arc (full 75% arc)
//     canvas.drawArc(rect, startAngle, 3 * pi / 2, false, backgroundPaint);
//
//     // Draw the shadow arc behind the progress arc for a glowing effect
//     canvas.drawArc(rect, startAngle, sweepAngle, false, shadowPaint);
//
//     // Draw the actual progress arc
//     canvas.drawArc(rect, startAngle, sweepAngle, false, progressPaint);
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return true;
//   }
// }
//
// class CalorieProgressCard extends StatelessWidget {
//   final double width;
//   final double height;
//   final int currentCalories;
//   final int goalCalories;
//   final double progress; // percentage as a decimal (e.g., 0.86 for 86%)
//
//   const CalorieProgressCard({
//     Key? key,
//     required this.width,
//     required this.height,
//     required this.currentCalories,
//     required this.goalCalories,
//     required this.progress,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: width * 0.65,
//       height: height * 0.15,
//       padding: EdgeInsets.all(width * 0.03),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(width * 0.025),
//         border: Border(
//           left: BorderSide(
//             color: Colors.green,
//             width: width * 0.015,
//           ),
//           top: BorderSide(
//             color: Colors.green,
//             width: width * 0.002,
//           ),
//           right: BorderSide(
//             color: Colors.green,
//             width: width * 0.002,
//           ),
//           bottom: BorderSide(
//             color: Colors.green,
//             width: width * 0.002,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           // Left side: Calorie information
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "Calories:",
//                   style: TextStyle(
//                     color: Colors.grey,
//                     fontSize: width * 0.04,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 Text(
//                   "$currentCalories kcal",
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontSize: width * 0.06,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   "Goals: $goalCalories kcal",
//                   style: TextStyle(
//                     color: Colors.blueAccent,
//                     fontSize: width * 0.035,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Right side: Circular progress indicator
//           SizedBox(
//             width: width * 0.25,
//             height: width * 0.25,
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 CircularProgressIndicator(
//                   value: progress,
//                   strokeWidth: 6,
//                   backgroundColor: Colors.grey.withOpacity(0.2),
//                   valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
//                 ),
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "${(progress * 100).toInt()}%",
//                       style: TextStyle(
//                         fontSize: width * 0.05,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black,
//                       ),
//                     ),
//                     Text(
//                       "Consumed",
//                       style: TextStyle(
//                         fontSize: width * 0.03,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// child: Container(
//   width: width * 0.95,
//   height: height * 0.2,
//   decoration: BoxDecoration(
//       color: AppColor.cardBackGroundBlueColor,
//       borderRadius: BorderRadius.circular(width * 0.02),
//       boxShadow: [
//         BoxShadow(
//             color: Colors.grey.withOpacity(0.4),
//             spreadRadius: 0,
//             blurRadius: 5,
//             offset: Offset(0, 0)),
//       ]),
//   child: Row(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//     children: [
//       SizedBox(
//         width: width * 0.6,
//         child: Stack(
//           children: [
//             Padding(
//               padding: EdgeInsets.only(
//                   top: height * 0.04, left: width * 0.06),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Today's Motivation",
//                     style: GoogleFonts.damion(
//                       fontSize: width * 0.055,
//                       fontWeight: FontWeight.w500,
//                       fontStyle: FontStyle.normal,
//                       color: AppColor.primaryColor1,
//                     ),
//                     textAlign: TextAlign.start,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   SizedBox(
//                     height: height * 0.01,
//                   ),
//                   MyManropeText(
//                     text:
//                         'Stay strong, because you are stronger than you think.',
//                     color: AppColor.darkGreyColor,
//                     fontSize: width * 0.04,
//                     fontWeight: FontWeight.w600,
//                   )
//                 ],
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.symmetric(
//                   vertical: height * 0.03,
//                   horizontal: width * 0.02),
//               child: SvgPicture.asset(
//                   'assets/homePageIcons/tuneicon.svg'),
//             ),
//           ],
//         ),
//       ),
//       SvgPicture.asset('assets/homePageIcons/banner1.svg'),
//     ],
//   ),
// ),
