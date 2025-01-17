class AppConfig {
  static const String BASE_URL = "http://ec2-13-203-98-160.ap-south-1.compute.amazonaws.com/backend/public/";

  ///
  static const String getOtpUrl = "api/get_otp";
  static const String verifyOtpUrl = "api/login_with_otp";
  static const String userProfileUrl = "api/userprofile";
  static const String getChannelsDataUrl = "api/channels";
  static const String getGalleryDataUrl = "api/get_gallary";
  static const String addOrderDataUrl = "api/add_order";
  static const String logoutUrl = "api/logout";
  static const String getLanguageUrl = "api/showlanguage";
  static const String changeLanguageUrl = "api/changeLanguage";
  static const String getAvatarsUrl = "api/avatars";
  static const String setUserAvatarsUrl = "api/update_user_avatar";
}

/// role information
// 1 - Admin (for web only)
// 2 - Route Leader
// 3 - MIT participants
// 4 - Leadership
// 5 - Leadership TCCC (same as leadership but the only change is that a image uploaded by this role will be shown top and comments will be in english)
