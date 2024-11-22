import 'package:desa/features/fitness/models/fitness_categories_model.dart';
import 'package:desa/features/fitness/models/fitness_category_model.dart';
import 'package:desa/features/fitness/models/fitness_session_model.dart';
import 'package:desa/features/fitness/repositories/fitness_repository.dart';
import 'package:desa/utils/components/snackbar/app_snackbar.dart';
import 'package:desa/utils/constants/enum.dart';
import 'package:desa/utils/extensions/extensions.dart';
import 'package:desa/utils/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class FitnessController extends GetxController {
  static FitnessController get instance => Get.find();

  // -- Variables
  final _repo = FitnessRepository();
  final _categories = <FitnessCategories>[].obs;
  final _category = FitnessCategory.empty().obs;
  final _session = FitnessSession.empty().obs;
  final _isCategoriesLoading = false.obs;
  final _isCategoryLoading = false.obs;
  final _isSessionLoading = false.obs;

  // -- Getters
  List<FitnessCategories> get categories => _categories;
  FitnessCategory get category => _category.value;
  FitnessSession get session => _session.value;

  bool get isCategoriesLoading => _isCategoriesLoading.value;
  bool get isCategoryLoading => _isCategoryLoading.value;
  bool get isSessionLoading => _isSessionLoading.value;

  // -- Functions

  // Set Categories Loading
  void setCategoriesLoading(bool value) {
    _isCategoriesLoading.value = value;
  }

  // Set Category Loading
  void setCategoryLoading(bool value) {
    _isCategoryLoading.value = value;
  }

  // Set Session Loading
  void setSessionLoading(bool value) {
    _isSessionLoading.value = value;
  }

  // Set Categories
  void setCategories(List<FitnessCategories> categories) {
    _categories.assignAll(categories);
  }

  // Set Category
  void setCategory(FitnessCategory category) {
    _category.value = category;
  }

  // Set Session
  void setSession(FitnessSession session) {
    _session.value = session;
  }

  // -- Error Handler
  void onErrorHandler(Object? error, StackTrace stackTrace) {
    ("$error $stackTrace").log("Fitness Controller");
  }

  // -- API

  // Fetch Categories
  Future<void> fetchCategories(BuildContext context) async {
    try {
      // Navigate
      // context.push(AppRoutes.fitnessCategoriesScreen);

      // Start loading
      setCategoriesLoading(true);

      // Get data from API
      final response = await _repo.categories();

      // Parse response to model
      final categories = FitnessCategoriesModel.fromJson(response);

      // Set categories
      setCategories(categories.fitnessCategories ?? []);
    } catch (error, stackTrace) {
      if (context.mounted) {
        AppSnackBar.showSnackbar(
          context: context,
          title: "Oh Snap!",
          type: SnackbarType.error,
          message: error.toString(),
        );
      }
      onErrorHandler(error, stackTrace);
    } finally {
      // Stop loading
      setCategoriesLoading(false);
    }
  }

  // Fetch Category By Id
  Future<void> fetchCategory(BuildContext context, String id) async {
    try {
      // Navigate
      //   context.push(AppRoutes.fitnessCategoryScreen);

      // Start loading
      setCategoryLoading(true);

      // Get data from API
      final response = await _repo.category(id);

      // Parse response to model
      final category = FitnessCategory.fromJson(response);

      // Set category
      setCategory(category);
    } catch (error, stackTrace) {
      if (context.mounted) {
        AppSnackBar.showSnackbar(
          context: context,
          title: "Oh Snap!",
          type: SnackbarType.error,
          message: error.toString(),
        );
      }
      onErrorHandler(error, stackTrace);
    } finally {
      // Stop loading
      setCategoryLoading(false);
    }
  }

  // Fetch Session By Id
  Future<void> fetchSession(BuildContext context, String id) async {
    try {
      // Navigate
      //   context.push(AppRoutes.fitnessSessionScreen);

      // Start loading
      setSessionLoading(true);

      // Get data from API
      final response = await _repo.session(id);

      // Parse response to model
      final session = FitnessSession.fromJson(response);

      // Set session
      setSession(session);
    } catch (error, stackTrace) {
      if (context.mounted) {
        AppSnackBar.showSnackbar(
          context: context,
          title: "Oh Snap!",
          type: SnackbarType.error,
          message: error.toString(),
        );
      }
      onErrorHandler(error, stackTrace);
    } finally {
      // Stop loading
      setSessionLoading(false);
    }
  }
}


// class FitnessController extends GetxController {
//   // -- Variables
//   final _repo = FitnessRepository();
//   final _categories = <FitnessCategoriesModel>[].obs;
//   final _category = FitnessCategory.empty().obs;
//   final _session = FitnessSession.empty().obs;
//   final _isCategoriesLoading = false.obs;
//   final _isCategoryLoading = false.obs;
//   final _isSessionLoading = false.obs;

//   // -- Getters

//   // -- Functions
//   // -- Set Categories Loading
//   // -- Set Category Loading
//   // -- Set Session Loading

//   // -- Set Categories
//   // -- Set Category
//   // -- Set Session

//   void onErrorHandler(Object? error, StackTrace stackTrace) {
//     ("$error $stackTrace").log("Fitness Controller");
//   }

//   // -- API
//   // -- Fetch Categories
//   Future<void> fetchCategories(BuildContext context) async {
//     try {
//       // -- Navigate
//       context.push(AppRoutes.fitnessCategoriesScreen);
//       // -- start loading
//       // -- get the data from api
//       final response = await _repo.categories();

//       // -- parse the response to dart model
//       final categories = FitnessCategoriesModel.fromJson(response);

//       // -- set categories
//     } catch (error, stackTrace) {
//       if (context.mounted) {
//         AppSnackBar.showSnackbar(
//           context: context,
//           title: "Oh Snap!",
//           type: SnackbarType.error,
//           message: error.toString(),
//         );
//       }
//       onErrorHandler(error, stackTrace);
//     } finally {
//       // -- stop loading
//     }
//   }

//   // -- Fetch Category By Id
//   Future<void> fetchCategory(BuildContext context, String id) async {
//     try {
//       // -- Navigate
//       context.push(AppRoutes.fitnessCategoryScreen);
//       // -- start loading
//       // -- get the data from api
//       final response = await _repo.category(id);

//       // -- parse the response to dart model
//       final category = FitnessCategory.fromJson(response);

//       // -- set category
//     } catch (error, stackTrace) {
//       if (context.mounted) {
//         AppSnackBar.showSnackbar(
//           context: context,
//           title: "Oh Snap!",
//           type: SnackbarType.error,
//           message: error.toString(),
//         );
//       }
//       onErrorHandler(error, stackTrace);
//     } finally {
//       // -- stop loading
//     }
//   }

//   // -- Fetch Session By Id
//   Future<void> fetchSession(BuildContext context, String id) async {
//     try {
//       // -- Navigate
//       context.push(AppRoutes.fitnessSessionScreen);
//       // -- start loading
//       // -- get the data from api
//       final response = await _repo.session(id);

//       // -- parse the response to dart model
//       final session = FitnessSession.fromJson(response);

//       // -- set session
//     } catch (error, stackTrace) {
//       if (context.mounted) {
//         AppSnackBar.showSnackbar(
//           context: context,
//           title: "Oh Snap!",
//           type: SnackbarType.error,
//           message: error.toString(),
//         );
//       }
//       onErrorHandler(error, stackTrace);
//     } finally {
//       // -- stop loading
//     }
//   }
// }
