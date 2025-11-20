import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class CommonLottieLoader extends StatelessWidget {
  final String? assetPath;
  final double? width;
  final double? height;
  final Color? backgroundColor;

  const CommonLottieLoader({
    super.key,
    this.assetPath = 'assets/video/loading.json',
    this.width,
    this.height,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(21),
          color: backgroundColor ?? Colors.transparent
        ),

        child: Lottie.asset(
          assetPath!,
          width: width ?? SizeConfig.getWidth(200),
          height: height ?? SizeConfig.getHeight(200),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
//
// void showLoaderDialog(BuildContext context, {bool barrierDismissible = false}) {
//   showDialog(
//     context: context,
//     barrierDismissible: barrierDismissible,
//     barrierColor: Colors.black.withOpacity(0.1),
//     builder: (context) {
//       return WillPopScope(
//         onWillPop: () async => barrierDismissible,
//         child: Center(
//           child: BackdropFilter(
//             filter: ImageFilter.blur(
//               sigmaX: 1,
//               sigmaY: 1,
//             ),
//             child: Material(
//               color: Colors.transparent,
//               child: const CommonLottieLoader(),
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }
void showLoaderDialog(BuildContext buildContext,{bool barrierDismissible = false,double blurSigma = 1.0,}) {
  Get.dialog(
    WillPopScope(
      onWillPop: () async => barrierDismissible,
      child: Center(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Material(
            color: Colors.transparent,
            child: const CommonLottieLoader(),
          ),
        ),
      ),
    ),
    barrierDismissible: barrierDismissible,
    barrierColor: Colors.black.withOpacity(0.1),
  );
}


