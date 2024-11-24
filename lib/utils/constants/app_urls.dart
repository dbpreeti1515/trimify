class AppUrls {
  static const String _baseUrl =
      "https://pragya.dbtechserver.online/desaconsulting";

  static Uri setUrls(String uri) {
    return Uri.parse("$_baseUrl$uri");
  }

  static String setBaseUrl(String uri) {
    return "$_baseUrl$uri";
  }

  // -- Auth
  static Uri auth = setUrls("/api/authenticate");
  static Uri login = setUrls("/api/login");
  static Uri forgotPassword = setUrls("/api/forgot-password");
  static Uri verifyOtp = setUrls("/api/auth/verify-otp");
  static Uri resetPassword = setUrls("/api/reset-password");
  static Uri logout = setUrls("/api/logout");
  static Uri changePassword = setUrls("/api/change-password");

  // -- Home
  static Uri getBanners = setUrls("/api/get-banners");
  static Uri getDashboardData = setUrls("/api/get-dashboard-data");

  // -- Fitness
  static Uri fitnessCategories = setUrls("/api/fitzone-categories");
  static Uri fitnessCategory = setUrls("/api/fitzone-category-details");
  static Uri fitnessSessions = setUrls("/api/fitzone-sessions");
  static Uri fitnessSession = setUrls("/api/fitzone-session-details");

  // -- Introduction
  static Uri introduction = setUrls("/api/fitzone-introduction");
}
