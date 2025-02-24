class AppConfig {
  // static const String BASE_URL =
  //     "http://ec2-13-203-98-160.ap-south-1.compute.amazonaws.com/backend/public/";
  static const String BASE_URL =

      ///uat
      // "https://preprod.ko-mark.com/backend/public/";
      //
      ///live
      "https://ko-mark.com/backend/public/";

  ///
  static const String getOtpUrl = "api/get_otp";
  static const String verifyOtpUrl = "api/login_with_otp";
  static const String userProfileUrl = "api/userprofile";
  static const String getChannelsDataUrl = "api/channels";
  static const String getGalleryDataUrl = "api/executions";
  static const String addOrderDataUrl = "api/add_order";
  static const String logoutUrl = "api/logout";
  static const String onboardApi = "api/user_onboarding";
  static const String getTNCdataUrl = "api/getTNCdata";

  static const String getLanguageUrl = "api/showlanguage";
  static const String changeLanguageUrl = "api/changeLanguage";
  static const String getAvatarsUrl = "api/avatars";
  static const String setUserAvatarsUrl = "api/update_user_avatar";
  static const String getPostUrl = "api/getposts";
  static const String getPostDetailUrl = "api/getPostDetails";
  static const String getNotificationUrl = "api/notifications";
  static const String readUrl = "api/readNotification";

  static const String getConnectHubDetailUrl = "api/getConnectHubDetails";
  static const String writeCommentUrl = "api/create_comment";
  static const String getCommentUrl = "api/getPostComments";
  static const String getPostLikesUrl = "api/getpostlikes";
  static const String likePostUrl = "api/likepost";
  static const String disLikePostUrl = "api/dislikepost";
  static const String commentLikeUrl = "api/likeComment";
  static const String commentDisLikeUrl = "api/dislikeComment";
  static const String createPostUrl = "api/createPost";
  static const String editPostUrl = "api/editPost";
  static const String deleteCommentUrl = "api/deleteComment";
  static const String scoreBoardUrl = "api/scoreboard";
  static const String sharePostUrl = "api/sharepost";

  static const String getHomeImagesUrl = "api/getHomeImages";
  static const String ouUrl = "api/operational_units";
  static const String ouUrlList = "api/getOUList";

  static const String getCountriesByOU = "api/getcountryOUList";
  static const String getEmailOtp = "api/send_otp_to_verify_email";
  static const String verifyEmail = "api/verify_email";
  static const String registered = "api/user_registration";



  static const String hashtagUrl = "api/hashtags";

  static const String connectTypeUrl = "api/connect_hub_types";
  static const String connectHubUrl = "api/connect_hubs";
  static const String connectWithRlUrl = "api/connect_with_rl";
  static const String ouDashboardUrl = "api/getDataByOU";

  static const String getOrdersHistoryUrl = "api/getOrdersHistory?page=";
  static const String teamMembersUrl = "api/team_members";
  static const String deleteOrder = "api/deleteOrder";
  static const String getMilestonesByChannelUrl = "api/getMilestonesByChannel";
  static const String uploadImageAsPostURL = "api/uploadImageAsPost";
  static const String updateUserprofileUrl = "api/update_user_profile";
  static const String getEditChannelsDataUrl = "api/editOrder";
  static const String getDeletePost = "api/deletepost";
  static const String getReportPost = "api/reportpost";
  static const String getReportComment = "api/report_comment";

  static const String getDataByCountryUrl = "api/getDataByCountry";
  static const String getDataByThirdLevelUrl = "api/getDataByThirdLevel";
  static const String getDataByUnitUrl = "api/getDataByUnit";
  static const String getChangeDefaultOUUrl = "api/changeDefaultOU";


}

/// role information
// 1 - Admin (for web only)
// 2 - Route Leader
// 3 - MIT participants
// 4 - Leadership
// 5 - Leadership TCCC (same as leadership but the only change is that a image uploaded by this role will be shown top and comments will be in english)
