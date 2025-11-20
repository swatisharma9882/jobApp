import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/hirer_activity_controller.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/hirer_view/active_assistance_item_card.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/hirer_view/hirer_item_card.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';

class HirerActivityScreen extends GetView<HirerActivityController> {
  const HirerActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final pastAssistants = controller.activityData.value?.pastAssistent ?? [];

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getWidth(24),
                  vertical: SizeConfig.getHeight(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: SizeConfig.getHeight(12),
                  children: [
                    Text(
                      S.of(context).activeAssistants,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(),
                    ),
                    Container(
                      height: SizeConfig.getHeight(338),
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        vertical: SizeConfig.getHeight(12),
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        border: controller.activityData.value?.activeAssistent?.isEmpty == true
                            ? null
                            : Border.all(color: AppColors.ultraLightGrey, width: 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: controller.activityData.value?.activeAssistent?.isEmpty == true
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    S.of(context).noActiveAssistantsFound,
                                    style: TextStyle(
                                      fontSize: SizeConfig.responsiveTextSize(16),
                                      color: AppColors.lightGrey,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: SizeConfig.getWidth(12),
                                      vertical: SizeConfig.getHeight(24),
                                    ),
                                    child: CustomButton(
                                      onPressed: () {
                                        Get.toNamed(Routes.ASSISTANCE_LIST_SCREEN);
                                      },
                                      text: S.of(context).goToAssistantReviewPage,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : ListView.separated(
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.zero,
                              itemCount:
                                  controller.activityData.value?.activeAssistent?.length ?? 0,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: SizeConfig.getHeight(0)),
                              itemBuilder: (context, index) {
                                final active =
                                    controller.activityData.value?.activeAssistent?[index];
                                final isLast =
                                    index ==
                                    (controller.activityData.value?.activeAssistent?.length ?? 1) -
                                        1;

                                return Column(
                                  children: [
                                    ActiveAssistanceItemCard(active, (_) {}),

                                    if (isLast)
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: SizeConfig.getWidth(12),
                                          vertical: SizeConfig.getHeight(12),
                                        ),
                                        child: CustomButton(
                                          height: SizeConfig.getHeight(60),
                                          onPressed: () {
                                            Get.toNamed(Routes.ASSISTANCE_LIST_SCREEN);
                                          },
                                          text: S.of(context).goToAssistantReviewPage,
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),

            // ---------- Sticky Header ----------
            SliverPersistentHeader(
              pinned: true,
              delegate: _StickyHeaderDelegate(
                minHeight: 50,
                maxHeight: 60,
                child: Container(
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.getWidth(24),
                    vertical: SizeConfig.getHeight(8),
                  ),
                  alignment: Directionality.of(context) == TextDirection.rtl
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        S.of(context).pastAssistants,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Visibility(
                        visible: pastAssistants.isNotEmpty,
                        child: GestureDetector(
                          onTap: () {
                            controller.onDeleteJobs();
                            AppLogger.instance.w("----> Delete history");
                          },
                          child: Icon(Icons.delete),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            pastAssistants.isEmpty
                ? SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Text(
                        S.of(context).noPastAssistantsFound,
                        style: TextStyle(
                          fontSize: SizeConfig.responsiveTextSize(16),
                          color: AppColors.lightGrey,
                        ),
                      ),
                    ),
                  )
                : SliverPadding(
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.getWidth(24),
                      vertical: SizeConfig.getHeight(12),
                    ),
                    sliver: SliverList.builder(
                      itemCount: pastAssistants.length,
                      itemBuilder: (context, index) {
                        final assistant = pastAssistants[index];
                        return HirerItemCard(assistant, (_) {});
                      },
                    ),
                  ),
          ],
        );
      }),
    );
  }
}

/// Sticky header delegate to handle pinning behavior
class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _StickyHeaderDelegate({required this.minHeight, required this.maxHeight, required this.child});

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  bool shouldRebuild(_StickyHeaderDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
