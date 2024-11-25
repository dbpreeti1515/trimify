import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CustomWidgetFromBackGround extends StatelessWidget {
  final String backgroundImage;
  final VoidCallback? onBack;
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const CustomWidgetFromBackGround({
    super.key,
    required this.backgroundImage,
    this.onBack,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Stack(
      children: [
        SvgPicture.asset(
          backgroundImage,
          fit: BoxFit.cover,
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: width * 0.045,
              ),
              onPressed: () => onBack ?? context.pop(),
            ),
          ),
          body: Padding(
            padding: padding ??
                EdgeInsets.symmetric(
                  horizontal: AppSizer.horizontal20,
                  vertical: AppSizer.vertical8,
                ),
            child: child,
          ),
        ),
      ],
    );
  }
}

class Test extends StatelessWidget {
  final String backgroundImage;
  final VoidCallback? onBack;
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const Test({
    super.key,
    required this.backgroundImage,
    this.onBack,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Stack(
      children: [
        // Image.network(
        //   "https://images.rawpixel.com/image_800/cHJpdmF0ZS9sci9pbWFnZXMvd2Vic2l0ZS8yMDIzLTA3L2pvYjE0NDgtYmFja2dyb3VuZC0wNGEteF8xLmpwZw.jpg",
        //   fit: BoxFit.cover,

        // ),
        // SvgPicture.asset(
        //   backgroundImage,
        //   fit: BoxFit.cover,
        // ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: width * 0.045,
              ),
              onPressed: () => onBack ?? context.pop(),
            ),
          ),
          body: Padding(
            padding: padding ??
                EdgeInsets.symmetric(
                  horizontal: AppSizer.horizontal20,
                  vertical: AppSizer.vertical8,
                ),
            child: child,
          ),
        ),
      ],
    );
  }
}
