import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';

import '../controllers/notification_pref_screen_controller.dart';

class NotificationPrefScreenView extends GetView<NotificationPrefScreenController> {
  const NotificationPrefScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          AssistanceHeader(
            height: SizeConfig.getHeight(135),
            onDrawerTap: () {},
            greeting: S.of(context).notificationsPreference,
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: SizeConfig.getTextSize(18),
            ),
          ),
          Expanded(
            child: Container(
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
              child: Obx(
                () => ListView(
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    _toggleTile(
                      title: S.of(context).adminNotifications,
                      value: controller.adminNotification.value,
                      onChanged: (val) {
                        controller.adminNotification.value = val;
                        controller.savePreferences();
                      },
                      context: context,
                    ),
                    _toggleTile(
                      title: S.of(context).offerNotifications,
                      value: controller.offerNotification.value,
                      onChanged: (val) {
                        controller.offerNotification.value = val;
                        controller.savePreferences();
                      },
                      context: context,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _toggleTile({
    required String title,
    required bool value,
    required Function(bool) onChanged,
    required BuildContext context,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,

      title: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontSize: SizeConfig.responsiveTextSize(17)),
      ),
      value: value,
      onChanged: onChanged,
      activeThumbColor: AppColors.primary,
      activeTrackColor: Colors.black87,
      inactiveTrackColor: AppColors.grey900,
      inactiveThumbColor: AppColors.primary,
      secondary: null,
      controlAffinity: ListTileControlAffinity.trailing,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -2),

      // Removes extra padding
    );
  }
}
