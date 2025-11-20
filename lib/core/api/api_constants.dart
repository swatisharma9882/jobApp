class ApiConstants {
  ApiConstants._();

  /// Base API URL
  // static const String baseUrl = 'http://mobileappindia.com:8082/';
  static const String baseUrl = 'http://34.131.104.9:8082/';
  static const String socketUrl = 'http://34.131.104.9:8082/';

  /// Common headers (e.g., for Dio)
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  ///Google login client id
  static const String googleLogin =
      "745975364943-suiigjasfnt8ar0beqv61boafnh3012g.apps.googleusercontent.com";

  static const String privacyUrl = "https://www.letsnas.com/privacy-notice";
  static const String homePage = "";

  ///auth flow endpoints
  static const String login = "api/v1/user/login";
  static const String signUp = "api/v1/user/signup";
  static const String updateProfile = "api/v1/user/update-profile";
  static const String forgetPassword = "api/v1/user/reset-password";
  static const String verifyOtp = "api/v1/user/verify-otp";
  static const String verifyOtpForgetPassword = "api/v1/user/verify-forget-password";
  static const String resetPassword = "api/v1/user/set-reset-password";
  static const String setPassword = "api/v1/user/set-password";
  static const String updateLocation = "api/v1/user/update-loaction";
  static const String resendOtp = "api/v1/user/resend-otp";

  ///Job Create Hirer endpoints
  static const String createJob = "api/v1/hirer/create-job";
  static const String deleteAccount = "api/v1/user/delete-account";
  static const String profileInformation = "api/v1/user/get-profile";

  ///Job picker User endpoints
  static const String getAllJob = "api/v1/user/get-all-job";
  static const String getJobDetails = "api/v1/user/get-job-by-id";
  static const String getProfileDetails = "api/v1/user/get-profile-by-id";
  static const String acceptJob = "api/v1/user/accept-job";

  ///Admin chat endpoints
  static const String getChatBox = "api/v1/user/get-chat-box";
  static const String addMessage = "api/v1/admin/add-message";
  static const String getChatById = "/api/v1/admin/get-chat-by-id";

  ///Activity endpoints
  static const String getHirerActivity = "api/v1/hirer/all-activies";
  static const String getUserActivity = "api/v1/user/all-activies";
  static const String markDoneJob = "api/v1/user/mark-complete";
  static const String deleteJob = "api/v1/user/delete-completed-jobs";
  static const String deleteHirerJob = "api/v1/hirer/delete-completed-jobs";
  static const String withdrawJob = "api/v1/user/Withdraw-applied-job";
  static const String deleteNewJob = "api/v1/hirer/delete-new-job";

  ///Select assistance list endpoints
  static const String getDropDown = "api/v1/hirer/get-jobs";
  static const String getAppliedAssistanceList = "api/v1/hirer/get-job-accept";
  static const String selectAssistance = "api/v1/hirer/select-assistent";
  static const String selectedUserProfile = "/api/v1/hirer/get-user-by-id";

  ///User chat list
  static const String getAllChatBox = "api/v1/message/getchatbox";
  static const String getUserAllChatHistory = "api/v1/message/getchat";
  static const String sendUserMessage = "api/v1/message/chatprocess";

  ///Review and Rating module
  static const String addUserReview = "api/v1/user/add-review";
  static const String addHirerReview = "api/v1/hirer/add-review";
  static const String getUnreviewedJobs = "api/v1/user/get-unreviewed-jobs";
  static const String getReviewedJobs = "api/v1/user/get-reviewed-jobs";
  static const String unblockUser = "api/v1/message/unblockuser";
  static const String blockUser = "api/v1/message/blockuser";
  static const String deleteChatHistory = "api/v1/message/chatdelete";

  ///Notification endpoints
  static const String getAllNotifications = "api/v1/user/notifiaction-history";
  static const String manageNotification = "api/v1/user/manage-notification";
}
