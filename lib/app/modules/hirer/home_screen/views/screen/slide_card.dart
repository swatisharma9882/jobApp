import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';

class SlideCard extends StatefulWidget {
  final VoidCallback? onSwipeUp;
  final VoidCallback? onSwipeDown;

  const SlideCard({super.key, this.onSwipeDown, this.onSwipeUp});

  @override
  State<SlideCard> createState() => _SlideCardState();
}

class _SlideCardState extends State<SlideCard> {
  double _arrowOffsetY = 0;
  Alignment _arrowAlignment = Alignment.center;

  void _handleVerticalDrag(DragUpdateDetails details) {
    setState(() {
      double alignmentChange = details.primaryDelta! / 200;
      double newY = (_arrowAlignment.y + alignmentChange).clamp(-1.0, 1.0);
      _arrowAlignment = Alignment(_arrowAlignment.x, newY);
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    Alignment target;
    if (_arrowAlignment.y <= -0.2) {
      target = Alignment(0, -1);
      widget.onSwipeUp?.call();
    } else if (_arrowAlignment.y >= 0.2) {
      target = Alignment(0, 1);
      widget.onSwipeDown?.call();
    } else {
      target = Alignment.center;
    }
    setState(() {
      _arrowAlignment = target;
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _arrowAlignment = Alignment.center);
    });
  }

  double calcTopOpacity(double y) {
    double t = (-y).clamp(0.0, 1.0);
    double eased = Curves.easeInOut.transform(t);
    return 1 - eased;
  }

  double calcBottomOpacity(double y) {
    double t = y.clamp(0.0, 1.0);
    double eased = Curves.easeInOut.transform(t);
    return 1 - eased;
  }

  @override
  void initState() {
    super.initState();
    _arrowOffsetY = 0;
  }

  @override
  void dispose() {
    _arrowOffsetY = 0;
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setState(() {
      _arrowOffsetY = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double cardHeight = SizeConfig.getHeight(696);
    final double arrowHeight = SizeConfig.getHeight(206);
    // final double arrowPadding = SizeConfig.getHeight(18);
    //
    // final double topTarget = arrowPadding;
    // final double bottomTarget = cardHeight - arrowHeight - arrowPadding;
    //
    // final double normalized = (_arrowOffsetY + 20) / 49;
    // final double arrowTop = topTarget + normalized * (bottomTarget - topTarget);

    return Container(
      clipBehavior: Clip.hardEdge,
      height: cardHeight,
      width: SizeConfig.getWidth(440),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12, offset: const Offset(0, -2))],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: SizedBox(
              height: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: SizeConfig.responsiveTextSize(24, smallSize: 18)),
                  Flexible(
                    flex: 2,
                    child: AnimatedOpacity(
                      opacity: calcTopOpacity(_arrowAlignment.y),
                      duration: Duration.zero,
                      child: Text(
                        S.of(context).peopleAroundYouNeedYournAssistancenstartHelpingAndGetRewarded,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.homeSubTextColor,
                          fontSize: SizeConfig.responsiveTextSizeDiff(16),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: SizeConfig.responsiveTextSize(26, smallSize: 18)),
                  AnimatedOpacity(
                    opacity: calcTopOpacity(_arrowAlignment.y),
                    duration: Duration.zero,
                    child: Text(
                      S.of(context).needCash,
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: AppColors.homeHeadingTextColor,
                        fontSize: SizeConfig.responsiveTextSizeDiff(28),
                      ),
                    ),
                  ),
                  AnimatedOpacity(
                    opacity: calcTopOpacity(_arrowAlignment.y),
                    duration: Duration.zero,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          S.of(context).slide,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.homeSubTextColor,
                            fontSize: SizeConfig.getTextSize(18),
                          ),
                        ),
                        Text(
                          S.of(context).up,
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: AppColors.homeSubTextColor,
                            fontSize: SizeConfig.getTextSize(18),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: SizeConfig.getHeight(32)),
                ],
              ),
            ),
          ),
          // SizedBox(height: arrowHeight),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: SizedBox(
              height: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AnimatedOpacity(
                    opacity: calcBottomOpacity(_arrowAlignment.y),
                    duration: Duration.zero,
                    child: Text(
                      S.of(context).needAssistant,
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: AppColors.tickColor,
                        fontSize: SizeConfig.responsiveTextSizeDiff(28),
                      ),
                    ),
                  ),
                  AnimatedOpacity(
                    opacity: calcBottomOpacity(_arrowAlignment.y),
                    duration: Duration.zero,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          S.of(context).slide,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.homeSubTextColor,
                            fontSize: SizeConfig.getTextSize(18),
                          ),
                        ),
                        Text(
                          S.of(context).down,
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: AppColors.homeSubTextColor,
                            fontSize: SizeConfig.getTextSize(18),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: SizeConfig.responsiveTextSize(26, smallSize: 22)),
                  Flexible(
                    flex: 2,
                    child: AnimatedOpacity(
                      opacity: calcBottomOpacity(_arrowAlignment.y),
                      duration: Duration.zero,
                      child: Text(
                        S.of(context).noWorriesManyPeopleNearYounareGladToHelpYoundont,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.homeSubTextColor,
                          fontSize: SizeConfig.responsiveTextSizeDiff(16),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: SizeConfig.responsiveTextSize(32, smallSize: 18)),
                ],
              ),
            ),
          ),

          AnimatedAlign(
            duration: _arrowOffsetY == 0 ? Duration.zero : const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            alignment: _arrowAlignment,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onVerticalDragUpdate: _handleVerticalDrag,
              onVerticalDragEnd: _handleDragEnd,
              child: SizedBox(
                width: SizeConfig.getWidth(128),
                height: SizeConfig.getHeight(206),
                child: SvgPicture.asset(
                  Assets.svgs.arrow,
                  width: SizeConfig.getWidth(128),
                  height: SizeConfig.getHeight(206),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
