import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/notification_list_response.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import '../controllers/notification_screen_controller.dart';

class NotificationScreenView extends GetView<NotificationScreenController> {
  const NotificationScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          AssistanceHeader(
            height: SizeConfig.getHeight(135),
            onDrawerTap: () {},
            greeting: S.of(context).notifications,
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: SizeConfig.getTextSize(18),
            ),
          ),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                left: SizeConfig.getWidth(20),
                right: SizeConfig.getWidth(20),
                bottom: SizeConfig.getHeight(32),
                // top: SizeConfig.getWidth(20)
              ),

              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(SizeConfig.getWidth(20)),
                  topRight: Radius.circular(SizeConfig.getWidth(20)),
                ),
              ),
              child: Obx(() {
                return ListView.builder(
                  controller: controller.scrollController,
                  padding: EdgeInsets.only(top: SizeConfig.getHeight(22)),
                  itemCount: controller.stateItems.length,
                  itemBuilder: (context, index) {
                    final notification = controller.stateItems[index];
                    return _buildNotificationItem(
                      context,
                      notification,
                      controller.stateItems.length - 1 != index,
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(BuildContext context, NotificationItem item, bool isDivider) {
    return GestureDetector(
      onTap: () => controller.manageRoutes(item),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomCachedImage(
            imageUrl: (item.sender?.profilePhoto != null && item.sender!.profilePhoto!.isNotEmpty)
                ? item.sender!.profilePhoto!
                : null,
            isCircle: true,
            width: SizeConfig.getHeight(60),
            height: SizeConfig.getHeight(60),
            errorWidget: Image.asset(Assets.imagesAppLogo),
            backgroundColor: Colors.white,
          ),

          SizedBox(width: SizeConfig.getWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title ?? "",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.onSurface,
                    fontSize: SizeConfig.responsiveTextSize(15),
                  ),
                ),
                SizedBox(height: 4),

                Text(
                  item.description ?? "",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                    fontSize: SizeConfig.responsiveTextSize(14),
                  ),
                ),
                SizedBox(height: SizeConfig.getHeight(6)),
                Text(
                  controller.timeAgo(item.timestamp),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: SizeConfig.responsiveTextSize(14),
                    color: Colors.grey[500],
                  ),
                ),
                if (isDivider)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(8)),
                    child: Divider(color: Colors.grey.withOpacity(0.2)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
