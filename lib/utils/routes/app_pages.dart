import 'package:desa/features/home/views/screens/home_discover_view_more.dart';
import 'package:desa/features/home/views/screens/home_fitness_section_view_more.dart';
import 'package:desa/features/home/views/screens/home_view.dart';
import 'package:desa/features/home/views/screens/single_blog_by_id_screen.dart';
import 'package:desa/features/nutrition/view/nutrition_screen.dart';
import 'package:desa/features/profile/view/about_app.dart';
import 'package:desa/features/profile/view/profile_screen.dart';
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
import 'package:desa/features/water/view/screens/water_monitor_screen.dart';

import 'package:desa/features/nutrition/view/approve_non_approve_food_Screen.dart';
import 'package:desa/features/nutrition/view/day_diet_meal_plan_screen.dart';
import 'package:desa/features/nutrition/view/diet_meal_plan_and_recipes.dart';
import 'package:desa/features/nutrition/view/food_detail_screen.dart';
import 'package:desa/features/nutrition/view/food_list_plan_screen.dart';
import 'package:desa/features/nutrition/view/food_recipes_detail_screen.dart';
import 'package:desa/features/nutrition/view/nutrition_program_screen.dart';
import 'package:desa/features/nutrition/view/weak_diet_meal_plan_screen.dart';
import 'package:desa/main.dart';
import 'package:desa/utils/components/warning_dispaly.dart';
import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import '../../features/authentication/view/screens/forgot_password_screen_view.dart';
import '../../features/authentication/view/screens/login_screen_view.dart';
import '../../features/static/onbordingScreen/views/screen/onbording_screen_view.dart';
import '../../features/static/splashScreen/views/splash_screen_view.dart';

part 'app_routes.dart';

final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _nutritionNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'nutrition');
final _progressNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'progress');
final _fitnessNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'fitness');
final _profileNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

enum AppRoute {
  home,
  myNutritionDiaryScreen,
  myNutritionSearchScreen,
  recipeScreen,
  waterMonitor,
  fitnessSession,
  blogs,
  singleBlog,
  nutrition,
  progress,
  fitness,
  profile,
}

class AppGoRouter {
  static GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    routes: [
      _createRoute('/', const SplashScreenView()),
      _createRoute(AppRoutes.ONBORDING_SCREEN, OnboardingScreenView()),
      _createRoute(AppRoutes.LOGIN_SCREEN, const LoginScreenView()),
      // _createRoute(
      //     AppRoutes.BOTTOM_NAVIGATION_BAR, const BottomNavigationBarView()),

      // ShellRoute(
      //   builder: (context, state, child) {
      //     // Pass only the path (without query parameters) for clarity.
      //     return BottomNavigationBarView(
      //       location: state.uri.path,
      //       child: child,
      //     );
      //   },
      //   routes: [
      //     GoRoute(
      //       path: '/home',
      //       builder: (context, state) => const HomeView(),
      //     ),
      //     GoRoute(
      //       path: '/nutrition',
      //       builder: (context, state) => const NutritionScreen(),
      //     ),
      //     GoRoute(
      //       path: '/fitness',
      //       builder: (context, state) => const FitnessCategoriesScreen(),
      //     ),
      //     GoRoute(
      //       path: '/progress',
      //       builder: (context, state) => const ProgressCategoriesScreen(),
      //     ),
      //     GoRoute(
      //       path: '/profile',
      //       builder: (context, state) => const ProfileScreen(),
      //     ),
      //   ],
      // ),

      StatefulShellRoute.indexedStack(
        pageBuilder: (context, state, navigationShell) => NoTransitionPage(
          child: ScaffoldWithNestedNavigation(navigationShell: navigationShell),
        ),
        branches: [
          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              // -- HOME
              GoRoute(
                path: '/home',
                name: AppRoute.home.name,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: HomeView(),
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
                            path: "/recipes-detail",
                            name: AppRoute.recipeScreen.name,
                            pageBuilder: (context, state) {
                              final extra =
                                  state.extra as Map<String, dynamic>? ?? {};
                              final id = extra['id'] as String? ?? 'Unknown ID';
                              final mealType = extra['mealType'] as String? ??
                                  'Unknown mealType';
                              return _buildTransitionPage(
                                context,
                                state,
                                FoodRecipesDetailScreen(
                                  mealType: mealType,
                                  id: id,
                                ),
                              );
                            },
                          ),
                        ],
                      )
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
                  // -- Push Your Limit
                  GoRoute(
                    path: "/fitnessSession",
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
                  // -- Blogs
                  GoRoute(
                    path: "/blog",
                    name: AppRoute.blogs.name,
                    pageBuilder: (context, state) {
                      final id = state.pathParameters['id']!;
                      return _buildTransitionPage(
                        context,
                        state,
                        DiscoverMoreScreen(id: id),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: ":id",
                        name: AppRoute.singleBlog.name,
                        pageBuilder: (context, state) {
                          final id = state.pathParameters['id']!;
                          return _buildTransitionPage(
                            context,
                            state,
                            SingleBlogByIdScreen(id: id),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _nutritionNavigatorKey,
            routes: [
              GoRoute(
                path: '/nutrition',
                name: AppRoute.nutrition.name,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: NutritionScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _fitnessNavigatorKey,
            routes: [
              GoRoute(
                path: '/fitness',
                name: AppRoute.fitness.name,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: FitnessCategoriesScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _progressNavigatorKey,
            routes: [
              GoRoute(
                path: '/progress',
                name: AppRoute.progress.name,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ProgressCategoriesScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                path: '/profile',
                name: AppRoute.profile.name,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ProfileScreen(),
                ),
              ),
            ],
          ),
        ],
      ),

      _createRoute(
          AppRoutes.FORGOT_PASSWORD_SCREEN, const ForgotPasswordScreenView()),
      GoRoute(
        path: AppRoutes.NUTRITION_PROGRAM_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID';
          return _buildTransitionPage(
            context,
            state,
            NutritionProgramScreen(id: id),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.APPROVE_NON_APPROVE_FOOD_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final isApproved = extra['isApproved'] as bool? ?? true;
          final id = extra['id'] as String;
          return _buildTransitionPage(
            context,
            state,
            ApproveNonApproveFoodScreen(
              isApprove: isApproved,
              id: id,
            ),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.FOOD_DETAIL_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final isApproved = extra['isApproved'] as bool? ?? true;
          final id = extra['id'] as String? ?? 'Unknown ID';
          final programId = extra['programId'] as String;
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
      GoRoute(
        path: AppRoutes.DIET_MEAL_PLAN_RECIPES_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID';
          return _buildTransitionPage(
            context,
            state,
            DietMealPlanAndRecipesScreen(id: id),
          );
        },
      ),
      _createRoute(
        AppRoutes.VIEW_DISCOVER_MORE_SCREEN,
        const HomeDiscoverViewMore(),
      ),
      _createRoute(
        AppRoutes.VIEW_MORE_FITZONE_SCREEN,
        const HomeFitnessSectionMore(),
      ),
      _createRoute(
        AppRoutes.myNutritionSearchScreen,
        const MyNutritionSearchScreen(),
      ),
      GoRoute(
        path: AppRoutes.WEAK_DIET_MEAL_PLAN_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID';
          final weak = extra['weak'] as String? ?? 'Unknown weak';
          return _buildTransitionPage(
            context,
            state,
            WeakDietMealPlanScreen(
              id: id,
              weak: weak,
            ),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.DAY_DIET_MEAL_PLAN_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID';
          final weak = extra['weak'] as String? ?? 'Unknown weak';
          final day = extra['day'] as String? ?? 'Unknown day';

          return _buildTransitionPage(
            context,
            state,
            DayDietMealPlanScreen(
              id: id,
              weak: weak,
              day: day,
            ),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.FOOD_LIST_PLAN_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID';
          final weak = extra['weak'] as String? ?? 'Unknown weak';
          final mealType = extra['mealType'] as String? ?? 'Unknown meal';
          final day = extra['day'] as String? ?? 'Unknown day';
          return _buildTransitionPage(
            context,
            state,
            FoodListPlanScreen(
              id: id,
              weak: weak,
              mealType: mealType,
              day: day,
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.FOOD_RECIPES_DETAIL_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID'; // Retrieve the id
          final mealType = extra['mealType'] as String? ?? 'Unknown mealType';
          return _buildTransitionPage(
            context,
            state,
            FoodRecipesDetailScreen(mealType: mealType, id: id),
          );
        },
      ),

      _createRoute(
          AppRoutes.CHANGE_PASSWORD_SCREEN, const ChangePasswordScreen()),
      _createRoute(AppRoutes.NOTIFICATION_SETTING_SCREEN,
          const NotificationSettingScreen()),
      _createRoute(
          AppRoutes.HELP_AND_SUPPORT_SCREEN, const HelpAndSupportScreen()),
      _createRoute(AppRoutes.FAQ_SCREEN, const FaqScreen()),
      _createRoute(
          AppRoutes.PRIVACY_POLICY_SCREEN, const PrivacyPolicyScreen()),
      _createRoute(AppRoutes.TERMS_AND_CONDITION_SCREEN,
          const TermsAndConditionScreen()),
      GoRoute(
        path: AppRoutes.DISCOVER_MORE_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID';
          return _buildTransitionPage(
            context,
            state,
            DiscoverMoreScreen(id: id),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.VIEW_MORE_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final controller = extra['controller'] as MyNutritionDiaryController?;
          if (controller == null) {
            return _buildTransitionPage(
              context,
              state,
              const WarningDisplay(warningMessage: 'Controller not found'),
            );
          }

          return _buildTransitionPage(
            context,
            state,
            ViewMoreScreen(controller: controller),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.SINGLE_BLOG_BY_ID_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID'; // Retrieve the id
          return _buildTransitionPage(
            context,
            state,
            SingleBlogByIdScreen(id: id),
          );
        },
      ),
      _createRoute(AppRoutes.NOTIFICATION_SCREEN, NotificationScreen()),
      _createRoute(AppRoutes.ABOUT_APP_SCREEN, const AboutAppScreen()),
      _createRoute(
          AppRoutes.progressCategoriesScreen, const ProgressCategoriesScreen()),
      _createRoute(AppRoutes.TERMS_AND_CONDITION_SCREEN,
          const TermsAndConditionScreen()),

      _createRoute(AppRoutes.NOTIFICATION_SCREEN, NotificationScreen()),
      // -- Fitness
      _createRoute(
          AppRoutes.fitnessCategoriesScreen, const FitnessCategoriesScreen()),
      GoRoute(
        path: AppRoutes.fitnessCategoryScreen,
        pageBuilder: (context, state) {
          final id = state.extra as String;
          return _buildTransitionPage(
            context,
            state,
            FitnessCategoryScreen(id: id),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.introductionScreen,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final id = extra['id'] as String? ?? 'Unknown ID';
          final from = extra['from'] as String? ?? 'Unknown from';
          return _buildTransitionPage(
            context,
            state,
            IntroductionScreen(
              id: id,
              from: from,
            ),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.fitnessSessionsScreen,
        pageBuilder: (context, state) {
          final id = state.extra as String;
          return _buildTransitionPage(
            context,
            state,
            FitnessSessionsScreen(id: id),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.fitnessSessionScreen,
        pageBuilder: (context, state) {
          final id = state.extra as String;
          return _buildTransitionPage(
            context,
            state,
            FitnessSessionScreen(id: id),
          );
        },
      ),
      _createRoute(
          AppRoutes.progressCategoriesScreen, const ProgressCategoriesScreen()),
      _createRoute(
          AppRoutes.myNutritionDiaryScreen, const MyNutritionDiaryScreen()),
      _createRoute(AppRoutes.waterMonitorScreen, const WaterMonitorScreen()),
    ],
  );
  static GoRoute _createRoute(String path, Widget child) {
    return GoRoute(
      path: path,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, child),
    );
  }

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
