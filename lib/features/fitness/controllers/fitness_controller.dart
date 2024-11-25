import 'package:desa/data/datasources/remote/api_call_handler.dart';
import 'package:desa/features/fitness/models/fitness_categories_model.dart';
import 'package:desa/features/fitness/models/fitness_category_model.dart';
import 'package:desa/features/fitness/models/fitness_session_model.dart';
import 'package:desa/features/fitness/models/fitness_sessions_model.dart';
import 'package:desa/features/fitness/repositories/fitness_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class FitnessController extends GetxController {
  static FitnessController get instance => Get.find();

  // -- Variables
  final apiCallHandler = ApiCallHandler();
  final _repo = FitnessRepository();

  final _categories = <FitnessCategories>[].obs;
  final _category = FitnessCategory.empty().obs;
  final _sessions = FitnessSessions().obs;
  final _session = FitnessSession.empty().obs;

  final _isCategoriesLoading = false.obs;
  final _isCategoryLoading = false.obs;
  final _isSessionsLoading = false.obs;
  final _isSessionLoading = false.obs;

  final _categoriesErrorMessage = "".obs;
  final _categoryErrorMessage = "".obs;
  final _sessionsErrorMessage = "".obs;
  final _sessionErrorMessage = "".obs;

  // -- Getters
  List<FitnessCategories> get categories => _categories;
  FitnessCategory get category => _category.value;
  FitnessSessions get sessions => _sessions.value;
  FitnessSession get session => _session.value;

  String get categoriesErrorMesssage => _categoriesErrorMessage.value;
  String get categoryErrorMesssage => _categoryErrorMessage.value;
  String get sessionsErrorMesssage => _sessionsErrorMessage.value;
  String get sessionErrorMesssage => _sessionErrorMessage.value;

  bool get isCategoriesLoading => _isCategoriesLoading.value;
  bool get isCategoryLoading => _isCategoryLoading.value;
  bool get isSessionsLoading => _isSessionsLoading.value;
  bool get isSessionLoading => _isSessionLoading.value;

  // -- Reset Methods
  void resetCategories() {
    _categories.clear();
    _categoriesErrorMessage.value = "";
  }

  void resetCategory() {
    _category.value = FitnessCategory.empty();
    _categoryErrorMessage.value = "";
  }

  void resetSessions() {
    _sessions.value = FitnessSessions();
    _sessionsErrorMessage.value = "";
  }

  void resetSession() {
    _session.value = FitnessSession.empty();
    _sessionErrorMessage.value = "";
  }

  // -- Set Methods
  void setCategories(Map<String, dynamic> result) {
    final categories = FitnessCategoriesModel.fromJson(result);
    _categories.assignAll(categories.fitnessCategories ?? []);
  }

  void setCategory(Map<String, dynamic> data) {
    final category = FitnessCategory.fromJson(data['data']);
    _category.value = category;
  }

  void setSessions(Map<String, dynamic> data) {
    final sessions = FitnessSessions.fromJson(data['data']);
    _sessions.value = sessions;
  }

  void setSession(Map<String, dynamic> data) {
    final session = FitnessSession.fromJson(data['data']);
    _session.value = session;
  }

  // -- API Calls
  Future<void> fetchCategories(BuildContext context) async {
    resetCategories();
    await apiCallHandler.apiHandler(
      context: context,
      apiCall: () => _repo.categories(),
      onSuccess: (result) => setCategories(result),
      errorMessage: _categoriesErrorMessage,
      isLoading: _isCategoriesLoading,
    );
  }

  Future<void> fetchCategory(BuildContext context, String id) async {
    if (id.isEmpty) {
      _categoryErrorMessage.value = "Invalid Category ID.";
      return;
    }
    resetCategory();
    await apiCallHandler.apiHandler(
      context: context,
      apiCall: () => _repo.category(id),
      onSuccess: (result) => setCategory(result),
      errorMessage: _categoryErrorMessage,
      isLoading: _isCategoryLoading,
    );
  }

  Future<void> fetchSessions(BuildContext context, String id) async {
    if (id.isEmpty) {
      _sessionsErrorMessage.value = "Invalid Sessions ID.";
      return;
    }
    resetSessions();
    await apiCallHandler.apiHandler(
      context: context,
      apiCall: () => _repo.sessions(id),
      onSuccess: (result) => setSessions(result),
      errorMessage: _sessionsErrorMessage,
      isLoading: _isSessionsLoading,
    );
  }

  Future<void> fetchSession(BuildContext context, String id) async {
    if (id.isEmpty) {
      _sessionErrorMessage.value = "Invalid Session ID.";
      return;
    }
    resetSession();
    await apiCallHandler.apiHandler(
      context: context,
      apiCall: () => _repo.session(id),
      onSuccess: (result) => setSession(result),
      errorMessage: _sessionErrorMessage,
      isLoading: _isSessionLoading,
    );
  }
}

// class FitnessController extends GetxController {
//   static FitnessController get instance => Get.find();

//   // -- Variables
//   final apiCallHandler = ApiCallHandler(); // Singleton instance
//   final _repo = FitnessRepository();
//   final _categories = <FitnessCategories>[].obs;
//   final _category = FitnessCategory.empty().obs;
//   final _sessions = FitnessSessions().obs;
//   final _session = FitnessSession.empty().obs;

//   final _isCategoriesLoading = false.obs;
//   final _isCategoryLoading = false.obs;
//   final _isSessionsLoading = false.obs;
//   final _isSessionLoading = false.obs;

//   final _categoriesErrorMessage = "".obs;
//   final _categoryErrorMessage = "".obs;
//   final _sessionsErrorMessage = "".obs;
//   final _sessionErrorMessage = "".obs;

//   // -- Getters
//   List<FitnessCategories> get categories => _categories;
//   FitnessCategory get category => _category.value;
//   FitnessSessions get sessions => _sessions.value;
//   FitnessSession get session => _session.value;

//   String get categoriesErrorMesssage => _categoriesErrorMessage.value;
//   String get categoryErrorMesssage => _categoryErrorMessage.value;
//   String get sessionsErrorMesssage => _sessionsErrorMessage.value;
//   String get sessionErrorMesssage => _sessionErrorMessage.value;

//   bool get isCategoriesLoading => _isCategoriesLoading.value;
//   bool get isCategoryLoading => _isCategoryLoading.value;
//   bool get isSessionsLoading => _isSessionsLoading.value;
//   bool get isSessionLoading => _isSessionLoading.value;

//   // -- Functions

//   // Set Categories Loading
//   void setCategoriesLoading(bool value) {
//     _isCategoriesLoading.value = value;
//   }

//   // Set Category Loading
//   void setCategoryLoading(bool value) {
//     _isCategoryLoading.value = value;
//   }

//   // Set Session Loading
//   void setSessionLoading(bool value) {
//     _isSessionLoading.value = value;
//   }

//   // Set Categories
//   void setCategories(Map<String, dynamic> result) {
//     final categories = FitnessCategoriesModel.fromJson(result);
//     _categories.assignAll(categories.fitnessCategories ?? []);
//   }

//   // Set Category
//   void setCategory(Map<String, dynamic> data) {
//     final category = FitnessCategory.fromJson(data['data']);
//     _category.value = category;
//   }

//   // Set Sessions
//   void setSessions(Map<String, dynamic> data) {
//     final sessions = FitnessSessions.fromJson(data['data']);
//     _sessions.value = sessions;
//   }

//   // Set Session
//   void setSession(Map<String, dynamic> data) {
//     final session = FitnessSession.fromJson(data['data']);
//     _session.value = session;
//   }

//   // -- Error Handler
//   void onErrorHandler(Object? error, StackTrace stackTrace) {
//     ("$error $stackTrace").log("Fitness Controller");
//   }

//   // -- API
//   // Fetch Categories
//   Future<void> fetchCategories(BuildContext context) async {
//     await apiCallHandler.apiHandler(
//       context: context,
//       apiCall: () => _repo.categories(),
//       onSuccess: (result) => setCategories(result),
//       errorMessage: _categoriesErrorMessage,
//       isLoading: _isCategoriesLoading,
//     );

//     //  try {
//     // Navigate
//     // context.push(AppRoutes.fitnessCategoriesScreen);

//     // // Start loading
//     // setCategoriesLoading(true);

//     // // Get data from API
//     // final response = await _repo.categories();

//     // // Parse response to model
//     // final categories = FitnessCategoriesModel.fromJson(response);

//     // // Set categories
//     // setCategories(categories.fitnessCategories ?? []);
//     // } catch (error, stackTrace) {
//     //   if (context.mounted) {
//     //     AppSnackBar.showSnackbar(
//     //       context: context,
//     //       title: "Oh Snap!",
//     //       type: SnackbarType.error,
//     //       message: error.toString(),
//     //     );
//     //   }
//     //   onErrorHandler(error, stackTrace);
//     // } finally {
//     //   // Stop loading
//     //   setCategoriesLoading(false);
//     // }
//   }

//   // Fetch Category By Id
//   Future<void> fetchCategory(BuildContext context, String id) async {
//     await apiCallHandler.apiHandler(
//       context: context,
//       apiCall: () => _repo.category(id),
//       onSuccess: (result) => setCategory(result),
//       errorMessage: _categoryErrorMessage,
//       isLoading: _isCategoryLoading,
//     );
//     //   try {
//     //     // Navigate
//     //     //   context.push(AppRoutes.fitnessCategoryScreen);

//     //     // Start loading
//     //     setCategoryLoading(true);

//     //     // Get data from API
//     //     final response = await _repo.category(id);

//     //     // Parse response to model
//     //     final category = FitnessCategory.fromJson(response['data']);

//     //     // Set category
//     //     setCategory(category);
//     //     print(category.categoryHeading);
//     //   } catch (error, stackTrace) {
//     //     if (context.mounted) {
//     //       AppSnackBar.showSnackbar(
//     //         context: context,
//     //         title: "Oh Snap!",
//     //         type: SnackbarType.error,
//     //         message: error.toString(),
//     //       );
//     //     }
//     //     onErrorHandler(error, stackTrace);
//     //   } finally {
//     //     // Stop loading
//     //     setCategoryLoading(false);
//     //   }
//   }

//   Future<void> fetchSessions(BuildContext context, String id) async {
//     await apiCallHandler.apiHandler(
//       context: context,
//       apiCall: () => _repo.sessions(id),
//       onSuccess: (result) => setSessions(result),
//       errorMessage: _sessionsErrorMessage,
//       isLoading: _isCategoriesLoading,
//     );
//   }

//   // Fetch Session By Id
//   Future<void> fetchSession(BuildContext context, String id) async {
//     await apiCallHandler.apiHandler(
//       context: context,
//       apiCall: () => _repo.session(id),
//       onSuccess: (result) => setSession(result),
//       errorMessage: _sessionErrorMessage,
//       isLoading: _isSessionLoading,
//     );
//     //   try {
//     //     // Navigate
//     //     //   context.push(AppRoutes.fitnessSessionScreen);

//     //     // Start loading
//     //     setSessionLoading(true);

//     //     // Get data from API
//     //     final response = await _repo.session(id);

//     //     // Parse response to model
//     //     final session = FitnessSession.fromJson(response);

//     //     // Set session
//     //     setSession(session);
//     //   } catch (error, stackTrace) {
//     //     if (context.mounted) {
//     //       AppSnackBar.showSnackbar(
//     //         context: context,
//     //         title: "Oh Snap!",
//     //         type: SnackbarType.error,
//     //         message: error.toString(),
//     //       );
//     //     }
//     //     onErrorHandler(error, stackTrace);
//     //   } finally {
//     //     // Stop loading
//     //     setSessionLoading(false);
//     //   }
//   }
// }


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
