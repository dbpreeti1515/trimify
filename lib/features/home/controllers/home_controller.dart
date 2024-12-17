import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/home/controllers/home_water_controller.dart';
import 'package:desa/features/home/controllers/quotes_controller.dart';
import 'package:desa/features/home/model/blog_categpry_lsit_model.dart';
import 'package:desa/features/home/model/dietSummeryModel.dart';
import 'package:desa/features/home/model/session_model.dart';
import 'package:desa/features/home/model/workOut_session_modal.dart';
import 'package:desa/features/home/repository/home_repository.dart';
import 'package:desa/features/progress/controllers/my_nutrition_diary_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();

  @override
  void onInit() {
    fetchBlogsCategoryList();
    fetchSessionData();
    super.onInit();
  }

  RxBool showSessionCard = true.obs;
  RxBool showBlogsCard = true.obs;

  final List<String> waterAmounts = [
    '150 ml',
    '250 ml',
    '350 ml',
    '450 ml',
    '600 ml',
    '1000 ml'
  ];

  // var workoutSessions = <WorkoutSession>[
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'Strength & Conditioning',
  //     time: '30 mins',
  //     kcal: '182 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'Cardio Blast',
  //     time: '45 mins',
  //     kcal: '300 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'Yoga Flow',
  //     time: '60 mins',
  //     kcal: '150 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'HIIT Workout',
  //     time: '20 mins',
  //     kcal: '250 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'HIIT Workout',
  //     time: '20 mins',
  //     kcal: '250 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'HIIT Workout',
  //     time: '20 mins',
  //     kcal: '250 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'HIIT Workout',
  //     time: '20 mins',
  //     kcal: '250 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'HIIT Workout',
  //     time: '20 mins',
  //     kcal: '250 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'HIIT Workout',
  //     time: '20 mins',
  //     kcal: '250 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'HIIT Workout',
  //     time: '20 mins',
  //     kcal: '250 kcal',
  //   ),
  //   WorkoutSession(
  //     iconPath: "assets/tempicons/Group.svg",
  //     title: 'HIIT Workout',
  //     time: '20 mins',
  //     kcal: '250 kcal',
  //   ),
  // ].obs;

  final List<Map<String, String>> infoCardData = [
    {
      'iconPath': 'assets/homePageIcons/nutritioninsights.svg',
      'title': 'Nutrition Insights',
      'description': 'Tips and insights for a balanced diet.',
    },
    {
      'iconPath': 'assets/homePageIcons/sleepsanctuary.svg',
      'title': 'Sleep Sanctuary',
      'description': 'Unlock the secrets to restful nights.',
    },
    {
      'iconPath': 'assets/homePageIcons/mindfulmoments.svg',
      'title': 'Mindful Moments',
      'description': 'Explore the power of meditation & mindfulness.',
    },
    {
      'iconPath': 'assets/homePageIcons/reciperevamp.svg',
      'title': 'Recipe Revamp',
      'description': 'Delicious dishes for every lifestyle.',
    },
  ];

  final List<DietSummary> dietSummaries = [
    DietSummary(
      title: "Calories:",
      mainContent: "250 kcal",
      subtitle: "2000 kcal",
      progress: 0.86,
    ),
    DietSummary(
      title: "Protein:",
      mainContent: "50 g",
      subtitle: "100 g",
      progress: 0.5,
    ),
    DietSummary(
      title: "Fats:",
      mainContent: "30 g",
      subtitle: "70 g",
      progress: 0.4,
    ),
    DietSummary(
      title: "Carbs:",
      mainContent: "300 g",
      subtitle: "500 g",
      progress: 0.6,
    ),
  ];

  var blogCategoryList = Rx<BlogCategoryListModel?>(null);
  var isLoading = false.obs;
  var isLoadingAnimation = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchBlogsCategoryList() async {
    blogCategoryList.value = null; // Reset FAQ data
    errorMessage.value = ''; // Reset error message
    try {
      isLoading.value = true;

      final ResponseType response = await HomeRepository().getBlogsList();
      if (response.isNotEmpty) {
        blogCategoryList.value = BlogCategoryListModel.fromJson(response);
      }
      isLoadingAnimation.value = false;
      isLoading.value = false;
    } catch (e) {
      isLoadingAnimation.value = false;
      isLoading.value = false;
      errorMessage.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  // session data call
  var sessionData = Rx<SessionModel?>(null);
  var isLoadingSession = false.obs;
  var errorMessageSession = ''.obs;

  Future<void> fetchSessionData() async {
    sessionData.value = null; // Reset FAQ data
    errorMessageSession.value = ''; // Reset error message
    try {
      isLoadingSession.value = true;

      final ResponseType response = await HomeRepository().getSessionData();
      if (response.isNotEmpty) {
        sessionData.value = SessionModel.fromJson(response);
      }

      isLoadingSession.value = false;
    } catch (e) {
      isLoadingSession.value = false;
      errorMessageSession.value = '${e.toString()}  Please try again later.';
      print('Error fetching FAQs: $e');
    }
  }

  var isExpanded = false.obs; // Observable to track expanded state

  var selectedIndex = (-1).obs;

  void updateSelectedIndex(int index) {
    if (index == selectedIndex.value) {
      selectedIndex.value = -1;
    } else {
      selectedIndex.value = index;
    }
  }

  RxBool viewLessForGridView = true.obs;

  Future refreshMethod(BuildContext context) async {
    isLoadingAnimation.value = true;
    showSessionCard.value = true;
    showBlogsCard.value = true;
    final qController = QuotesController.instance;
    final nController = Get.put(MyNutritionDiaryController());
    final wController = HomeWaterController.intance;
    await qController.fetchQuotes();
    isLoadingAnimation.value = false;
    nController.fetchTodayDietSummaryData();
    wController.fetchWaterGoal();
    fetchSessionData();
    fetchBlogsCategoryList();
  }
}
