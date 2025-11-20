import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/generated/l10n.dart';

class SnackbarUtil {
  static void showSuccess(String message, {String? title}) {
    Get.snackbar(
      title ?? S.current.success,
      message,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      icon: const Icon(Icons.check_circle, color: Colors.white),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 10,
      duration: const Duration(seconds: 1),
    );
  }

  static void showError(String message, {String? title, int duration = 1}) {
    Get.snackbar(
      title ?? S.current.error,
      '',
      messageText: Text(
        message,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.red.shade600,
      colorText: Colors.white,
      icon: const Icon(Icons.error, color: Colors.white),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 10,
      duration: Duration(seconds: duration),
    );
  }

  static void showWarning(String message, {String? title}) {
    Get.snackbar(
      title ?? S.current.warning,
      message,
      backgroundColor: Colors.orange.shade600,
      colorText: Colors.white,
      icon: const Icon(Icons.warning, color: Colors.white),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 10,
      duration: const Duration(seconds: 1),
    );
  }
}
