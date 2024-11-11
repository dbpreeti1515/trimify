import 'package:get/get.dart';

import '../../features/authentication/bindings/forgot_password_screen_binding.dart';
import '../../features/authentication/view/screens/forgot_password_screen_view.dart';
import '../../features/authentication/bindings/login_screen_binding.dart';
import '../../features/authentication/view/screens/login_screen_view.dart';
import '../../features/static/onbordingScreen/bindings/onbording_screen_binding.dart';
import '../../features/static/onbordingScreen/views/screen/onbording_screen_view.dart';
import '../../features/static/splashScreen/bindings/splash_screen_binding.dart';
import '../../features/static/splashScreen/views/splash_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.ONBORDING_SCREEN,
      page: () => OnboardingScreenView(),
      binding: OnbordingScreenBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN_SCREEN,
      page: () => const LoginScreenView(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD_SCREEN,
      page: () => const ForgotPasswordScreenView(),
      binding: ForgotPasswordScreenBinding(),
    ),
  ];
}
