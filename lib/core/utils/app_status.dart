import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppStatusBar {
  /// Updates the status bar color and icon brightness.
  static void setStatusBar({
    required Color color,
    Brightness iconBrightness = Brightness.light,
    bool animated = true,
    Color? navigationBarColor,
    Brightness navigationBarIconBrightness = Brightness.dark,
    Duration delay = const Duration(milliseconds: 200),
  }) {
    if (animated) {
      Future.delayed(delay, () {
        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle(
            statusBarColor: color,
            systemNavigationBarColor: navigationBarColor ?? Colors.white,
            systemNavigationBarIconBrightness: navigationBarIconBrightness,
            statusBarIconBrightness: iconBrightness,
          ),
        );
      });
    } else {
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: color,
          systemNavigationBarColor: navigationBarColor ?? Colors.white,
          statusBarIconBrightness: iconBrightness,
          systemNavigationBarIconBrightness: navigationBarIconBrightness,
        ),
      );
    }
  }

  /// Optional: Reset to default (e.g. transparent)
  static void reset() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }
}
