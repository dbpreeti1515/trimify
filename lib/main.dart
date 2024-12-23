import 'package:desa/data/datasources/local/storage_utility.dart';
import 'package:desa/data/notificationSection/NotificationService.dart';
import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'utils/routes/app_pages.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message)async {
  await Firebase.initializeApp();


  final context = navigatorKey.currentContext; // Access the context
  if (context != null) {
    print("Navigating to the notification screen");
    GoRouter.of(context).go(AppRoutes.NOTIFICATION_SCREEN);
  } else {
    print("Navigator context is null, can't navigate");
  }
  // complete the background notification handler
}
void main() async {
  //fvp.registerWith();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
// Check if the app was launched from a notification

  // final notificationService = NotificationService();
  // await notificationService.initialize();
  // notificationService.getToken();
  await AppLocalStorage.init("user_pref");
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(MyApp());
  });
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final notificationService = NotificationService();
    notificationService.initialize();
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('App launched from notification: ${message.messageId}');
      final context = navigatorKey.currentContext; // Access the context
      if (context != null) {
        print("Navigating to the notification screen");
        GoRouter.of(context).go(AppRoutes.NOTIFICATION_SCREEN);
      } else {
        print("Navigator context is null, can't navigate");
      }
      // notificationService.navigateToNotificationScreen();
    });

    // -- Initialize the network manager
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitUp,
    //   DeviceOrientation.portraitDown,
    // ]);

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
        // routeInformationProvider: AppGoRouter.router.routeInformationProvider,
        // routeInformationParser: AppGoRouter.router.routeInformationParser,
        // routerDelegate: AppGoRouter.router.routerDelegate,
        routerConfig: AppGoRouter.router, // Your GoRouter instance
      ),
    );
  }
}

// https:\/\/pragya.dbtechserver.online\/desaconsulting-admin\/public\/videos\/session\/vid_1733394047_67517e7fe7523.mp4
// https:\/\/pragya.dbtechserver.online\/desaconsulting-admin\/public\/videos\/session\/vid_1733466515_675299939aa90.mp4
// https:\/\/pragya.dbtechserver.online\/desaconsulting-admin\/public\/videos\/session\/video_1733466361_675298f9edec8.mp4

///
///
///I/flutter ( 1763): {status: success, message: Session details fetched successfully, data: {title: test123, description: testt, steps: {title: Steps to complete this session:, steps_programs: [{id: 21, heading: session 4, subHeading: 20 mi, video: https://pragya.dbtechserver.online/desaconsulting-admin/public/videos/session/vid_1733466515_675299939aa90.mp4, duration: 12}, {id: 20, heading: session3, subHeading: 20min, video: https://pragya.dbtechserver.online/desaconsulting-admin/public/videos/session/vid_1733466448_67529950b1b11.mp4, duration: 12}, {id: 19, heading: session1, subHeading: 20min, video: https://pragya.dbtechserver.online/desaconsulting-admin/public/videos/session/vid_1733466031_675297afef344.mp4, duration: 12}, {id: 15, heading: session2, subHeading: 23, video: https://pragya.dbtechserver.online/desaconsulting-admin/public/videos/session/video_1733466361_675298f9edec8.mp4, duration: 34}]}}}
///
///
///
