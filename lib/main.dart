import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/network/network_controller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'utils/routes/app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppRes.init(context);
    Get.put(NetworkManager());
    return MaterialApp.router(
      title: "Application",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFAFAFA)),
        scaffoldBackgroundColor: AppColor.white,
        useMaterial3: true,
        scrollbarTheme: ScrollbarThemeData(
          thickness: WidgetStateProperty.all(4.0),
          radius: const Radius.circular(12.0),
          minThumbLength: 30.0,
          thumbColor: WidgetStateProperty.all(AppColor.primaryColor2),
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColor.primaryColor3,
          selectionColor: AppColor.primaryColor3.withOpacity(0.2),
          selectionHandleColor: AppColor.primaryColor1,
        ),
      ),
      // home: WaterSummaryChart(),
      routeInformationProvider: AppGoRouter.router.routeInformationProvider,
      routeInformationParser: AppGoRouter.router.routeInformationParser,
      routerDelegate: AppGoRouter.router.routerDelegate,
    );
  }
}
