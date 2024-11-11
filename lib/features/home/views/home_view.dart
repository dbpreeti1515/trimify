
import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
          children: [
            SizedBox(
              height: height * 0.02,
            ),
            Center(
              child: Container(
                width: width * 0.95,
                height: height * 0.2,
                decoration: BoxDecoration(
                    color: AppColor.cardBackGroundBlueColor,
                    borderRadius: BorderRadius.circular(width*0.02),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withOpacity(0.4),
                          spreadRadius: 0,
                          blurRadius: 5,
                          offset: Offset(0, 0))
                    ]),
              ),
            ),
          ],
        ));
  }
}
