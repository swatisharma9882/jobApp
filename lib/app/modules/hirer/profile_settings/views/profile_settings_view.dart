import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/app/modules/hirer/home_screen/controllers/home_screen_controller.dart';
import 'package:nas_iii/app/modules/hirer/profile_settings/controllers/profile_settings_controller.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/langauge_selector.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen_controller.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/common_top_sheet.dart';

class ProfileSettingsView extends GetView<ProfileSettingsController> {
  const ProfileSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,

      backgroundColor: AppColors.primary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Obx(() {
            return Align(
              alignment: Alignment.topCenter,
              child: AssistanceHeader(
                isDrawer: true,
                greeting: controller.name.value,
                onDrawerTap: () {
                  TopSheet.show(
                    context: context,
                    height: SizeConfig.getHeight(328),
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                    child: GetBuilder<AppDrawerTopScreenController>(
                      init: AppDrawerTopScreenController(),
                      builder: (_) => const AppDrawerTopScreen(),
                    ),
                  ).then((_) {
                    controller.setStatusBarTheme();
                  });
                },
              ),
            );
          }),

          /// Profile card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: SizeConfig.getHeight(686),
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                SizeConfig.getWidth(24),
                SizeConfig.getHeight(4),
                SizeConfig.getWidth(24),
                SizeConfig.getHeight(24),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(SizeConfig.getWidth(20)),
                  topRight: Radius.circular(SizeConfig.getWidth(20)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.darkGrey.withOpacity(0.2),
                    blurRadius: 14,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: SizeConfig.getWidth(0),
                    right: SizeConfig.getWidth(0),
                    // top: SizeConfig.getHeight(80),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: SizeConfig.screenWidth > 800
                            ? SizeConfig.getHeight(120)
                            : SizeConfig.getHeight(95),
                      ),
                      _infoTile(
                        context,
                        label: S.of(context).myProfile,
                        customColor: AppColors.darkGrey,
                        icon: Assets.svgs.myProfileIcon,
                        callback: () {
                          Get.toNamed(Routes.USER_PROFILE)?.then((_) {
                            Get.find<HomeScreenController>().getDataFromStorage();
                            controller.getDataFromStorage();
                          });
                        },
                      ),
                      _infoTile(
                        context,
                        label: S.of(context).activity,
                        customColor: AppColors.darkGrey,
                        icon: Assets.svgs.activityIcon,
                        callback: () {
                          Get.toNamed(Routes.HIRER_USER_ACTIVITY_SCREEN);
                        },
                      ),
                      _infoTile(
                        context,
                        label: S.of(context).reviewRating,
                        customColor: AppColors.darkGrey,
                        icon: Assets.svgs.reviewRatingIcon,
                        callback: () {
                          Get.toNamed(Routes.REVIEW_RATING)?.then((_) {
                            Get.find<HomeScreenController>().getDataFromStorage();
                            controller.getDataFromStorage();
                          });
                        },
                      ),
                      _infoTile(
                        context,
                        label: S.of(context).changeLanguage,
                        customColor: AppColors.darkGrey,
                        icon: Assets.svgs.langIcon,
                        callback: () {
                          LanguageSelector.show();
                        },
                      ),
                      _infoTile(
                        context,
                        label: S.of(context).notification,
                        customColor: AppColors.darkGrey,
                        icon: Assets.svgs.notificationIcon,
                        callback: () {
                          Get.toNamed(Routes.NOTIFICATION_PREF_SCREEN);
                        },
                      ),
                      _infoTile(
                        context,
                        customColor: AppColors.darkGrey,
                        label: S.of(context).contactUs,
                        icon: Assets.svgs.contactUs,
                        callback: () {
                          Get.toNamed(Routes.CONTACT_US);
                        },
                      ),
                      _infoTile(
                        context,
                        isForwardIcon: false,
                        label: S.of(context).logOut,
                        customColor: AppColors.darkGrey,
                        icon: Assets.svgs.logOutIcon,
                        callback: () => controller.onLogoutDialog(context),
                      ),
                      _infoTile(
                        context,
                        isForwardIcon: false,
                        label: S.of(context).deleteMyAccount,
                        icon: Assets.svgs.deleteIcon,
                        callback: () => controller.onDeleteDialog(context),
                        customColor: AppColors.deleteAccountColor,
                        forwardIconColor: AppColors.deleteAccountColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          Obx(() {
            return Positioned(
              top: SizeConfig.getHeight(124),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  CustomCachedImage(
                    imageUrl: controller.profilePath.value,
                    isCircle: true,
                    width: SizeConfig.getHeight(195),
                    height: SizeConfig.getHeight(195),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _infoTile(
    BuildContext context, {
    required String label,
    required String icon,

    required VoidCallback callback,
    Color? customColor,
    Color? forwardIconColor,
    bool isForwardIcon = true,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: callback,
      child: ListTile(
        leading: SvgPicture.asset(
          icon,
          color: forwardIconColor ?? Colors.black,
          width: SizeConfig.getWidth(28),
          height: SizeConfig.getHeight(25),
        ),
        title: Text(
          label,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontSize: SizeConfig.responsiveTextSize(17),
            color: customColor,
          ),
        ),
        trailing: isForwardIcon == true
            ? SvgPicture.asset(
                Assets.svgs.forwardIcon,
                color: forwardIconColor ?? AppColors.lightGrey,
                width: SizeConfig.getWidth(22),
                height: SizeConfig.getHeight(22),
              )
            : SizedBox(),
        contentPadding: EdgeInsetsGeometry.symmetric(
          vertical: SizeConfig.getHeight(4),
          horizontal: SizeConfig.getHeight(12),
        ),
      ),
    );
  }
}
