import 'package:desa/features/bottomNavigationBar/views/bottom_navigation_bar_view.dart';
import 'package:desa/features/fitness/view/screens/fitness_categories_screen.dart';
import 'package:desa/features/fitness/view/screens/fitness_category_screen.dart';
import 'package:desa/features/fitness/view/screens/fitness_introduction_screen.dart';
import 'package:desa/features/fitness/view/screens/fitness_session_screen.dart';
import 'package:desa/features/fitness/view/screens/fitness_sessions_screen.dart';
import 'package:desa/features/progress/view/screens/my_nutrition_diary_screen.dart';
import 'package:desa/features/progress/view/screens/progress_categories_screen.dart';
import 'package:desa/features/progress/view/screens/water_monitor_screen.dart';
import 'package:go_router/go_router.dart';

import '../../features/authentication/view/screens/forgot_password_screen_view.dart';
import '../../features/authentication/view/screens/login_screen_view.dart';
import '../../features/static/onbordingScreen/views/screen/onbording_screen_view.dart';
import '../../features/static/splashScreen/views/splash_screen_view.dart';

part 'app_routes.dart';

class AppGoRouter {
  static GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: AppRoutes.SPLASH_SCREEN,
        // path: '/',
        builder: (context, state) => SplashScreenView(),
      ),
      GoRoute(
        path: AppRoutes.ONBORDING_SCREEN,
        builder: (context, state) => OnboardingScreenView(),
      ),
      GoRoute(
        path: AppRoutes.LOGIN_SCREEN,
        builder: (context, state) => LoginScreenView(),
      ),
      GoRoute(
        path: AppRoutes.BOTTOM_NAVIGATION_BAR,
        builder: (context, state) => BottomNavigationBarView(),
      ),
      GoRoute(
        path: AppRoutes.FORGOT_PASSWORD_SCREEN,
        builder: (context, state) => ForgotPasswordScreenView(),
      ),
      // -- Fitness
      GoRoute(
        path: AppRoutes.fitnessCategoriesScreen,
        builder: (context, state) => const FitnessCategoriesScreen(),
      ),
      GoRoute(
        path: AppRoutes.fitnessCategoryScreen,
        builder: (context, state) => const FitnessCategoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.fitnessIntroScreen,
        builder: (context, state) => const FitnessIntroductionScreen(),
      ),
      GoRoute(
        path: AppRoutes.fitnessSessionsScreen,
        builder: (context, state) => const FitnessSessionsScreen(),
      ),
      GoRoute(
        path: AppRoutes.fitnessSessionScreen,
        builder: (context, state) => const FitnessSessionScreen(),
      ),
      // -- Progress
      GoRoute(
        path: AppRoutes.progressCategoriesScreen,
        builder: (context, state) => const ProgressCategoriesScreen(),
      ),
      GoRoute(
        path: AppRoutes.myNutritionDiaryScreen,
        builder: (context, state) => const MyNutritionDiaryScreen(),
      ),
      GoRoute(
        path: "/",
        //path: AppRoutes.waterMonitorScreen,
        builder: (context, state) => const WaterMonitorScreen(),
      ),
    ],
  );
}
