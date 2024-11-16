import 'package:desa/features/bottomNavigationBar/views/bottom_navigation_bar_view.dart';
import 'package:desa/features/nutrition/view/approve_food_Screen.dart';
import 'package:desa/features/nutrition/view/day_diet_meal_plan_screen.dart';
import 'package:desa/features/nutrition/view/diet_meal_plan_and_recipes.dart';
import 'package:desa/features/nutrition/view/food_detail_screen.dart';
import 'package:desa/features/nutrition/view/food_list_plan_screen.dart';
import 'package:desa/features/nutrition/view/food_recipes_detail_screen.dart';
import 'package:desa/features/nutrition/view/non_aprove_food.dart';
import 'package:desa/features/nutrition/view/nutrition_program_screen.dart';
import 'package:desa/features/nutrition/view/weak_diet_meal_plan_screen.dart';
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
        // name: "splash",
        // path: AppRoutes.SPLASH_SCREEN,
        path: '/',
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

      GoRoute(
        // name: "splash",
        path: AppRoutes.NUTRITION_PROGRAM_SCREEN,
        builder: (context, state) => NutritionProgramScreen(),
      ),

      GoRoute(
        // name: "splash",
        path: AppRoutes.APPROVE_FOOD_SCREEN,
        builder: (context, state) => ApproveFoodScreen(),
      ),
      GoRoute(
        // name: "splash",
        path: AppRoutes.NON_APPROVE_FOOD_SCREEN,
        builder: (context, state) => NonApproveFoodScreen(),
      ),
      GoRoute(
        path: AppRoutes.FOOD_DETAIL_SCREEN,
        builder: (context, state) {
          final extra =
              state.extra as Map<String, dynamic>?; // Cast and check for null

          final isApproved = extra?['isApproved'] as bool? ?? true;
          final id = extra?['id'] as String? ?? 'Unknown ID';

          return FoodDetailScreen(
            isApproved: isApproved,
            id: id,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.DIET_MEAL_PLAN_RECIPES_SCREEN,
        builder: (context, state) => DietMealPlanAndRecipesScreen(),
      ),
      GoRoute(
        path: AppRoutes.WEAK_DIET_MEAL_PLAN_SCREEN,
        builder: (context, state) => WeakDietMealPlanScreen(),
      ),
      GoRoute(
        path: AppRoutes.DAY_DIET_MEAL_PLAN_SCREEN,
        builder: (context, state) => DayDietMealPlanScreen(),
      ),
      GoRoute(
        path: AppRoutes.FOOD_LIST_PLAN_SCREEN,
        builder: (context, state) => FoodListPlanScreen(),
      ),
      GoRoute(
        path: AppRoutes.FOOD_RECIPES_DETAIL_SCREEN,
        builder: (context, state) => FoodRecipesDetailScreen(),
      ),
      // GoRoute(
      //   path: AppRouter.onBoarding,
      //   builder: (context, state) => const OnboardingScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.signIn,
      //   builder: (context, state) => const SignInScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.signUp,
      //   builder: (context, state) => const SignUpScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.forgetPassword,
      //   builder: (context, state) => const ForgetPasswordScreen(),
      // ),
      // // GoRoute(
      // //   path: AppRouter.verifyOtp,
      // //   builder: (context, state) => const OtpVerificationScreen(),
      // // ),
      // GoRoute(
      //   path: AppRouter.verifyEmail,
      //   builder: (context, state) {
      //     final email = state.uri.queryParameters['email'];
      //     return VerifyEmailScreen(email: email);
      //   },
      // ),
      // GoRoute(
      //   path: AppRouter.emailVerified,
      //   builder: (context, state) => const EmailVerifiedScreen(),
      // ),
      // // GoRoute(
      // //   path: AppRouter.resetPassword,
      // //   builder: (context, state) => const ResetPasswordScreen(),
      // // ),
      // GoRoute(
      //   path: AppRouter.newResetPassword,
      //   builder: (context, state) {
      //     final email = state.uri.queryParameters['email'];
      //     return NewResetPasswordScreen(email: email!);
      //   },
      // ),
      // GoRoute(
      //   // path: "/",
      //   path: AppRouter.home,
      //   builder: (context, state) => const HomeScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.riderHome,
      //   builder: (context, state) => const RiderSearchRideScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.riderSearchRide,
      //   builder: (context, state) => const SearchedRidesScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.riderRideDetail,
      //   builder: (context, state) => const RiderRideDetailScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.notification,
      //   builder: (context, state) => const NotificationScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.myRides,
      //   builder: (context, state) => const MyRidesScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.appSetting,
      //   builder: (context, state) => const AppSettings(),
      // ),
      // GoRoute(
      //   path: AppRouter.accountSetting,
      //   builder: (context, state) => const AccountSettingsScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.rewardCenter,
      //   builder: (context, state) => const RewardCenterScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.reviewHub,
      //   builder: (context, state) => const ReviewHubScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.support,
      //   builder: (context, state) => const SupportScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.privacyPolicy,
      //   builder: (context, state) => const PrivacyPolicyScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.termsNConditon,
      //   builder: (context, state) => const TermsAndConditionsScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.changePassword,
      //   builder: (context, state) => const ChangePasswordScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.setPickLocation,
      //   builder: (context, state) => const PickPickupLocationScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.setDropLocation,
      //   builder: (context, state) => const PickDropLocationScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.cancleRideScreen,
      //   builder: (context, state) => const RiderCancelRideScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.riderRideDriverProfile,
      //   builder: (context, state) => const RiderRideDriverDetailsScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.addressPickUp,
      //   builder: (context, state) {
      //     final agrs = state.extra as PickAddressArgumentModel;
      //     return AddressPickupScreen(
      //       onTap: agrs.onTap,
      //       selectedAddress: agrs.selectedAddress,
      //     );
      //   },
      // ),
      // // ---------------------------------------------------------------------
      // // -- Driver
      // GoRoute(
      //   path: AppRouter.driverHome,
      //   builder: (context, state) => const PublishRideScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.addPickUpPoints,
      //   builder: (context, state) => const PublishRideAddPickupPointsScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.driverRideDetail,
      //   builder: (context, state) => const PublishedRideDetailsScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.driverRideRequest,
      //   builder: (context, state) => const RideRequestDetailsScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.registerVehicle,
      //   builder: (context, state) => const RegisterYourVehicleScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.addVehicle,
      //   builder: (context, state) => const AddVehicleScreen(),
      // ),
      // // -- Comman
      // GoRoute(
      //   path: AppRouter.myProfile,
      //   builder: (context, state) => const ProfileScreen(),
      // ),
      // GoRoute(
      //   path: AppRouter.report,
      //   pageBuilder: (context, state) {
      //     final heading = state.uri.queryParameters['heading'];
      //     return MaterialPage(child: ReportScreen(heading: heading));
      //   },
      //   builder: (context, state) => const ReportScreen(),
      // ),
    ],
  );
}

// class AppPages {
//   AppPages._();
//
//   static const INITIAL = Routes.SPLASH_SCREEN;
//
//   static final routes = [
//     GetPage(
//       name: _Paths.SPLASH_SCREEN,
//       page: () => SplashScreenView(),
//       binding: SplashScreenBinding(),
//     ),
//     GetPage(
//       name: _Paths.ONBORDING_SCREEN,
//       page: () => OnboardingScreenView(),
//       binding: OnbordingScreenBinding(),
//     ),
//     GetPage(
//       name: _Paths.LOGIN_SCREEN,
//       page: () => const LoginScreenView(),
//       binding: LoginScreenBinding(),
//     ),
//     GetPage(
//       name: _Paths.FORGOT_PASSWORD_SCREEN,
//       page: () => const ForgotPasswordScreenView(),
//       binding: ForgotPasswordScreenBinding(),
//     ),
//   ];
// }
