import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/generated/l10n.dart';

class DeleteAccountDialog extends StatelessWidget {
  final VoidCallback onDelete;

  const DeleteAccountDialog({super.key, required this.onDelete});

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
          children: [
            Expanded(
              flex: 1,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getWidth(22),
                  vertical: SizeConfig.getHeight(12),
                ),
                child: Column(
                  spacing: SizeConfig.getHeight(12),
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).deleteAccount,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: SizeConfig.responsiveTextSize(20),
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      S.of(context).areYouSureYouWantToDeleteYourAccount,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: SizeConfig.responsiveTextSize(16),
                        color: AppColors.textFieldColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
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
                      text: S.of(context).delete,
                      onPressed: () {
                        Get.back();
                        onDelete();
                      },
                      backgroundColor: AppColors.deleteAccountColor,
                    ),
                    CustomButton(
                      height: SizeConfig.getHeight(55),
                      textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: SizeConfig.responsiveTextSize(16),
                        color: Colors.white,
                      ),
                      text: S.of(context).cancel,
                      onPressed: () => Get.back(),
                      backgroundColor: AppColors.lightGrey,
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
