import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/user_acitvity_controller.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/user_view/pending_item_card.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/user_view/user_active_assistance_item_card.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/user_view/user_item_card.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';

class UserActivityScreen extends GetView<UserActivityController> {
  const UserActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // debugPaintSizeEnabled = true;
    return Scaffold(
      resizeToAvoidBottomInset: false,

      backgroundColor: Colors.white,
      body: Obx(() {
        final pastAssistants = controller.userActivityResponse.value?.completed ?? [];

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getWidth(24),
                  vertical: SizeConfig.getHeight(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: SizeConfig.getHeight(12),
                  children: [
                    Text(
                      S.of(context).recommendedAssistants,
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(
                      height: SizeConfig.getHeight(158),
                      child: controller.userActivityResponse.value?.pending.isEmpty == true
                          ? Center(
                              child: Text(
                                S.of(context).noRecommendedAssistantsFound,
                                style: TextStyle(
                                  fontSize: SizeConfig.responsiveTextSize(16),
                                  color: AppColors.lightGrey,
                                ),
                              ),
                            )
                          : ListView.separated(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.zero,
                              itemCount: controller.userActivityResponse.value?.pending.length ?? 0,
                              separatorBuilder: (_, __) => SizedBox(width: SizeConfig.getWidth(12)),
                              itemBuilder: (context, index) {
                                final int cardCount =
                                    controller.userActivityResponse.value?.pending.length ?? 0;

                                final Rx<double> paddingValue = cardCount == 1
                                    ? Rx(SizeConfig.getWidth(48))
                                    : Rx(SizeConfig.getWidth(65));

                                final item = controller.userActivityResponse.value?.pending[index];
                                return Obx(() {
                                  return SizedBox(
                                    width: MediaQuery.of(context).size.width - paddingValue.value,
                                    child: PendingItemCard(
                                      item,
                                      (data) => controller.withdrawJob(data.jobId?.id ?? ''),
                                    ),
                                  );
                                });
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),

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
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                    ),

                    SizedBox(height: SizeConfig.getHeight(12)),

                    SizedBox(
                      height: controller.userActivityResponse.value?.inProgress.isEmpty == true
                          ? SizeConfig.getHeight(150)
                          : SizeConfig.getHeight(355),
                      width: double.infinity,
                      child: controller.userActivityResponse.value?.inProgress.isEmpty == true
                          ? Center(
                              child: Text(
                                S.of(context).noActiveAssistantsFound,
                                style: TextStyle(
                                  fontSize: SizeConfig.responsiveTextSize(16),
                                  color: AppColors.lightGrey,
                                ),
                              ),
                            )
                          : ListView.separated(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.zero,
                              itemCount:
                                  controller.userActivityResponse.value?.inProgress.length ?? 0,
                              separatorBuilder: (_, __) => SizedBox(width: SizeConfig.getWidth(12)),
                              itemBuilder: (context, index) {
                                final active =
                                    controller.userActivityResponse.value?.inProgress[index];
                                final int cardCount =
                                    controller.userActivityResponse.value?.inProgress.length ?? 0;

                                final Rx<double> paddingValue = cardCount == 1
                                    ? Rx(SizeConfig.getWidth(48))
                                    : Rx(SizeConfig.getWidth(65));

                                return Obx(() {
                                  return SizedBox(
                                    width: MediaQuery.of(context).size.width - paddingValue.value,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: AppColors.ultraLightGrey),
                                      ),
                                      child: UserActiveAssistanceItemCard(
                                        active,
                                        (data) => controller.onMarkDoneJob(data.id, context),
                                        (cancel) => controller.withdrawJob(cancel.id),
                                      ),
                                    ),
                                  );
                                });
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),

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
                        S.of(context).pastAssistanceProvided,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Visibility(
                        visible: pastAssistants.isNotEmpty,
                        child: GestureDetector(
                          onTap: () {
                            controller.onDeleteJobs();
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
                      child: Padding(
                        padding:  EdgeInsets.symmetric(vertical:SizeConfig.getHeight(24)),
                        child: Text(
                          S.of(context).noPastAssistantsFound,
                          style: TextStyle(
                            fontSize: SizeConfig.responsiveTextSize(16),
                            color: AppColors.lightGrey,
                          ),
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
                        return UserItemCard(assistant, (_) {});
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
