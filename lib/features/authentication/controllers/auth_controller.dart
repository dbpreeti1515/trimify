import 'package:desa/data/datasources/local/user_prefrence.dart';
import 'package:desa/data/notificationSection/NotificationService.dart';
import 'package:desa/data/services/setTimeZone.dart';
import 'package:desa/features/authentication/models/user_model.dart';
import 'package:desa/features/authentication/repositories/auth_repo.dart';
import 'package:desa/features/static/bottomNavigationBar/controllers/bottom_navigation_bar_controller.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:desa/utils/extensions/extensions.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../utils/components/snackbar/app_snackbar.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find();

  BuildContext context;

  AuthController(this.context);

  @override
  void onInit() {
    Future.delayed(const Duration(seconds: 2), () {
      screenRedirect();
    });

    super.onInit();
  }

  // -- Variables
  final deviceStorage = GetStorage();
  final prefs = UserPreferences();
  final _authRepo = AuthRepo();
  final _user = User.empty().obs;

  final emailController = TextEditingController(text: "");
  final passwordController = TextEditingController(text: "");

  RxBool isSignInLoading = false.obs;
  RxBool isLogoutLoading = false.obs;

  RxBool isTNCAccepted = false.obs;

  String currentAppVersion = '';

  // -- Getters
  User get user => _user.value;

  // --------------------- Helper Functions ----------------------
  void toggleTNCAccepted() {
    isTNCAccepted.value = !isTNCAccepted.value;
  }

  void setUser(User u) {
    print(u);
    print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
    _user.value = u;
    _user.refresh();
  }

  void setSignInLoading(bool value) {
    isSignInLoading.value = value;
    isSignInLoading.refresh();
  }

  void setLogoutLoading(bool value) {
    isLogoutLoading.value = value;
    isLogoutLoading.refresh();
  }

  void toggleNotification() {
    _user.value.notificationStatus = !_user.value.notificationStatus!;
  }

  void onErrorHandler(Object? error, StackTrace stackTrace) {
    ("$error $stackTrace").log("Auth Controller");
  }

  void clearControllers() {
    emailController.clear();
    passwordController.clear();
  }

  // --------------------- Screen Redirect ------------------------------
  Future<void> screenRedirect() async {
    final isAuth = await authentication();
    final isFirstTime = await prefs.getIsFirstTime();
    final packageInfo = await PackageInfo.fromPlatform();
    currentAppVersion = packageInfo.version;
    print("CurrentAppVersion---------: $currentAppVersion");
    if (isAuth) {
      if (context.mounted) {
        // context.pushReplacement(AppRoutes.GenderScreen);
        // context.pushReplacement("/home");
        SetTimeZone().sendCurrentTimezone(context);

        print(user);
        print("((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((");
        if (user.isPlanActive == true) {
          final lastSeenVersion = await prefs.getAppVersion();
          print("LastSeenVersion------------: ${lastSeenVersion.toString()}");
          if(lastSeenVersion.isEmpty || lastSeenVersion != currentAppVersion) {
            prefs.setAppVersion(currentAppVersion);
            context.go(AppRoutes.WHATS_NEW_SCREEN);
          } else {
            context.pushReplacement(AppRoutes.HOME);
          }
        } else {
          context.go(AppRoutes.SUBSCRIPTION_BUY_SCREEN);
        }
        // context.pushReplacement(AppRoutes.LOGIN_SCREEN);
      }
    } else {
      // context.go(AppRoutes.SUBSCRIPTION_BUY_SCREEN);
      if(context.mounted) {
        context.pushReplacement(AppRoutes.NEW_ONBORDING_SCREEN);
      }
      // if (isFirstTime) {
      //   if (context.mounted) {
      //     context.pushReplacement(AppRoutes.ONBORDING_SCREEN);
      //   }
      // } else {
      //
      //   if (context.mounted) context.pushReplacement(AppRoutes.LOGIN_SCREEN);
      //   // context.pushReplacement(AppRoutes.BOTTOM_NAVIGATION_BAR);
      // }
    }
  }

  // --------------------- Authentication ------------------------------
  Future<bool> authentication() async {
    try {
      final token = await prefs.getToken();
      if (token == null || token.isEmpty) return false;
      // -- Calling API for Sign Up
      return await _authRepo.auth().then((value) {
        ("Token Verified 🔥🔥🔥🔥🔥").log("Auth-Auth_Controller");
        ("User: $value").log("User Data"); // Print User Data
        prefs.printToken();

        print(value['data']);
        setUser(User.fromJson(value['data'])); // Set User Data
        return true;
      }).onError((error, stackTrace) {
        onErrorHandler(error, stackTrace);
        return false;
      });
    } catch (e) {
      printError(info: "Catch Error: $e");
      return false;
    }
  }

  // Future<void> sendCurrentTimezone(BuildContext context) async {
  //   try {
  //     final now = DateTime.now();
  //     final timezone = now.timeZoneName;
  //
  //     print(timezone);
  //     final body = {
  //       "timezone": timezone, // e.g., Asia/Kolkata or IST
  //     };
  //
  //     // -- Call your API endpoint here
  //     final  response = await _authRepo.setTimeZone(body); // Create this method in your repo
  //
  //     print(response);
  //
  //     print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
  //     if (context.mounted) {
  //       AppSnackBar.showSnackbar(
  //         context: context,
  //         title: "Timezone Sent",
  //         message: timezone,
  //       );
  //     }
  //   } catch (error, stackTrace) {
  //     if (context.mounted) {
  //       AppSnackBar.showSnackbar(
  //         type: SnackbarType.error,
  //         context: context,
  //         title: "Timezone Error",
  //         message: error.toString(),
  //       );
  //     }
  //     onErrorHandler(error, stackTrace);
  //   } finally {}
  // }

  // --------------------- Sign In ------------------------------
  Future<void> signIn(BuildContext context) async {
    String? deviceToken = await NotificationService().getToken();

    try {
      // -- Start Overlay Loading
      context.loaderOverlay.show();

      // -- Prepare Body
      final body = {
        "email": emailController.text,
        "password": passwordController.text,
        "device_token": deviceToken ?? "",
      };

      // -- Calling API for Sign In
      await _authRepo.login(body).then((value) async {
        setUser(User.fromJson(value['data'])); // Set User Data
        await prefs.setToken(value['token']); // Save Token
        await prefs.setDeviceToken(deviceToken ?? ""); // Save Device Token
        await prefs.setUserId(value['data']['id'].toString());
        if (user.isPlanActive == true) {
          final lastSeenVersion = await prefs.getAppVersion();
          print("LastSeenVersion------------: ${lastSeenVersion.toString()}");
          if(lastSeenVersion.isEmpty || lastSeenVersion != currentAppVersion) {
            prefs.setAppVersion(currentAppVersion);
            context.go(AppRoutes.WHATS_NEW_SCREEN);
          } else {
            if (context.mounted) {
              context.pushReplacement("/home");
            }
            if (context.mounted) {
              AppSnackBar.showSnackbar(
                context: context,
                title: "Welcome Back!",
                message: user.name ?? "Guest",
              );
            }
          }
        } else {
          context.go(AppRoutes.SUBSCRIPTION_BUY_SCREEN);
        }
      });
      SetTimeZone().sendCurrentTimezone(context);
      clearControllers();
    } catch (error, stackTrace) {
      if (context.mounted) {
        AppSnackBar.showSnackbar(
          type: SnackbarType.error,
          context: context,
          title: "Oh Snap!",
          message: error.toString(),
        );
      }
      onErrorHandler(error, stackTrace);
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  // ----------------- Logout ---------------------
  Future<void> logout(BuildContext context) async {
    String deviceToken = await prefs.getDeviceToken() ?? "text";

    try {
      final body = {"device_token": deviceToken};
      context.loaderOverlay.show();
      await _authRepo.logout(body);
      await prefs.clearAll().then((val) {
        ("Local Cleared").log("Logut Auth Controller");
      }); // Clear All Local Data
      if (context.mounted) {
        AppSnackBar.showSnackbar(
          context: context,
          title: "Success",
          message: "User Logged Out Successfully",
        );
      }
      if (Get.isRegistered<BottomNavigationBarController>()) {
        Get.delete<BottomNavigationBarController>();
      }
      if (context.mounted)
        context.pushReplacement(AppRoutes.NEW_ONBORDING_SCREEN);
    } catch (error, stackTrace) {
      printError(info: "Catch Error: $error");
      onErrorHandler(error, stackTrace);
    } finally {
      // -- Stop Overlay Loading
      if (context.mounted) context.loaderOverlay.hide();
    }
  }
}
