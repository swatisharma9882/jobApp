import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class TopSheet {
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    double? height,
    bool isDismissible = false,
    Color barrierColor = Colors.black54,
    Duration transitionDuration = const Duration(milliseconds: 400),
    BorderRadiusGeometry borderRadius = const BorderRadius.vertical(bottom: Radius.circular(16)),
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: isDismissible,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: barrierColor,
      transitionDuration: transitionDuration,
      pageBuilder: (context, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.topCenter,
          child: Material(
            color: Colors.transparent,
            child: Container(
              height: height ?? MediaQuery.of(context).size.height * 0.4,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white, borderRadius: borderRadius),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: child),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () => Get.back(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Container(
                        width: SizeConfig.getWidth(41),
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.topSheetHandleColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero).animate(animation),
          child: child,
        );
      },
    );
  }
}
