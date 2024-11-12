import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'utils/routes/app_pages.dart';

void main() {
  runApp(
    MaterialApp.router(
      title: "Application",
      // initialRoute: AppPages.INITIAL,
      // getPages: AppPages.routes,
      routeInformationProvider: AppGoRouter.router.routeInformationProvider,
      routeInformationParser: AppGoRouter.router.routeInformationParser,
      routerDelegate: AppGoRouter.router.routerDelegate,
      // home: SearchedRidesScreen(),
    ),
  );
}
