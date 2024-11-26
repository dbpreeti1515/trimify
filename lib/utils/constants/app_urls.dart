class AppUrls {
  static const String _baseUrl = "https://pragya.dbtechserver.online/desaconsulting/";

  static Uri setUrls(String uri) {
    return Uri.parse("$_baseUrl$uri");
  }

  // -- Auth
  static Uri auth = setUrls("/api/auth/verify-user");
  static Uri login = setUrls("/api/auth/login");
  static Uri register = setUrls("/api/auth/register");
  static Uri forgotPassword = setUrls("/api/auth/forgot-password");
  static Uri verifyOtp = setUrls("/api/auth/verify-otp");
  static Uri resetPassword = setUrls("/api/auth/reset-password");
  static Uri logout = setUrls("/api/auth/logout");

  // -- Home
  static Uri getBanners = setUrls("api/get-banners");
  static Uri getDashboardData = setUrls("api/get-dashboard-data");
  static Uri getBlogCategory = setUrls("api/blog-categories");
  static Uri getBlogCategoryListByID = setUrls("api/blog/");
  static Uri getSingleBlogById = setUrls("api/single-blog/");
  static Uri getSessionData = setUrls("api/fitzone-sessions-dashboard");


//nutrition
  static Uri getNutationAllPrograms = setUrls("api/programs");
  static Uri getNutritionProgram = setUrls("api/program-details/");
  static Uri getApproveFood = setUrls("api/approved-foods/");
  static Uri getNonApproveFood = setUrls("api/non-approved-foods/");
  static Uri getDietMealPlanData = setUrls("api/diet-plan-weeks/");
  static Uri getWeakDietMealData = setUrls("api/diet-plan-days/");
  static Uri getFoodListPlanData = setUrls("api/diet-plan-meals/");
  static Uri searchMealFromNutration = setUrls("api/meal_search");




  //Profile
  static Uri getFAQ = setUrls("api/faqs");
  static Uri getPages = setUrls("api/pages");






}
