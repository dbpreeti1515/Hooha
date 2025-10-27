class AppUrls {
// static const String baseUrl = "https://hooha-dating-app-x93ea.ondigitalocean.app";
//  static const String baseUrl = "https://backend.hooha-social.com";
  static const String baseUrl = "https://api.hooha-social.com";
  
  static Uri setUrls(String uri) {
    return Uri.parse("$baseUrl$uri");
  }

  // -- App Status For deployment --
  static Uri getAppStatus = setUrls("/api/app-status");

  // -- Auth --
  // static Uri auth = setUrls("/api/authenticate");
  static Uri login = setUrls("/api/auth/login");
  static Uri signup = setUrls("/api/auth/signup");
  static Uri forgotPassword = setUrls("/api/auth/forgot-password");
  static Uri verifyOtp = setUrls("/api/auth/verify-otp");
  static Uri verifyForgetOtp = setUrls("/api/auth/verify-reset-otp");
  static Uri resetPassword = setUrls("/api/auth/reset-password");
  static Uri socialLogin = setUrls("/api/auth/social-login");

  static Uri dobApi = setUrls("/api/profile/add-dob");
  static Uri createProfile = setUrls("/api/profile/create-profile");
  static Uri getSubscriptionPlans = setUrls("/api/plan/all-plans");

  // for verrif
  static Uri createVerrifSession = setUrls("/api/auth/veriff/create-session");
  static Uri getVerifyStatus = setUrls("/api/auth/veriff/create-session");

  // for payment
  static Uri createPaymentIntent = setUrls("/api/stripe/create-payment-intent");
  static Uri applyCoupon = setUrls("/api/stripe/apply-coupon");
  static Uri paymentStatus = setUrls("/api/stripe/payment-status");
  static Uri purchasePlan = setUrls("/api/profile/purchase-plan");
  static Uri verifyPurchasePlanGoogle = setUrls("/api/google/verifyPurchase");
  static Uri verifyPurchasePlanIOS = setUrls("/api/ios/verifyPurchase");

  // ---
  static Uri getUser = setUrls("/api/profile/get-profile");
  static Uri getUserById = setUrls("/api/match/profile-details");

  static Uri getmatchedProfile = setUrls("/api/match/matching-profiles");
  // like api
  static Uri likeApi = setUrls("/api/match/like-button");
  // dislike api
  static Uri dislikeApi = setUrls("/api/match/dislike");

  //dummy
  static Uri changePassword = setUrls("/api/driver/profile/change-password");
  static Uri refreshToken = setUrls("/api/refresh-token");

  // Like flow
  static Uri getLikedByProfiles = setUrls("/api/likes/user-likes");
  static Uri getFriend = setUrls("/api/likes/friends-finder");

  // -- Chat --
  static Uri getAllMessages = setUrls("/api/chat/all-messages/");
  static Uri getMatches = setUrls("/api/chat/");
  static Uri getAllGift = setUrls("/api/gift/all-gifts");
  static Uri buyGift = setUrls("/api/gift/purchase-gift");
  static Uri blockUser = setUrls("/api/profile/block-user");
  static Uri unblockUser = setUrls("/api/profile/unblock-user");
  static Uri reportUser = setUrls("/api/profile/report-user");
  static Uri randomGift = setUrls("/api/gift/random-gift");

  // call logs
  static Uri startCall = setUrls("/api/call/call-start");
  static Uri endCall = setUrls("/api/call/call-end/");
  static Uri callLogs = setUrls("/api/call/call-logs");

  // horoscope screen
  static Uri getHoroScopes = setUrls("/api/horoscope");

  // profile screens
  static Uri getProfileSetting = setUrls("/api/profile/profile-settings");
  static Uri updateUserName = setUrls("/api/profile/update-name");
  static Uri updateUserBio = setUrls("/api/profile/update-bio");
  static Uri updateUserJob = setUrls("/api/profile/update-job");
  static Uri updateUserEducation = setUrls("/api/profile/update-education");
  static Uri updateHobbies = setUrls("/api/profile/update-hobbies");
  static Uri updatePreferences = setUrls("/api/profile/update-preferences");
  static Uri updateProfileImages = setUrls("/api/profile/update-images");
  static Uri deleteImages = setUrls("/api/profile/delete-image");

  // boost profile
  static Uri boostProfile = setUrls("/api/profile/purchase-boost");

  static Uri logout = setUrls("/api/profile/logout");
  static Uri deleteAccount = setUrls("/api/auth/delete-account");

  static Uri getNotification = setUrls("/api/notification");

  static Uri notificationSetting = setUrls("/api/notification/get-settings");
  static Uri updateNotificationSetting =
      setUrls("/api/notification/update-settings");
  static Uri getPrivacyPolicy = setUrls("/api/page/privacy-policy");
}
