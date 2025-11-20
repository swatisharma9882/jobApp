import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: SizeConfig.getHeight(60)),
      child: Container(
        width: SizeConfig.getWidth(347),
        height: SizeConfig.getHeight(300),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: SizeConfig.getHeight(24),
          children: [
            Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getWidth(22),
                  vertical: SizeConfig.getHeight(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: SizeConfig.getHeight(12),
                  children: [
                    Text(
                      S.of(context).logoutConfirmation,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: SizeConfig.responsiveTextSize(20),
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Flexible(
                      child: Text(
                        S.of(context).areYouSureYouWantToLogout,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: SizeConfig.responsiveTextSize(16),
                          color: AppColors.textFieldColor,
                        ),
                        maxLines: 2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 4,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(38)),
                child: Column(
                  spacing: SizeConfig.getHeight(12),
                  children: [
                    CustomButton(
                      height: SizeConfig.getHeight(55),
                      textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: SizeConfig.responsiveTextSize(14),
                        color: Colors.white,
                      ),
                      text: S.of(context).logout,
                      onPressed: () {
                        AppStorage().clearAll();
                        Get.offAllNamed(Routes.LOGIN_SCREEN);
                      },
                      backgroundColor: AppColors.lightGrey,
                    ),

                    CustomButton(
                      height: SizeConfig.getHeight(55),
                      textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: SizeConfig.responsiveTextSize(16),
                        color: Colors.white,
                      ),
                      text: S.of(context).cancel,
                      onPressed: () => Get.back(),
                      backgroundColor: AppColors.deleteAccountColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
