part of 'app_pages.dart';

// ignore_for_file: constant_identifier_names
abstract class Routes {
  Routes._();

  static const LOGIN_SCREEN = _Paths.LOGIN_SCREEN;
  static const SPLASH_SCREEN = _Paths.SPLASH_SCREEN;
  static const HOME_SCREEN = _Paths.HOME_SCREEN;

  static const USER_INFORMATION = _Paths.USER_INFORMATION;
  static const JOB_POST_SCREEN = _Paths.JOB_POST_SCREEN;
  static const ASSISTANCE_LIST_SCREEN = _Paths.ASSISTANCE_LIST_SCREEN;
  static const ASSISTANCE_PROFILE_SCREEN = _Paths.ASSISTANCE_PROFILE_SCREEN;
  static const USER_PROFILE = _Paths.USER_PROFILE;
  static const PROFILE_SETTINGS = _Paths.PROFILE_SETTINGS;
  static const NOTIFICATION_PREF_SCREEN = _Paths.NOTIFICATION_PREF_SCREEN;
  static const NEAR_BY_JOBS_SCREEN = _Paths.NEAR_BY_JOBS_SCREEN;
  static const REVIEW_RATING = _Paths.REVIEW_RATING;
  static const ADD_REVIEW = _Paths.ADD_REVIEW;
  static const JOB_REVIEW_SCREEN = _Paths.JOB_REVIEW_SCREEN;
  static const ADMIN_CHAT_SCREEN = _Paths.ADMIN_CHAT_SCREEN;
  static const HIRER_USER_ACTIVITY_SCREEN = _Paths.HIRER_USER_ACTIVITY_SCREEN;
  static const USER_CHAT_SCREEN = _Paths.USER_CHAT_SCREEN;
  static const CONTACT_US = _Paths.CONTACT_US;
  static const USER_CHAT_DETAILS_SCREEN = _Paths.USER_CHAT_DETAILS_SCREEN;
  static const ADD_SIMPLE_DIALOG = _Paths.ADD_SIMPLE_DIALOG;
  static const NOTIFICATION_SCREEN = _Paths.NOTIFICATION_SCREEN;
}

abstract class _Paths {
  _Paths._();

  static const LOGIN_SCREEN = '/login-screen';
  static const SPLASH_SCREEN = '/splash-screen';
  static const HOME_SCREEN = '/home-screen';

  static const USER_INFORMATION = '/user-information';
  static const JOB_POST_SCREEN = '/job-post-screen';
  static const ASSISTANCE_LIST_SCREEN = '/assistance-list-screen';
  static const ASSISTANCE_PROFILE_SCREEN = '/assistance-profile-screen';
  static const USER_PROFILE = '/user-profile';
  static const PROFILE_SETTINGS = '/profile-settings';
  static const NOTIFICATION_PREF_SCREEN = '/notification-pref-screen';
  static const NEAR_BY_JOBS_SCREEN = '/near-by-jobs-screen';
  static const REVIEW_RATING = '/review-rating';
  static const ADD_REVIEW = '/add-review';

  static const JOB_REVIEW_SCREEN = '/job-review-screen';
  static const ADMIN_CHAT_SCREEN = '/admin-chat-screen';
  static const HIRER_USER_ACTIVITY_SCREEN = '/hirer-user-activity-screen';
  static const USER_CHAT_SCREEN = '/user-chat-screen';
  static const CONTACT_US = '/contact-us';
  static const USER_CHAT_DETAILS_SCREEN = '/user-chat-details-screen';
  static const ADD_SIMPLE_DIALOG = '/add-simple-dialog';
  static const NOTIFICATION_SCREEN = '/notification_screen';
}
