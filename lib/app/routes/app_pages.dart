import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/add_review_screen/bindings/add_review_binding.dart';
import 'package:nas_iii/app/modules/hirer/add_review_screen/views/add_review_view.dart';
import 'package:nas_iii/app/modules/hirer/notification_screen/bindings/notification_screen_binding.dart';
import 'package:nas_iii/app/modules/hirer/notification_screen/views/notification_screen_view.dart';
import 'package:nas_iii/app/modules/user/user_chat_details_screen/bindings/user_chat_details_screen_binding.dart';
import 'package:nas_iii/app/modules/user/user_chat_details_screen/views/user_chat_details_screen_view.dart';

import '../modules/admin_chat_screen/bindings/admin_chat_screen_binding.dart';
import '../modules/admin_chat_screen/views/admin_chat_screen_view.dart';
import '../modules/contact_us/bindings/contact_us_binding.dart';
import '../modules/contact_us/views/contact_us_view.dart';

import '../modules/hirer/assistance_list_screen/bindings/assistance_list_screen_binding.dart';
import '../modules/hirer/assistance_list_screen/views/assistance_list_screen_view.dart';
import '../modules/hirer/assistance_profile_screen/bindings/assistance_profile_screen_binding.dart';
import '../modules/hirer/assistance_profile_screen/views/assistance_profile_screen_view.dart';
import '../modules/hirer/hirer_profile/bindings/hirer_profile_binding.dart';
import '../modules/hirer/hirer_profile/views/hirer_profile_view.dart';
import '../modules/hirer/hirer_user_activity_screen/bindings/hirer_user_activity_screen_binding.dart';
import '../modules/hirer/hirer_user_activity_screen/views/hirer_user_activity_screen_view.dart';
import '../modules/hirer/home_screen/bindings/home_screen_binding.dart';
import '../modules/hirer/home_screen/views/home_screen_view.dart';
import '../modules/hirer/job_post_screen/bindings/job_post_screen_binding.dart';
import '../modules/hirer/job_post_screen/views/job_post_screen_view.dart';
import '../modules/hirer/login_screen/bindings/login_screen_binding.dart';
import '../modules/hirer/login_screen/views/login_screen_view.dart';
import '../modules/hirer/notification_pref_screen/bindings/notification_pref_screen_binding.dart';
import '../modules/hirer/notification_pref_screen/views/notification_pref_screen_view.dart';
import '../modules/hirer/onboarding_profile/bindings/onboarding_profile_binding.dart';
import '../modules/hirer/onboarding_profile/views/onboarding_profile_view.dart';
import '../modules/hirer/profile_settings/bindings/profile_settings_binding.dart';
import '../modules/hirer/profile_settings/views/profile_settings_view.dart';
import '../modules/hirer/review_rating/bindings/review_rating_binding.dart';
import '../modules/hirer/review_rating/views/review_rating_view.dart';
import '../modules/hirer/splash_screen/bindings/splash_screen_binding.dart';
import '../modules/hirer/splash_screen/views/splash_screen_view.dart';
import '../modules/user/job_review_screen/bindings/job_review_screen_binding.dart';
import '../modules/user/job_review_screen/views/job_review_screen_view.dart';
import '../modules/user/near_by_jobs_screen/bindings/near_by_jobs_screen_binding.dart';
import '../modules/user/near_by_jobs_screen/views/near_by_jobs_screen_view.dart';
import '../modules/user/user_chat_screen/bindings/user_chat_screen_binding.dart';
import '../modules/user/user_chat_screen/views/user_chat_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN_SCREEN,
      page: () => const LoginScreenView(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.HOME_SCREEN,
      page: () => const HomeScreenView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.USER_INFORMATION,
      page: () => const OnboardingProfileView(),
      binding: OnboardingProfileBinding(),
    ),
    GetPage(
      name: _Paths.JOB_POST_SCREEN,
      page: () => const JobPostScreenView(),
      binding: JobPostScreenBinding(),
    ),
    GetPage(
      name: _Paths.ASSISTANCE_LIST_SCREEN,
      page: () => const AssistanceListScreenView(),
      binding: AssistanceListScreenBinding(),
    ),
    GetPage(
      name: _Paths.ASSISTANCE_PROFILE_SCREEN,
      page: () => const AssistanceProfileScreenView(),
      binding: AssistanceProfileScreenBinding(),
    ),
    GetPage(
      name: _Paths.USER_PROFILE,
      page: () => const HirerProfileView(),
      binding: HirerProfileBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_SETTINGS,
      page: () => const ProfileSettingsView(),
      binding: ProfileSettingsBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION_PREF_SCREEN,
      page: () => const NotificationPrefScreenView(),
      binding: NotificationPrefScreenBinding(),
    ),
    GetPage(
      name: _Paths.NEAR_BY_JOBS_SCREEN,
      page: () => NearByJobsScreenView(),
      binding: NearByJobsScreenBinding(),
    ),
    GetPage(
      name: _Paths.REVIEW_RATING,
      page: () => const ReviewRatingView(),
      binding: ReviewRatingBinding(),
    ),
    GetPage(
      name: _Paths.ADD_REVIEW,
      page: () => const AddReviewView(),
      binding: AddReviewBinding(),
    ),
    GetPage(
      name: _Paths.JOB_REVIEW_SCREEN,
      page: () => const JobReviewScreenView(),
      binding: JobReviewScreenBinding(),
    ),
    GetPage(
      name: _Paths.ADMIN_CHAT_SCREEN,
      page: () => const AdminChatScreenView(),
      binding: AdminChatScreenBinding(),
    ),
    GetPage(
      name: _Paths.HIRER_USER_ACTIVITY_SCREEN,
      page: () => const HirerUserActivityScreenView(),
      binding: HirerUserActivityScreenBinding(),
    ),
    GetPage(
      name: _Paths.USER_CHAT_SCREEN,
      page: () => const UserChatScreenView(),
      binding: UserChatScreenBinding(),
    ),
    GetPage(name: _Paths.CONTACT_US, page: () => ContactUsView(), binding: ContactUsBinding()),

    GetPage(
      name: _Paths.USER_CHAT_DETAILS_SCREEN,
      page: () => const UserChatDetailsScreenView(),
      binding: UserChatDetailsScreenBinding(),
    ),

    GetPage(
      name: _Paths.NOTIFICATION_SCREEN,
      page: () => NotificationScreenView(),
      binding: NotificationScreenBinding(),
    ),
  ];
}
