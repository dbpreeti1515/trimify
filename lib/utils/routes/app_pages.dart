import 'package:desa/features/authentication/signUp/screen/are_you_vegetarian_screen.dart';
import 'package:desa/features/authentication/signUp/screen/current_body_shape_screen.dart';
import 'package:desa/features/authentication/signUp/screen/daily_activety_level_screen.dart';
import 'package:desa/features/authentication/signUp/screen/date_of_berth_screen.dart';
import 'package:desa/features/authentication/signUp/screen/deisred_body_shape.dart';
import 'package:desa/features/authentication/signUp/screen/fitness_level_screen.dart';
import 'package:desa/features/authentication/signUp/screen/fluid_restrictions_screen.dart';
import 'package:desa/features/authentication/signUp/screen/gender_screen.dart';
import 'package:desa/features/authentication/signUp/screen/height_and_weight_screen.dart';
import 'package:desa/features/authentication/signUp/screen/ideal_weight_question_screen.dart';
import 'package:desa/features/authentication/signUp/screen/meal_goal_section_screen.dart';
import 'package:desa/features/authentication/signUp/screen/personal_details_screen.dart';
import 'package:desa/features/authentication/signUp/screen/select_program_screen.dart';
import 'package:desa/features/authentication/signUp/screen/subscription_screen.dart';
import 'package:desa/features/authentication/signUp/screen/target_weight_screen.dart';
import 'package:desa/features/chatBoat/view/chat_screen.dart';
import 'package:desa/features/chatBoat/view/food_scanner_screen.dart';
import 'package:desa/features/chatBoat/view/meal_confirmation_screen.dart';
import 'package:desa/features/home/views/screens/home_discover_view_more.dart';
import 'package:desa/features/home/views/screens/home_view.dart';
import 'package:desa/features/home/views/screens/single_blog_by_id_screen.dart';
import 'package:desa/features/nutrition/view/nutrition_screen.dart';
import 'package:desa/features/profile/view/about_app.dart';
import 'package:desa/features/profile/view/edit_current_weight_height_screen.dart';
import 'package:desa/features/profile/view/payment_history_screen.dart';
import 'package:desa/features/profile/view/profile_screen.dart';
import 'package:desa/features/profile/view/subscription_screen.dart';
import 'package:desa/features/profile/view/update_basic_information_screen.dart';
import 'package:desa/features/profile/view/update_target_screen.dart';
import 'package:desa/features/profile/view/whats_new_screen.dart';
import 'package:desa/features/profile/view/whitelisting_category_screen.dart';
import 'package:desa/features/progress/controllers/my_nutrition_diary_controller.dart';
import 'package:desa/features/progress/view/screens/viewMoreScreen.dart';
import 'package:desa/features/static/bottomNavigationBar/views/bottom_navigation_bar_view.dart';

import 'package:desa/features/fitness/view/screens/fitness_categories_screen.dart';
import 'package:desa/features/fitness/view/screens/fitness_category_screen.dart';
import 'package:desa/features/introduction/view/screen/introduction_screen.dart';
import 'package:desa/features/fitness/view/screens/fitness_session_screen.dart';
import 'package:desa/features/fitness/view/screens/fitness_sessions_screen.dart';
import 'package:desa/features/home/views/screens/discover_more_screen.dart';
import 'package:desa/features/home/views/screens/notification_screen.dart';
import 'package:desa/features/profile/view/FAQ_screen.dart';
import 'package:desa/features/profile/view/change_password_screen.dart';
import 'package:desa/features/profile/view/help_&_support_screen.dart';
import 'package:desa/features/profile/view/notification_setting_screen.dart';
import 'package:desa/features/profile/view/privacy_policy_screen.dart';
import 'package:desa/features/profile/view/terms_and_condation_screen.dart';
import 'package:desa/features/progress/view/screens/my_nutrition_diary_screen.dart';
import 'package:desa/features/progress/view/screens/progress_categories_screen.dart';
import 'package:desa/features/static/newOnbordingScreen/view/new_onboarding_screen.dart';
import 'package:desa/features/water/view/screens/water_monitor_screen.dart';

import 'package:desa/features/nutrition/view/approve_non_approve_food_Screen.dart';
import 'package:desa/features/nutrition/view/day_diet_meal_plan_screen.dart';
import 'package:desa/features/nutrition/view/diet_meal_plan_and_recipes.dart';
import 'package:desa/features/nutrition/view/food_detail_screen.dart';
import 'package:desa/features/nutrition/view/food_list_plan_screen.dart';
import 'package:desa/features/nutrition/view/food_recipes_detail_screen.dart';
import 'package:desa/features/nutrition/view/nutrition_program_screen.dart';
import 'package:desa/features/nutrition/view/weak_diet_meal_plan_screen.dart';
import 'package:desa/features/weight/view/screens/weight_monitor_screen.dart';
import 'package:desa/main.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import '../../features/authentication/view/screens/forgot_password_screen_view.dart';
import '../../features/authentication/view/screens/login_screen_view.dart';
import '../../features/home/views/screens/home_fitness_section_view_more.dart';
import '../../features/static/onbordingScreen/views/screen/onbording_screen_view.dart';
import '../../features/static/splashScreen/views/splash_screen_view.dart';
import '../../features/stepCounter/view/step_counter_screen.dart';
import '../../features/stepCounter/view/step_history_screen.dart';

part 'app_routes.dart';

final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _nutritionNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'nutrition');
final _progressNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'progress');
final _fitnessNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'fitness');
final _profileNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

enum AppRoute {
  // -- Home
  home,
  blogs,
  singleBlog,
  notification,
  viewMoreSessions,
  viewMoreBlogs,

  // -- Nutrition
  nutrition,
  mealRecipe,
  programDetail,
  introduction,
  approveNonApproveFood,
  programANAFoodDetail,
  dietMealPlan,
  weeklyMealPlan,
  dailyMealPlan,
  foodListMealPlan,
  viewMoreConsumedFood,

  // -- Fitness
  fitness,
  fitnessCategory,
  fitnessSessions,
  fitnessSession,

  // -- Progress
  progress,
  myNutritionDiaryScreen,
  myNutritionSearchScreen,
  recipeScreen,
  waterMonitor,
  weightMonitor,
  stepCounterScreen,

  // -- Profile
  profile,
  changePassword,
  forgotPassword,
  notificationSetting,
  helpAndSupport,
  faq,
  privacyPolicy,
  termsAndCondation,
  aboutApp,
  whatsNew,
  paymentHistory,
  subscriptionPlan,
  updateBasicInformation,
  updateTargetWeight,

  editCurrentWeightHeight,
  whiteListingScreen,
  chatScreen,
  stepHistoryScreen,
}

class AppGoRouter {
  static GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    routes: [
      // ** Auth
      _createRoute('/', const SplashScreenView()),
      _createRoute(AppRoutes.ONBORDING_SCREEN, OnboardingScreenView()),
      _createRoute(AppRoutes.LOGIN_SCREEN, LoginScreenView()),
      _createRoute(AppRoutes.GenderScreen, GenderScreen()),
      // what's new
      _createRoute(AppRoutes.WHATS_NEW_SCREEN, WhatsNewScreen()),
      // 👈 NEW ROUTE
      _createRoute(AppRoutes.NEW_ONBORDING_SCREEN, NewOnboardingScreen()),
      // <-- New Route
      _createRoute(AppRoutes.DATE_OF_BIRTH_SCREEN, DateOfBirthScreen()),
      // <-- New Route
      _createRoute(AppRoutes.HEIGHT_AND_WEIGHT_SCREEN, HeightAndWeightScreen()),
      _createRoute(AppRoutes.TARGETED_WEIGHT_SCREEN, TargetWeightScreen()),
      _createRoute(AppRoutes.MEAL_GOAL_SECTION_SCREEN, MealGoalSectionScreen()),
      _createRoute(
          AppRoutes.CURRENT_BODY_SHAPE_SCREEN, CurrentBodyShapeScreen()),
      _createRoute(
          AppRoutes.DESIRED_BODY_SHAPE_SCREEN, DesiredBodyShapeScreen()),
      _createRoute(
          AppRoutes.IDEAL_WEIGHT_QUESTION_SCREEN, IdealWeightQuestionScreen()),
      _createRoute(
          AppRoutes.FLUID_RESTRICTIONS_SCREEN, FluidRestrictionsScreen()),
      _createRoute(
          AppRoutes.ARE_YOU_VEGETARIAN_SCREEN, AreYouVegetarianScreen()),
      _createRoute(AppRoutes.FITNESS_LEVEL_SCREEN, FitnessLevelScreen()),
      _createRoute(
          AppRoutes.DAILY_ACTIVITY_LEVEL_SCREEN, DailyActivityLevelScreen()),
      _createRoute(AppRoutes.PERSONAL_DETAILS_SCREEN, PersonalDetailsScreen()),
      _createRoute(AppRoutes.SUBSCRIPTION_BUY_SCREEN, SubscriptionBuyScreen()),
      _createRoute(
          AppRoutes.FORGOT_PASSWORD_SCREEN, ForgotPasswordScreenView()),
      _createRoute(
          AppRoutes.TERMS_AND_CONDITION_SCREEN, TermsAndConditionScreen()),
      _createRoute(AppRoutes.PRIVACY_POLICY_SCREEN, PrivacyPolicyScreen()),
      _createRoute(AppRoutes.SelectProgramScreen, SelectProgramScreen()),
      _createRoute(AppRoutes.chatScreen, ChatScreen()),
      _createRoute(AppRoutes.foodScannerScreen, FoodScannerScreen()),
      _createRoute(AppRoutes.mealConfirmationSCreen, MealConfirmationScreen()),

      // _createRoute(
      //     AppRoutes.BOTTOM_NAVIGATION_BAR, const BottomNavigationBarView()),

      StatefulShellRoute.indexedStack(
        pageBuilder: (context, state, navigationShell) => NoTransitionPage(
          child: ScaffoldWithNestedNavigation(navigationShell: navigationShell),
        ),
        branches: [
          // -- HOME

          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                name: AppRoute.home.name,
                pageBuilder: (context, state) => NoTransitionPage(
                  child: HomeView(),
                ),
                routes: [
                  // -- Blogs
                  GoRoute(
                    path: "/blog/:id",
                    name: AppRoute.blogs.name,
                    pageBuilder: (context, state) {
                      final id = state.pathParameters['id'] ?? '';
                      return _buildTransitionPage(
                        context,
                        state,
                        DiscoverMoreScreen(id: id),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: "/single-blog",
                        name: AppRoute.singleBlog.name,
                        pageBuilder: (context, state) {
                          final id = state.pathParameters['id'] ?? '';
                          return _buildTransitionPage(
                            context,
                            state,
                            SingleBlogByIdScreen(id: id),
                          );
                        },
                      ),
                    ],
                  ),
                  // -- View more Blogs
                  GoRoute(
                    path: AppRoutes.VIEW_DISCOVER_MORE_SCREEN,
                    name: AppRoute.viewMoreBlogs.name,
                    pageBuilder: (context, state) {
                      return _buildTransitionPage(
                        context,
                        state,
                        const HomeDiscoverViewMore(),
                      );
                    },
                  ),
                  // -- Notification
                  GoRoute(
                    path: "/notification",
                    name: AppRoute.notification.name,
                    pageBuilder: (context, state) => NoTransitionPage(
                      child: NotificationScreen(),
                    ),
                  ),
                  // -- VIEW_MORE_FITZONE_SCREEN
                  GoRoute(
                    path: AppRoutes.VIEW_MORE_FITZONE_SCREEN,
                    name: AppRoute.viewMoreSessions.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: HomeFitnessSectionMore(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          // -- Nutrition
          StatefulShellBranch(
            navigatorKey: _nutritionNavigatorKey,
            routes: [
              GoRoute(
                path: '/nutrition',
                name: AppRoute.nutrition.name,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: NutritionScreen(),
                ),
                routes: [
                  // Searched Meal Recipe detail
                  GoRoute(
                    path: "/recipe-detail",
                    name: AppRoute.mealRecipe.name,
                    pageBuilder: (context, state) {
                      final extra = state.extra as Map<String, dynamic>;
                      final id = extra['id'] as String? ?? '';
                      return _buildTransitionPage(
                        context,
                        state,
                        FoodRecipesDetailScreen(id: id),
                      );
                    },
                  ),
                  // Program Detail
                  GoRoute(
                    path: "/program-detail",
                    name: AppRoute.programDetail.name,
                    pageBuilder: (context, state) {
                      final extra = state.extra as Map<String, dynamic>;
                      final id = extra['id'] as String? ?? '';
                      return _buildTransitionPage(
                        context,
                        state,
                        NutritionProgramScreen(id: id),
                      );
                    },
                    routes: [
                      // -- intro
                      GoRoute(
                        path: AppRoutes.introduction,
                        name: AppRoute.introduction.name,
                        pageBuilder: (context, state) {
                          final extra = state.extra as Map<String, dynamic>;
                          final id = extra['id'] as String? ?? '';
                          final from = extra['from'] as String? ?? '';
                          return _buildTransitionPage(
                            context,
                            state,
                            IntroductionScreen(id: id, from: from),
                          );
                        },
                      ),
                      // -- approved || non-approved food category
                      GoRoute(
                        path: AppRoutes.approveNonApproveFood,
                        name: AppRoute.approveNonApproveFood.name,
                        pageBuilder: (context, state) {
                          final extra = state.extra as Map<String, dynamic>;
                          final isApproved = extra['isApproved'];
                          final id = extra['id'];
                          return _buildTransitionPage(
                            context,
                            state,
                            ApproveNonApproveFoodScreen(
                              isApprove: isApproved,
                              id: id,
                            ),
                          );
                        },
                        routes: [
                          // ---- category food list
                          GoRoute(
                            path: AppRoutes.foodDetailScreen,
                            name: AppRoute.programANAFoodDetail.name,
                            pageBuilder: (context, state) {
                              final extra = state.extra as Map<String, dynamic>;
                              final isApproved = extra['isApproved'];
                              final id = extra['id'];
                              final programId = extra['programId'];
                              return _buildTransitionPage(
                                context,
                                state,
                                FoodDetailScreen(
                                  isApproved: isApproved,
                                  id: id,
                                  programId: programId,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      // -- meal plan
                      GoRoute(
                        path: AppRoutes.dietMealPlan,
                        name: AppRoute.dietMealPlan.name,
                        pageBuilder: (context, state) {
                          final extra = state.extra as Map<String, dynamic>;
                          final id = extra['id'];
                          return _buildTransitionPage(
                            context,
                            state,
                            DietMealPlanAndRecipesScreen(id: id),
                          );
                        },
                        routes: [
                          GoRoute(
                            path: AppRoutes.weeklyMealPlan,
                            name: AppRoute.weeklyMealPlan.name,
                            pageBuilder: (context, state) {
                              final extra = state.extra as Map<String, dynamic>;
                              final id = extra['id'];
                              final weak = extra['weak'];
                              return _buildTransitionPage(
                                context,
                                state,
                                WeakDietMealPlanScreen(id: id, weak: weak),
                              );
                            },
                          ),
                          GoRoute(
                            path: AppRoutes.dailyMealPlan,
                            name: AppRoute.dailyMealPlan.name,
                            pageBuilder: (context, state) {
                              final extra = state.extra as Map<String, dynamic>;
                              return _buildTransitionPage(
                                context,
                                state,
                                DayDietMealPlanScreen(
                                  id: extra['id'],
                                  weak: extra['weak'],
                                  day: extra['day'],
                                ),
                              );
                            },
                          ),
                          GoRoute(
                            path: AppRoutes.foodListMealPlan,
                            name: AppRoute.foodListMealPlan.name,
                            pageBuilder: (context, state) {
                              final extra = state.extra as Map<String, dynamic>;
                              return _buildTransitionPage(
                                context,
                                state,
                                FoodListPlanScreen(
                                  id: extra['id'],
                                  weak: extra['weak'],
                                  mealType: extra['mealType'],
                                  day: extra['day'],
                                ),
                              );
                            },
                          ),
                          // GoRoute(
                          //   path: AppRoutes.FOOD_RECIPES_DETAIL_SCREEN,
                          //   name: AppRoute.recipeScreen.name,
                          //   pageBuilder: (context, state) {
                          //     final extra = state.extra as Map<String, dynamic>;
                          //     final id = extra['id'];
                          //     return _buildTransitionPage(
                          //       context,
                          //       state,
                          //       FoodRecipesDetailScreen(id: id),
                          //     );
                          //   },
                          // ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          // -- FITNESS
          StatefulShellBranch(
            navigatorKey: _fitnessNavigatorKey,
            routes: [
              GoRoute(
                path: '/fitness',
                name: AppRoute.fitness.name,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: FitnessCategoriesScreen(),
                ),
                routes: [
                  // category detail
                  GoRoute(
                    path: AppRoutes.fitnessCategoryScreen,
                    name: AppRoute.fitnessCategory.name,
                    pageBuilder: (context, state) {
                      final id = state.extra as String;
                      return _buildTransitionPage(
                        context,
                        state,
                        FitnessCategoryScreen(id: id),
                      );
                    },
                  ),
                  // -- intro --> present in nutrition

                  // - sessions
                  GoRoute(
                    path: AppRoutes.fitnessSessions,
                    name: AppRoute.fitnessSessions.name,
                    pageBuilder: (context, state) {
                      final id = state.extra as String;
                      return _buildTransitionPage(
                        context,
                        state,
                        FitnessSessionsScreen(id: id),
                      );
                    },
                  ),
                  // -- session detail
                  GoRoute(
                    path: AppRoutes.fitnessSession,
                    name: AppRoute.fitnessSession.name,
                    pageBuilder: (context, state) {
                      final id = state.extra as String;
                      return _buildTransitionPage(
                        context,
                        state,
                        FitnessSessionScreen(id: id),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          // -- PROGRESS
          StatefulShellBranch(
            navigatorKey: _progressNavigatorKey,
            routes: [
              GoRoute(
                path: '/progress',
                name: AppRoute.progress.name,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ProgressCategoriesScreen(),
                ),
                routes: [
                  // -- my nutrition diary
                  GoRoute(
                    path: "/my-nutrition-diary",
                    name: AppRoute.myNutritionDiaryScreen.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: MyNutritionDiaryScreen(),
                    ),
                    routes: [
                      // Search Meal + Add meal
                      GoRoute(
                        path: "/serach-meal",
                        name: AppRoute.myNutritionSearchScreen.name,
                        pageBuilder: (context, state) => const NoTransitionPage(
                          child: MyNutritionSearchScreen(),
                        ),
                        routes: [
                          // -- recipe page
                          GoRoute(
                            path: "/recipe-detail",
                            name: AppRoute.recipeScreen.name,
                            pageBuilder: (context, state) {
                              final extra = state.extra as Map<String, dynamic>;
                              final id = extra['id'] as String? ?? '';
                              return _buildTransitionPage(
                                context,
                                state,
                                FoodRecipesDetailScreen(id: id),
                              );
                            },
                          ),
                        ],
                      ),
                      // -- View More Consumed Food
                      GoRoute(
                        path: AppRoutes.VIEW_MORE_SCREEN,
                        name: AppRoute.viewMoreConsumedFood.name,
                        pageBuilder: (context, state) {
                          final extra =
                              state.extra as Map<String, dynamic>? ?? {};
                          final controller = extra['controller']
                              as MyNutritionDiaryController?;
                          if (controller == null) {
                            return _buildTransitionPage(
                              context,
                              state,
                              const WarningDisplay(
                                warningMessage: 'Controller not found',
                              ),
                            );
                          }
                          return _buildTransitionPage(
                            context,
                            state,
                            ViewMoreScreen(controller: controller),
                          );
                        },
                      ),
                    ],
                  ),
                  // -- Water Minoter
                  GoRoute(
                    path: "/water-monitor",
                    name: AppRoute.waterMonitor.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: WaterMonitorScreen(),
                    ),
                  ),
                  // -- Weight Minoter
                  GoRoute(
                    path: "/weight-monitor",
                    name: AppRoute.weightMonitor.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: WeightMonitorScreen(),
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.stepCounterScreen,
                    name: AppRoute.stepCounterScreen.name,
                    pageBuilder: (context, state) => NoTransitionPage(
                      child: StepCounterScreen(),
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.stepHistoryScreen,
                    name: AppRoute.stepHistoryScreen.name,
                    pageBuilder: (context, state) => NoTransitionPage(
                      child: StepHistoryScreen(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          // -- PROFILE
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                path: '/profile',
                name: AppRoute.profile.name,
                pageBuilder: (context, state) => NoTransitionPage(
                  child: ProfileScreen(),
                ),
                routes: [
                  // change password
                  GoRoute(
                    path: AppRoutes.CHANGE_PASSWORD_SCREEN,
                    name: AppRoute.changePassword.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: ChangePasswordScreen(),
                    ),
                    // routes: [
                    //   // - forget password
                    //   // GoRoute(
                    //   //   path: AppRoutes.FORGOT_PASSWORD_SCREEN,
                    //   //   name: AppRoute.forgotPassword.name,
                    //   //   pageBuilder: (context, state) =>
                    //   //       const NoTransitionPage(
                    //   //     child: ForgotPasswordScreenView(),
                    //   //   ),
                    //   // )
                    // ]
                  ),
                  GoRoute(
                    path: AppRoutes.updateTargetWeightScreen,
                    name: AppRoute.updateTargetWeight.name,
                    pageBuilder: (context, state) {
                      final args = state.extra as Map<String, dynamic>?;

                      return NoTransitionPage(
                        child: UpdateTargetWeightScreen(
                          weightTargetUnit: args?['weightTargetUnit'] ?? '',
                          targetWeight: args?['targetWeight'] ?? '',
                        ),
                      );
                    },
                  ),

                  // GoRoute(
                  //   path: AppRoutes.updateTargetWeightScreen,
                  //   name: AppRoute.updateTargetWeight.name,
                  //   pageBuilder: (context, state) => NoTransitionPage(
                  //     child: UpdateTargetWeightScreen(),
                  //   ),
                  // ),
                  // GoRoute(
                  //   path: AppRoutes.editCurrentHeightAndWeight,
                  //   name: AppRoute.editCurrentWeightHeight.name,
                  //   pageBuilder: (context, state) => NoTransitionPage(
                  //     child: EditCurrentWeightHeightScreen(),
                  //   ),
                  //
                  // ),
                  GoRoute(
                    path: AppRoutes.editCurrentHeightAndWeight,
                    name: AppRoute.editCurrentWeightHeight.name,
                    pageBuilder: (context, state) {
                      final args = state.extra as Map<String, dynamic>?;

                      return NoTransitionPage(
                        child: EditCurrentWeightHeightScreen(
                          currentWeightUnit: args?['currentWeightUnit'] ?? '',
                          currentHeightUnit: args?['currentHeightUnit'] ?? '',
                          currentHeight: args?['currentHeight'] ?? '',
                          currentWeight: args?['currentWeight'] ?? '',
                        ),
                      );
                    },
                  ),

                  GoRoute(
                    path: AppRoutes.UpdateBasicInformationScreen,
                    name: AppRoute.updateBasicInformation.name,
                    pageBuilder: (context, state) {
                      final args = state.extra as Map<String, dynamic>?;

                      return NoTransitionPage(
                        child: UpdateBasicInformationScreen(
                          firstName: args?['firstName'] ?? '',
                          lastName: args?['lastName'] ?? '',
                          phone: args?['phone'] ?? '',
                          gender: args?['gender'] ?? '',
                        ),
                      );
                    },
                  ),

                  // GoRoute(
                  //   path: AppRoutes.UpdateBasicInformationScreen,
                  //   name: AppRoute.updateBasicInformation.name,
                  //   pageBuilder: (context, state) => NoTransitionPage(
                  //     child: UpdateBasicInformationScreen(),
                  //   ),
                  //
                  // ),
                  GoRoute(
                    path: AppRoutes.SUBASCRIPTION_SCREEN,
                    name: AppRoute.subscriptionPlan.name,
                    pageBuilder: (context, state) => NoTransitionPage(
                      child: SubscriptionScreen(),
                    ),
                    // routes: [
                    //   // - forget password
                    //   // GoRoute(
                    //   //   path: AppRoutes.FORGOT_PASSWORD_SCREEN,
                    //   //   name: AppRoute.forgotPassword.name,
                    //   //   pageBuilder: (context, state) =>
                    //   //       const NoTransitionPage(
                    //   //     child: ForgotPasswordScreenView(),
                    //   //   ),
                    //   // )
                    // ]
                  ),
                  GoRoute(
                    path: AppRoutes.PAYMENT_HISTORY_SCREEN,
                    name: AppRoute.paymentHistory.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: PaymentHistoryScreen(),
                    ),
                    // routes: [
                    //   // - forget password
                    //   // GoRoute(
                    //   //   path: AppRoutes.FORGOT_PASSWORD_SCREEN,
                    //   //   name: AppRoute.forgotPassword.name,
                    //   //   pageBuilder: (context, state) =>
                    //   //       const NoTransitionPage(
                    //   //     child: ForgotPasswordScreenView(),
                    //   //   ),
                    //   // )
                    // ]
                  ),

                  // notification settting
                  GoRoute(
                    path: AppRoutes.NOTIFICATION_SETTING_SCREEN,
                    name: AppRoute.notificationSetting.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: NotificationSettingScreen(),
                    ),
                  ),
                  // help & support
                  GoRoute(
                    path: AppRoutes.HELP_AND_SUPPORT_SCREEN,
                    name: AppRoute.helpAndSupport.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: HelpAndSupportScreen(),
                    ),
                    routes: [
                      // - faq
                      GoRoute(
                        path: AppRoutes.FAQ_SCREEN,
                        name: AppRoute.faq.name,
                        pageBuilder: (context, state) => const NoTransitionPage(
                          child: FaqScreen(),
                        ),
                      ),
                      // - privacy policy
                      GoRoute(
                        path: AppRoutes.PRIVACY_POLICY_SCREEN,
                        name: AppRoute.privacyPolicy.name,
                        pageBuilder: (context, state) => const NoTransitionPage(
                          child: PrivacyPolicyScreen(),
                        ),
                      ),
                      // - terms & conditions
                      GoRoute(
                        path: AppRoutes.TERMS_AND_CONDITION_SCREEN,
                        name: AppRoute.termsAndCondation.name,
                        pageBuilder: (context, state) => const NoTransitionPage(
                          child: TermsAndConditionScreen(),
                        ),
                      ),
                    ],
                  ),
                  // about us
                  GoRoute(
                    path: AppRoutes.ABOUT_APP_SCREEN,
                    name: AppRoute.aboutApp.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: AboutAppScreen(),
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.whiteListingScreen,
                    name: AppRoute.whiteListingScreen.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                      child: WhitelistingCategoryScreen(),
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),

      // ** Home Blogs
      // GoRoute(
      //   path: AppRoutes.DISCOVER_MORE_SCREEN,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID';
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       DiscoverMoreScreen(id: id),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.SINGLE_BLOG_BY_ID_SCREEN,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID'; // Retrieve the id
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       SingleBlogByIdScreen(id: id),
      //     );
      //   },
      // ),
      // _createRoute(AppRoutes.NOTIFICATION_SCREEN, NotificationScreen()),

      // ** Nutrition Program
      // GoRoute(
      //   path: AppRoutes.NUTRITION_PROGRAM_SCREEN,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID';
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       NutritionProgramScreen(id: id),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.approveNonApproveFood,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final isApproved = extra['isApproved'] as bool? ?? true;
      //     final id = extra['id'] as String;
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       ApproveNonApproveFoodScreen(
      //         isApprove: isApproved,
      //         id: id,
      //       ),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.foodDetailScreen,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final isApproved = extra['isApproved'] as bool? ?? true;
      //     final id = extra['id'] as String? ?? 'Unknown ID';
      //     final programId = extra['programId'] as String;
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       FoodDetailScreen(
      //         isApproved: isApproved,
      //         id: id,
      //         programId: programId,
      //       ),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.dietMealPlan,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID';
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       DietMealPlanAndRecipesScreen(id: id),
      //     );
      //   },
      // ),
      // _createRoute(
      //   AppRoutes.VIEW_DISCOVER_MORE_SCREEN,
      //   const HomeDiscoverViewMore(),
      // ),
      // _createRoute(
      //   AppRoutes.VIEW_MORE_FITZONE_SCREEN,
      //   const HomeFitnessSectionMore(),
      // ),
      // _createRoute(
      //   AppRoutes.myNutritionSearchScreen,
      //   const MyNutritionSearchScreen(),
      // ),
      // GoRoute(
      //   path: AppRoutes.weeklyMealPlan,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID';
      //     final weak = extra['weak'] as String? ?? 'Unknown weak';
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       WeakDietMealPlanScreen(
      //         id: id,
      //         weak: weak,
      //       ),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.dailyMealPlan,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID';
      //     final weak = extra['weak'] as String? ?? 'Unknown weak';
      //     final day = extra['day'] as String? ?? 'Unknown day';
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       DayDietMealPlanScreen(
      //         id: id,
      //         weak: weak,
      //         day: day,
      //       ),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.foodListMealPlan,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID';
      //     final weak = extra['weak'] as String? ?? 'Unknown weak';
      //     final mealType = extra['mealType'] as String? ?? 'Unknown meal';
      //     final day = extra['day'] as String? ?? 'Unknown day';
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       FoodListPlanScreen(
      //         id: id,
      //         weak: weak,
      //         mealType: mealType,
      //         day: day,
      //       ),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.FOOD_RECIPES_DETAIL_SCREEN,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID'; // Retrieve the id
      //     final mealType = extra['mealType'] as String? ?? 'Unknown mealType';
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       FoodRecipesDetailScreen(mealType: mealType, id: id),
      //     );
      //   },
      // ),

      // ** Fitness
      // _createRoute(
      //     AppRoutes.fitnessCategoriesScreen, const FitnessCategoriesScreen()),
      // GoRoute(
      //   path: AppRoutes.fitnessCategoryScreen,
      //   pageBuilder: (context, state) {
      //     final id = state.extra as String;
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       FitnessCategoryScreen(id: id),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.introduction,
      //   pageBuilder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? {};
      //     final id = extra['id'] as String? ?? 'Unknown ID';
      //     final from = extra['from'] as String? ?? 'Unknown from';
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       IntroductionScreen(
      //         id: id,
      //         from: from,
      //       ),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.fitnessSessions,
      //   pageBuilder: (context, state) {
      //     final id = state.extra as String;
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       FitnessSessionsScreen(id: id),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.fitnessSession,
      //   pageBuilder: (context, state) {
      //     final id = state.extra as String;
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       FitnessSessionScreen(id: id),
      //     );
      //   },
      // ),

      // ** Progress
      // _createRoute(
      //     AppRoutes.myNutritionDiaryScreen, const MyNutritionDiaryScreen()),
      // _createRoute(AppRoutes.waterMonitorScreen, const WaterMonitorScreen()),

      // ** Profile
      // _createRoute(
      //     AppRoutes.CHANGE_PASSWORD_SCREEN, const ChangePasswordScreen()),
      // _createRoute(
      //     AppRoutes.FORGOT_PASSWORD_SCREEN, const ForgotPasswordScreenView()),
      // _createRoute(
      //   AppRoutes.NOTIFICATION_SETTING_SCREEN,
      //   const NotificationSettingScreen(),
      // ),
      // _createRoute(
      //     AppRoutes.HELP_AND_SUPPORT_SCREEN, const HelpAndSupportScreen()),
      // _createRoute(AppRoutes.FAQ_SCREEN, const FaqScreen()),
      // _createRoute(
      //     AppRoutes.PRIVACY_POLICY_SCREEN, const PrivacyPolicyScreen()),
      // _createRoute(AppRoutes.TERMS_AND_CONDITION_SCREEN,
      //     const TermsAndConditionScreen()),
      // _createRoute(AppRoutes.ABOUT_APP_SCREEN, const AboutAppScreen()),
    ],
  );

  /// Returns a [GoRoute] that navigates to the given [path] and shows
  /// the given [child] widget. The [child] is wrapped with a fade transition.
  static GoRoute _createRoute(String path, Widget child) {
    return GoRoute(
      path: path,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, child),
    );
  }

  /// Builds a [Page] with a fade transition.
  ///
  /// This is a simple [CustomTransitionPage] that fades in the given [child]
  /// widget over a default duration of 300 milliseconds.
  ///
  static Page _buildTransitionPage(
      BuildContext context, GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }
}
