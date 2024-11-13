import 'package:desa/features/bottomNavigationBar/views/bottom_navigation_bar_view.dart';
import 'package:desa/features/exericesMeditation/view/screens/fitness_categories_screen.dart';
import 'package:desa/features/exericesMeditation/view/screens/fitness_category_screen.dart';
import 'package:desa/features/exericesMeditation/view/screens/fitness_sessions_screen.dart';
import 'package:desa/features/exericesMeditation/view/screens/fitness_introduction_screen.dart';
import 'package:desa/features/exericesMeditation/view/screens/fitness_session_screen.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../features/authentication/bindings/forgot_password_screen_binding.dart';
import '../../features/authentication/view/screens/forgot_password_screen_view.dart';
import '../../features/authentication/bindings/login_screen_binding.dart';
import '../../features/authentication/view/screens/login_screen_view.dart';
import '../../features/static/onbordingScreen/views/screen/onbording_screen_view.dart';
import '../../features/static/splashScreen/views/splash_screen_view.dart';

part 'app_routes.dart';

class AppGoRouter {
  static GoRouter router = GoRouter(
    routes: [
      GoRoute(
        // name: "splash",
        path: AppRoutes.SPLASH_SCREEN,
        // path: '/',
        builder: (context, state) => SplashScreenView(),
      ),
      GoRoute(
        // name: "splash",
        path: AppRoutes.ONBORDING_SCREEN,
        builder: (context, state) => OnboardingScreenView(),
      ),
      GoRoute(
        // name: "splash",
        path: AppRoutes.LOGIN_SCREEN,
        builder: (context, state) => LoginScreenView(),
      ),
      GoRoute(
        // name: "splash",
        path: AppRoutes.BOTTOM_NAVIGATION_BAR,
        builder: (context, state) => BottomNavigationBarView(),
      ),
      GoRoute(
        // name: "splash",
        path: AppRoutes.FORGOT_PASSWORD_SCREEN,
        builder: (context, state) => ForgotPasswordScreenView(),
      ),
      // -- FITNESS Screens
      GoRoute(
        path: AppRoutes.fitnessCategoriesScreen,
        //  path: "/",
        builder: (context, state) => const FitnessCategoriesScreen(),
      ),
      GoRoute(
        //path: "/",
        path: AppRoutes.fitnessCategoryScreen,
        builder: (context, state) => const FitnessCategoryScreen(),
      ),
      GoRoute(
        //path: "/",
        path: AppRoutes.fitnessIntroScreen,
        builder: (context, state) => const FitnessIntroductionScreen(),
      ),
      GoRoute(
        //  path: "/",
        path: AppRoutes.fitnessSessionsScreen,
        builder: (context, state) => const FitnessSessionsScreen(),
      ),
      GoRoute(
        path: "/",
        // path: AppRoutes.fitnessSessionScreen,
        builder: (context, state) => const FitnessSessionScreen(),
      ),
    ],
  );
}
