import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/network/network_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'utils/routes/app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // -- Initialize the network manager
    AppRes.init(context);
    Get.put(NetworkManager());
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "Application",
      // initialRoute: AppPages.INITIAL,
      // getPages: AppPages.routes,
      routeInformationProvider: AppGoRouter.router.routeInformationProvider,
      routeInformationParser: AppGoRouter.router.routeInformationParser,
      routerDelegate: AppGoRouter.router.routerDelegate,
      // home: SearchedRidesScreen(),
    );
  }
}
