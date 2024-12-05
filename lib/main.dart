import 'package:desa/data/datasources/local/storage_utility.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_images.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/network/network_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'utils/routes/app_pages.dart';

void main() async {
  await AppLocalStorage.init("user_pref");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // -- Initialize the network manager
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    //   statusBarColor: AppColor.black,
    //   statusBarIconBrightness: Brightness.light,
    // ));
    AppRes.init(context);
    // Get.put(NetworkManager(context));
    return GlobalLoaderOverlay(
      duration: Durations.medium4,
      reverseDuration: Durations.medium4,
      overlayColor: Colors.grey.withOpacity(0.6),
      overlayWidgetBuilder: (_) {
        //ignored progress for the moment
        return const Center(
          child: CircularProgressIndicator(color: AppColor.primaryColor1),
        );
      },
      child: MaterialApp.router(
        title: "Desa",
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFAFAFA)),
          scaffoldBackgroundColor: AppColor.appBackgroundColor,
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColor.appBackgroundColor,
            surfaceTintColor: Colors.transparent,
          ),
          scrollbarTheme: ScrollbarThemeData(
            thickness: WidgetStateProperty.all(4.0),
            radius: const Radius.circular(100.0),
            minThumbLength: 30.0,
            thumbColor: WidgetStateProperty.all(AppColor.primaryColor1),
          ),
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: AppColor.primaryColor3,
            selectionColor: AppColor.primaryColor3.withOpacity(0.2),
            selectionHandleColor: AppColor.primaryColor1,
          ),
        ),
        // home: AnimateDualImageSection(),
        routeInformationProvider: AppGoRouter.router.routeInformationProvider,
        routeInformationParser: AppGoRouter.router.routeInformationParser,
        routerDelegate: AppGoRouter.router.routerDelegate,
      ),
    );
  }
}
