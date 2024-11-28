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
        // home: AnimateDualImageSection(),
        routeInformationProvider: AppGoRouter.router.routeInformationProvider,
        routeInformationParser: AppGoRouter.router.routeInformationParser,
        routerDelegate: AppGoRouter.router.routerDelegate,
      ),
    );
  }
}

class AnimateDualImageSection extends StatefulWidget {
  const AnimateDualImageSection({super.key});
  @override
  _AnimateDualImageSectionState createState() =>
      _AnimateDualImageSectionState();
}

class _AnimateDualImageSectionState extends State<AnimateDualImageSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Colors.blueGrey), // Background for contrast
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  final offset1 = _animationController.value * width;
                  return ClipRect(
                    child: Transform(
                      transform: Matrix4.identity()
                        ..translate(-offset1, 0) // Move right to left
                        ..scale(1.6), // Keep zoom level constant
                      child: Image.asset(
                        AppImages.wave1, // Replace with your first image asset
                        fit: BoxFit.cover,
                        width: width,
                        height: height * 0.3,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // Second wave moving from left to right
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  final offset2 = (1 - _animationController.value) * width;
                  return ClipRect(
                    child: Transform(
                      transform: Matrix4.identity()
                        ..translate(-offset2, 0) // Move left to right
                        ..scale(2.0), // Keep zoom level constant
                      child: Image.asset(
                        AppImages.wave2, // Replace with your second image asset
                        fit: BoxFit.cover,
                        width: width,
                        height: height * 0.3,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
