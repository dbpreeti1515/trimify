// import 'package:desa/utils/components/text/app_text.dart';
// import 'package:desa/utils/constants/app_colors.dart';
// import 'package:desa/utils/constants/app_sizer.dart';
// import 'package:desa/utils/constants/app_svg.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';

// class ReusableScreenStructure extends StatelessWidget {
//   final String title;
//   final String? description;
//   final Widget bodyContent;
//   final Widget? appBar;
//   final String? backgroundImage;
//   final VoidCallback? onBack;

//   const ReusableScreenStructure({
//     super.key,
//     required this.title,
//     this.description,
//     required this.bodyContent,
//     this.appBar,
//     this.backgroundImage = 'assets/backGroundImages/forgotPassword.png',
//     this.onBack,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         systemOverlayStyle: SystemUiOverlayStyle.dark,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_sharp,
//             size: AppSizer.width * 0.05,
//           ),
//           onPressed: onBack ?? () => context.pop(),
//         ),
//         elevation: 0,
//       ),
//       body: Stack(
//         children: [
//           // Background Image
//           Image.asset(
//             backgroundImage!,
//             fit: BoxFit.cover,
//             width: AppSizer.width,
//             height: AppSizer.height,
//           ),

//           // Content
//           Column(
//             children: [
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding:
//                       EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(height: AppSizer.height * 0.12),
//                       // Space for AppBar
//                       MyManropeText(
//                         text: title,
//                         fontSize: AppSizer.fontSize22,
//                         fontWeight: FontWeight.w900,
//                         maxLines: 2,
//                       ),
//                       SizedBox(height: AppSizer.height * 0.01),
//                       if (description != null)
//                         MyManropeText(
//                           text: description!,
//                           color: AppColor.greyTextColor,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       if (description != null)
//                         SizedBox(height: AppSizer.height * 0.025),
//                       bodyContent,
//                       // Your scrollable content
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// ----------------------------------------------------------------------------------

import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_images.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:desa/utils/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ReusableScreenStructure extends StatelessWidget {
  final String title;
  final String? description;
  final Widget bodyContent;
  final Widget? appBar;
  final String? bgSvg;
  final VoidCallback? onBack;
  final bool? isHeadingVisible;
  final bool isBackButton;
  final double? horizontalPadding;

  const ReusableScreenStructure({
    super.key,
    required this.title,
    this.description,
    required this.bodyContent,
    this.appBar,
    this.onBack,
    this.isHeadingVisible,
    this.isBackButton = true,
    this.bgSvg,
    this.horizontalPadding,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Stack(
      children: [
        if (bgSvg != null)
          SvgPicture.asset(
            bgSvg ?? "",
            fit: BoxFit.cover,
            width: AppSizer.width,
            height: AppSizer.height,
          )
        else
          // Background SVG
          Image.asset(
            "assets/backGroundImages/forgotPassword.png",
            fit: BoxFit.cover,
            width: AppSizer.width,
            height: AppSizer.height,
          ),
        Scaffold(
          backgroundColor: AppColor.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            leading: isBackButton
                ? IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new_sharp,
                size: AppSizer.width * 0.05,
              ),
              onPressed: onBack ?? () => context.pop(),
            )
            : null,
            elevation: 0,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizer.horizontal20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: AppSizer.height * 0.02),
                    // Space for AppBar
                    Visibility(
                      visible: isHeadingVisible ?? true,
                      child: MyManropeText(
                        text: title.appCapitalize,
                        fontSize: AppSizer.fontSize22,
                        fontWeight: FontWeight.w900,
                        maxLines: 2,
                      ),
                    ),
                    SizedBox(height: AppSizer.height * 0.01),
                    if (description != null)
                      MyManropeText(
                        text: description!,
                        color: AppColor.greyTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    if (description != null)
                      SizedBox(height: AppSizer.height * 0.025),

                    // Your scrollable content
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding ?? AppSizer.horizontal20,
                  ),
                  child: SingleChildScrollView(child: bodyContent),
                ),
              ),
              SizedBox(height: AppSizer.height * 0.025),
            ],
          ),
        ),
        // Content
        // Padding(
        //   padding: EdgeInsets.symmetric(
        //     horizontal: AppSizer.horizontal20,
        //   ),
        //   child: Column(
        //     crossAxisAlignment: CrossAxisAlignment.start,
        //     children: [
        //       SizedBox(height: AppSizer.height * 0.02),
        //       // Space for AppBar
        //       MyManropeText(
        //         text: title,
        //         fontSize: AppSizer.fontSize22,
        //         fontWeight: FontWeight.w900,
        //         maxLines: 2,
        //       ),
        //       SizedBox(height: AppSizer.height * 0.01),
        //       if (description != null)
        //         MyManropeText(
        //           text: description!,
        //           color: AppColor.greyTextColor,
        //           fontWeight: FontWeight.w600,
        //         ),
        //       if (description != null)
        //         SizedBox(height: AppSizer.height * 0.025),
        //       Expanded(
        //         child: SingleChildScrollView(child: bodyContent),
        //       ),
        //       SizedBox(height: AppSizer.height * 0.025),
        //       // Your scrollable content
        //     ],
        //   ),
        // ),

        // Align(
        //   alignment: Alignment.topLeft,
        //   child: InkWell(
        //     onTap: onBack ?? () => context.pop(),
        //     child: Padding(
        //       padding: EdgeInsets.only(
        //         top: height * .09,
        //         left: AppSizer.horizontal20,
        //       ),
        //       child: Icon(
        //         Icons.arrow_back_ios_new_sharp,
        //         size: AppSizer.width * 0.05,
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );

//     return Scaffold(
//       //extendBodyBehindAppBar: true,
//       // backgroundColor: Colors.white,
//       // appBar: AppBar(
//       //   backgroundColor: Colors.transparent,
//       //   systemOverlayStyle: SystemUiOverlayStyle.dark,
//       //   leading: IconButton(
//       //     icon: Icon(
//       //       Icons.arrow_back_ios_new_sharp,
//       //       size: AppSizer.width * 0.05,
//       //     ),
//       //     onPressed: onBack ?? () => context.pop(),
//       //   ),
//       //   elevation: 0,
//       // ),
//       body: Stack(
//         children: [
//           // Background Image
//           Image.asset(
//             backgroundImage!,
//             fit: BoxFit.cover,
//             width: AppSizer.width,
//             height: AppSizer.height,
//           ),
// Scaffold(
//    appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         systemOverlayStyle: SystemUiOverlayStyle.dark,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_sharp,
//             size: AppSizer.width * 0.05,
//           ),
//           onPressed: onBack ?? () => context.pop(),
//         ),
//         elevation: 0,
//       ),
//   body:    Padding(
//             padding: EdgeInsets.symmetric(
//               horizontal: AppSizer.horizontal20,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: AppSizer.height * 0.02),
//                 // Space for AppBar
//                 MyManropeText(
//                   text: title,
//                   fontSize: AppSizer.fontSize22,
//                   fontWeight: FontWeight.w900,
//                   maxLines: 2,
//                 ),
//                 SizedBox(height: AppSizer.height * 0.01),
//                 if (description != null)
//                   MyManropeText(
//                     text: description!,
//                     color: AppColor.greyTextColor,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 if (description != null)
//                   SizedBox(height: AppSizer.height * 0.025),
//                 Expanded(
//                   child: SingleChildScrollView(child: bodyContent),
//                 ),
//                 SizedBox(height: AppSizer.height * 0.025),
//                 // Your scrollable content
//               ],
//             ),
//           ) ,),
//           // Content
//           // Padding(
//           //   padding: EdgeInsets.symmetric(
//           //     horizontal: AppSizer.horizontal20,
//           //   ),
//           //   child: Column(
//           //     crossAxisAlignment: CrossAxisAlignment.start,
//           //     children: [
//           //       SizedBox(height: AppSizer.height * 0.02),
//           //       // Space for AppBar
//           //       MyManropeText(
//           //         text: title,
//           //         fontSize: AppSizer.fontSize22,
//           //         fontWeight: FontWeight.w900,
//           //         maxLines: 2,
//           //       ),
//           //       SizedBox(height: AppSizer.height * 0.01),
//           //       if (description != null)
//           //         MyManropeText(
//           //           text: description!,
//           //           color: AppColor.greyTextColor,
//           //           fontWeight: FontWeight.w600,
//           //         ),
//           //       if (description != null)
//           //         SizedBox(height: AppSizer.height * 0.025),
//           //       Expanded(
//           //         child: SingleChildScrollView(child: bodyContent),
//           //       ),
//           //       SizedBox(height: AppSizer.height * 0.025),
//           //       // Your scrollable content
//           //     ],
//           //   ),
//           // ),

//           // Align(
//           //   alignment: Alignment.topLeft,
//           //   child: InkWell(
//           //     onTap: onBack ?? () => context.pop(),
//           //     child: Padding(
//           //       padding: EdgeInsets.only(
//           //         top: height * .09,
//           //         left: AppSizer.horizontal20,
//           //       ),
//           //       child: Icon(
//           //         Icons.arrow_back_ios_new_sharp,
//           //         size: AppSizer.width * 0.05,
//           //       ),
//           //     ),
//           //   ),
//           // ),
//         ],
//       ),
//     );
  }
}

// ----------------------------------------------------------------------------------

// class ReusableScreenStructure extends StatelessWidget {
//   final String title;
//   final String? description;
//   final Widget bodyContent;
//   final Widget? appBar;
//   final String? backgroundImage;
//   final VoidCallback? onBack;
//
//   const ReusableScreenStructure({
//     super.key,
//     required this.title,
//     this.description,
//     required this.bodyContent,
//     this.appBar,
//     this.backgroundImage = 'assets/backGroundImages/forgotPassword.png',
//     this.onBack,
//   });
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//
//         Positioned.fill(
//           child: Image.asset(
//             backgroundImage!,
//             fit: BoxFit.cover,
//             width: AppSizer.width,
//             height: AppSizer.height,
//           ),
//         ),
//         Scaffold(
//           backgroundColor: Colors.transparent,
//           appBar: AppBar(
//             backgroundColor: Colors.transparent,
//             systemOverlayStyle: SystemUiOverlayStyle.dark,
//             leading: IconButton(
//               icon: Icon(
//                 Icons.arrow_back_ios_new_sharp,
//                 size: AppSizer.width * 0.05,
//               ),
//               onPressed: onBack ?? () => context.pop(),
//             ),
//           ),
//           body: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: AppSizer.height * 0.015),
//                 MyManropeText(
//                   text: title,
//                   fontSize: AppSizer.fontSize22,
//                   fontWeight: FontWeight.w900,
//                   maxLines: 2,
//                 ),
//                 SizedBox(height: AppSizer.height * 0.01),
//                 if (description != null)
//                   MyManropeText(
//                     text: description!,
//                     color: AppColor.greyTextColor,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 if (description != null)
//                   SizedBox(height: AppSizer.height * 0.025),
//                 bodyContent, // Your scrollable content
//               ],
//             ),
//           ),
//         ),
//
//         // Content
//         // Column(
//         //   crossAxisAlignment: CrossAxisAlignment.start,
//         //   children: [
//         //     Padding(
//         //       padding: EdgeInsets.only(
//         //         top: AppSizer.height * 0.03,
//         //         left: AppSizer.width * 0.020,
//         //       ),
//         //       child: IconButton(
//         //         onPressed: () {
//         //           context.pop();
//         //         },
//         //         icon: Icon(
//         //           Icons.arrow_back_ios_new_sharp,
//         //           size: AppSizer.width * 0.05,
//         //         ),
//         //       ),
//         //     ),
//         //     Expanded(
//         //       child: SingleChildScrollView(
//         //         padding: EdgeInsets.symmetric(
//         //           horizontal: AppSizer.horizontal20,
//         //         ),
//         //         child: Column(
//         //           crossAxisAlignment: CrossAxisAlignment.start,
//         //           children: [
//         //             SizedBox(height: AppSizer.height * 0.015),
//         //             MyManropeText(
//         //               text: title,
//         //               fontSize: AppSizer.fontSize22,
//         //               fontWeight: FontWeight.w900,
//         //             ),
//         //             SizedBox(height: AppSizer.height * 0.01),
//         //             if (description != null)
//         //               MyManropeText(
//         //                 text: description!,
//         //                 color: AppColor.greyTextColor,
//         //                 fontWeight: FontWeight.w600,
//         //               ),
//         //             if (description != null)
//         //               SizedBox(height: AppSizer.height * 0.025),
//         //             bodyContent, // Your scrollable content
//         //           ],
//         //         ),
//         //       ),
//         //     ),
//         //   ],
//         // ),
//       ],
//     );
//   }
// }

// class ReusableScreenStructure extends StatelessWidget {
//   final String title;
//   final String? description;
//   final Widget bodyContent;
//   final Widget? appBar;
//   final String? backgroundImage;
//   final VoidCallback? onBack;
//
//   const ReusableScreenStructure({
//     super.key,
//     required this.title,
//     this.description,
//     required this.bodyContent,
//     this.appBar,
//     this.backgroundImage = 'assets/backGroundImages/forgotPassword.png',
//     this.onBack,
//   });
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//
//         Positioned.fill(
//           child: Image.asset(
//             backgroundImage!,
//             fit: BoxFit.cover,
//             width: AppSizer.width,
//             height: AppSizer.height,
//           ),
//         ),
//         Scaffold(
//           backgroundColor: Colors.transparent,
//           appBar: AppBar(
//             backgroundColor: Colors.transparent,
//             systemOverlayStyle: SystemUiOverlayStyle.dark,
//             leading: IconButton(
//               icon: Icon(
//                 Icons.arrow_back_ios_new_sharp,
//                 size: AppSizer.width * 0.05,
//               ),
//               onPressed: onBack ?? () => context.pop(),
//             ),
//           ),
//           body: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: AppSizer.height * 0.015),
//                 MyManropeText(
//                   text: title,
//                   fontSize: AppSizer.fontSize22,
//                   fontWeight: FontWeight.w900,
//                   maxLines: 2,
//                 ),
//                 SizedBox(height: AppSizer.height * 0.01),
//                 if (description != null)
//                   MyManropeText(
//                     text: description!,
//                     color: AppColor.greyTextColor,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 if (description != null)
//                   SizedBox(height: AppSizer.height * 0.025),
//                 bodyContent, // Your scrollable content
//               ],
//             ),
//           ),
//         ),
//
//         // Content
//         // Column(
//         //   crossAxisAlignment: CrossAxisAlignment.start,
//         //   children: [
//         //     Padding(
//         //       padding: EdgeInsets.only(
//         //         top: AppSizer.height * 0.03,
//         //         left: AppSizer.width * 0.020,
//         //       ),
//         //       child: IconButton(
//         //         onPressed: () {
//         //           context.pop();
//         //         },
//         //         icon: Icon(
//         //           Icons.arrow_back_ios_new_sharp,
//         //           size: AppSizer.width * 0.05,
//         //         ),
//         //       ),
//         //     ),
//         //     Expanded(
//         //       child: SingleChildScrollView(
//         //         padding: EdgeInsets.symmetric(
//         //           horizontal: AppSizer.horizontal20,
//         //         ),
//         //         child: Column(
//         //           crossAxisAlignment: CrossAxisAlignment.start,
//         //           children: [
//         //             SizedBox(height: AppSizer.height * 0.015),
//         //             MyManropeText(
//         //               text: title,
//         //               fontSize: AppSizer.fontSize22,
//         //               fontWeight: FontWeight.w900,
//         //             ),
//         //             SizedBox(height: AppSizer.height * 0.01),
//         //             if (description != null)
//         //               MyManropeText(
//         //                 text: description!,
//         //                 color: AppColor.greyTextColor,
//         //                 fontWeight: FontWeight.w600,
//         //               ),
//         //             if (description != null)
//         //               SizedBox(height: AppSizer.height * 0.025),
//         //             bodyContent, // Your scrollable content
//         //           ],
//         //         ),
//         //       ),
//         //     ),
//         //   ],
//         // ),
//       ],
//     );
//   }
// }
