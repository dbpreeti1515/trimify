import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/components/text/app_text.dart';
import 'package:flutter/material.dart';

class CustomeButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double horizontalPadding;
  final double verticalPadding;
  final Color colour;
  final Color textColour;
  final bool transparent;

  const CustomeButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.horizontalPadding = 70.0,
    this.verticalPadding = 12.0,
    Color? colour,
    Color? textColour,
    this.transparent = false,
  })  : colour = colour ?? AppColor.primaryColor1,
        textColour = textColour ?? Colors.white;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final borderRadius = size.width * 0.027;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: transparent ? Colors.transparent : colour,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: colour, width: 2.0),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
      ),
      child: MyManropeText(
        text: text,
        fontSize: size.width * 0.035,
        color: transparent ? colour : textColour,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

// import 'package:desa/utils/constants/colors.dart';
// import 'package:desa/utils/customeText/myText.dart';
// import 'package:flutter/material.dart';
// class CustomeButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onPressed;
//   double? horizontalPadding;
//   double? verticalPadding;
//   Color? colour;
//   Color? textColour;
//   bool transparent;
//   CustomeButton({super.key, required this.text, required this.onPressed, this.horizontalPadding,   this.verticalPadding,
//         this.colour,
//         this.textColour,
//       this.transparent = false});
//   @override
//   Widget build(BuildContext context) {
//     final heights = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: transparent?Colors.transparent:colour ??  AppColor.primaryColor1,
//           elevation: 0, // Remove elevation to avoid shadow
//           shadowColor: Colors.transparent, // Remove shadow color// Background color
//           // foregroundColor: Colors.white, // Text color
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(width * 0.1),
//             side: BorderSide(color: colour??AppColor.primaryColor1, width: 2.0),
//           ),
//           padding: EdgeInsets.symmetric(
//               horizontal: horizontalPadding ?? width * 0.1,
//               vertical:verticalPadding?? heights * 0.036), // Padding inside the button
//         ),
//
//      child:    MyManropeText(
//           text: text,
//           fontSize: width * 0.035,
//           color: transparent?AppColor.primaryColor1:textColour??Colors.white,
//           fontWeight: FontWeight.w600,
//         )
//     );
//   }
// }
