import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/no_internet_connectivity/no_internet_controller.dart';

class InternetDialog extends GetView<ConnectivityController> {
  final VoidCallback? onRetry;

  const InternetDialog({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: SizeConfig.getWidth(300),
        padding: EdgeInsets.all(SizeConfig.getHeight(20)),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off, size: 50, color: AppColors.primaryVariant),
            SizedBox(height: SizeConfig.getHeight(12)),
            Text(
              S
                  .of(context)
                  .noInternetConnection,
              style: Theme
                  .of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.dialogHeaderTitleColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: SizeConfig.getHeight(8)),
            Text(
              S
                  .of(context)
                  .pleaseCheckYourInternetConnection,
              style: Theme
                  .of(
                context,
              )
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontSize: 14, color: AppColors.textFieldColor),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: SizeConfig.getHeight(16)),
            Obx(() {
              return ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, SizeConfig.getHeight(45)),
                  backgroundColor: AppColors.primaryVariant,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: controller.isRetrying.value
                    ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
                    : Text(
                  S
                      .of(context)
                      .retry,
                  style: Theme
                      .of(
                    context,
                  )
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 14, color: Colors.white),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
