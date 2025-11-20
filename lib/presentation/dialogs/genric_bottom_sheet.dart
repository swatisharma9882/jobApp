import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomSheetUtil {
  /// Generic bottom sheet
  static Future<T?> show<T>({
    required Widget child,
    double? height,
    bool isScrollControlled = true,
    Color? backgroundColor,
    double borderRadius = 20,
    bool dismissible = true,
  }) {
    return Get.bottomSheet<T>(
      FractionallySizedBox(
        widthFactor: 1,
        child: Container(
          constraints: BoxConstraints(maxWidth: Get.width),
          height: height ?? Get.height * 0.5,
          width: double.infinity,
          padding: EdgeInsets.only(bottom: MediaQuery.of(Get.context!).viewInsets.bottom),
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(borderRadius),
              topRight: Radius.circular(borderRadius),
            ),
          ),
          child: child,
        ),
      ),
      isScrollControlled: isScrollControlled,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      enableDrag: true,
      isDismissible: dismissible,
    );
  }
}
