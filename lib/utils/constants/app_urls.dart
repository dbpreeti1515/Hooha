class AppUrls {
  static const String _baseUrl = "https://hooha-dating-app-x93ea.ondigitalocean.app";

  static Uri setUrls(String uri) {return Uri.parse("$_baseUrl$uri");}

  // -- Auth
  // static Uri auth = setUrls("/api/authenticate");
  static Uri login = setUrls("/api/auth/login");
  static Uri signup = setUrls("/api/auth/signup");
  static Uri forgotPassword = setUrls("/api/auth/forgot-password");

  
  static Uri verifyOtp = setUrls("/api/driver/request-otp");
  static Uri resetPassword = setUrls("/api/reset-password");
  static Uri logout = setUrls("/api/driver/profile/logout");
  static Uri changePassword = setUrls("/api/driver/profile/change-password");
  static Uri refreshToken = setUrls("/api/refresh-token");




}
