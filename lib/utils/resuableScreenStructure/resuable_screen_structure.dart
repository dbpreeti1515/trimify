import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/constants/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ReusableScreenStructure extends StatelessWidget {
  final String title;
  final String? description;
  final Widget bodyContent;
  final Widget? appBar;
  final String? backgroundImage;

  const ReusableScreenStructure({
    super.key,
    required this.title,
    this.description,
    required this.bodyContent,
    this.appBar,
    this.backgroundImage = 'assets/backGroundImages/forgotPassword.png',
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(backgroundImage!),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SvgPicture.asset(
              //   AppSvg.workoutSessionsBg,
              //   fit: BoxFit.cover,
              // ),
              Padding(
                padding: EdgeInsets.only(
                  top: AppSizer.height * 0.03,
                  left: AppSizer.width * 0.020,
                ),
                child: IconButton(
                    onPressed: () {
                      context.pop();
                    },
                    icon: Icon(
                      Icons.arrow_back_ios_new_sharp,
                      size: AppSizer.width * 0.05,
                    )),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: AppSizer.vertical6,
                  horizontal: AppSizer.horizontal20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: AppSizer.height * 0.015),
                    MyManropeText(
                      text: title,
                      fontSize: AppSizer.fontSize22,
                      fontWeight: FontWeight.w900,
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
        
                    // Custom Content
                  ],
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: bodyContent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
