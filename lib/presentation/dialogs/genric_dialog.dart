import 'dart:ui';
import 'package:flutter/material.dart';

class CustomFullScreenDialog extends StatelessWidget {
  final Widget? icon;
  final Widget card;
  final Color backgroundColor;
  final bool dismissible;

  const CustomFullScreenDialog({
    super.key,
    required this.icon,
    required this.card,
    this.backgroundColor = Colors.black54,
    this.dismissible = true,
  });

  /// Static helper method to show dialog
  static Future<void> show(
    BuildContext context, {
    required Widget? icon,
    required Widget card,
    Color backgroundColor = Colors.black54,
    bool dismissible = false,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: dismissible,
      barrierLabel: "CustomFullScreenDialog",
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 0),
      pageBuilder: (context, anim1, anim2) {
        return CustomFullScreenDialog(
          icon: icon,
          card: card,
          backgroundColor: backgroundColor,
          dismissible: dismissible,
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(opacity: anim1, child: child);
      },
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return PopScope(
  //     canPop: false,
  //     child: Scaffold(
  //       // resizeToAvoidBottomInset: false,
  //       backgroundColor: Colors.transparent,
  //       body: GestureDetector(
  //         onTap: dismissible ? () => Navigator.of(context).pop() : null,
  //         child: Stack(
  //           children: [
  //             BackdropFilter(
  //               filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
  //               child: Container(
  //                 color: backgroundColor.withOpacity(0.3),
  //                 width: double.infinity,
  //                 height: double.infinity,
  //               ),
  //             ),
  //             Center(
  //               child: GestureDetector(
  //                 onTap: () {},
  //                 child: Column(
  //                   mainAxisSize: MainAxisSize.min,
  //                   crossAxisAlignment: CrossAxisAlignment.center,
  //                   children: [icon ?? SizedBox(), const SizedBox(height: 16), card],
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return PopScope(
      canPop: false,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: GestureDetector(
          onTap: dismissible ? () => Navigator.of(context).pop() : null,
          child: Stack(
            children: [
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(
                  color: backgroundColor.withOpacity(0.3),
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),

              AnimatedPadding(
                duration: const Duration(milliseconds: 250),
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                curve: Curves.easeOut,
                child: Center(
                  child: GestureDetector(
                    onTap: () {},
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (!isKeyboardOpen) icon ?? const SizedBox(),
                        if (!isKeyboardOpen) const SizedBox(height: 16),
                        card,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
