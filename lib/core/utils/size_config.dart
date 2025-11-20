import 'package:flutter/material.dart';

class SizeConfig {
  static late double screenWidth;
  static late double screenHeight;
  static late TextScaler _textScaler;

  static const double designWidth = 440;
  static const double designHeight = 949;

  static void init(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    screenWidth = mediaQuery.size.width;
    screenHeight = mediaQuery.size.height;
    _textScaler = mediaQuery.textScaler;
  }

  static double getWidth(double inputWidth) {
    return (inputWidth / designWidth) * screenWidth;
  }

  static double getHeight(double inputHeight) {
    return (inputHeight / designHeight) * screenHeight;
  }

  static double getTextSize(double baseSize) {
    double scaledSize = _textScaler.scale(baseSize);

    double maxScale = 1.2;
    double minScale = 1.0;

    double clampedSize = baseSize * (scaledSize / baseSize).clamp(minScale, maxScale);
    return clampedSize;
  }

  static double responsiveTextSize(double normalSize, {double? smallSize}) {
    if (screenHeight < 800) {
      return smallSize ?? (normalSize * 0.9);
    }
    return normalSize;
  }
  static double responsiveTextSizeDiff(double normalSize) {
    if (screenHeight < 750) {
      return normalSize * 0.6;
    } else if (screenHeight < 800) {
      return normalSize * 0.8;
    } else if (screenHeight < 850) {
      return normalSize * 0.85;
    } else if (screenHeight < 900) {
      return normalSize * 0.9;
    } else if (screenHeight < 950) {
      return normalSize * 0.95;
    } else {
      return normalSize;
    }
  }

}
