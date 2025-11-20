// import 'package:flutter/material.dart';
// import 'package:nas_iii/core/themes/colors.dart';
// import 'package:nas_iii/core/utils/size_config.dart';
//
// class BottomSheetCustom {
//   static Future<T?> show<T>({
//     required BuildContext context,
//     required Widget child,
//     double? height,
//     bool isDismissible = true,
//     Color barrierColor = Colors.black54,
//     Duration transitionDuration = const Duration(milliseconds: 400),
//     BorderRadiusGeometry borderRadius = const BorderRadius.vertical(top: Radius.circular(18)),
//   }) {
//     return showGeneralDialog<T>(
//       context: context,
//       barrierDismissible: isDismissible,
//       barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
//       barrierColor: barrierColor,
//       transitionDuration: transitionDuration,
//       pageBuilder: (context, animation, secondaryAnimation) {
//         return Align(
//           alignment: Alignment.bottomCenter,
//           child: Material(
//             color: Colors.transparent,
//             child: Container(
//               height: height ?? MediaQuery.of(context).size.height * 0.4,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: borderRadius,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     child: Container(
//                       width: SizeConfig.getWidth(120),
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: AppColors.topSheetHandleColor,
//                         borderRadius: BorderRadius.circular(2),
//                       ),
//                     ),
//                   ),
//                   Expanded(child: child),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//       transitionBuilder: (context, animation, secondaryAnimation, child) {
//         return SlideTransition(
//           position: Tween<Offset>(
//             begin: const Offset(0, 1),
//             end: Offset.zero,
//           ).animate(animation),
//           child: child,
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class BottomSheetCustom {
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    double? height,
    bool isDismissible = true,
    bool enableDrag = true,
    Color barrierColor = Colors.black54,
    Duration transitionDuration = const Duration(milliseconds: 300),
    BorderRadiusGeometry borderRadius =
    const BorderRadius.vertical(top: Radius.circular(18)),
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: Colors.transparent,
      barrierColor: barrierColor,
      transitionAnimationController: AnimationController(
        vsync: Navigator.of(context),
        duration: transitionDuration,
      ),
      builder: (context) {
        return _AnimatedSheetWrapper(
          height: height,
          borderRadius: borderRadius,
          child: child,
        );
      },
    );
  }
}

/// Handles smooth slide + fade in/out for the sheet
class _AnimatedSheetWrapper extends StatefulWidget {
  final double? height;
  final BorderRadiusGeometry borderRadius;
  final Widget child;

  const _AnimatedSheetWrapper({
    Key? key,
    required this.child,
    required this.borderRadius,
    this.height,
  }) : super(key: key);

  @override
  State<_AnimatedSheetWrapper> createState() => _AnimatedSheetWrapperState();
}

class _AnimatedSheetWrapperState extends State<_AnimatedSheetWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _offset = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double sheetHeight =
        widget.height ?? MediaQuery.of(context).size.height * 0.4;

    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _offset,
        child: Container(
          height: sheetHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: widget.borderRadius,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // top handle
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Container(
                  width: SizeConfig.getWidth(120),
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.topSheetHandleColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // scrollable content
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: widget.child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
