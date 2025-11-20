import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/view/map_view.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/controllers/near_by_jobs_screen_controller.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/views/screens/map_header.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/user_location.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen_controller.dart';
import 'package:nas_iii/presentation/widgets/common_top_sheet.dart';

class JobMapScreen extends GetView<NearByJobsScreenController> {
  const JobMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(() {
          return SizedBox(
            height: SizeConfig.getHeight(236),
            child: MapHeader(
              extraIconAsset: Assets.svgs.notificationIcon,
              showExtraIcon: true,
              lable: controller.name.value,
              isBottomRowVisible: true,
              description: controller.getGreeting(),
              onDrawerTap: () {
                TopSheet.show(
                  context: context,
                  height: SizeConfig.getHeight(328),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                  child: GetBuilder<AppDrawerTopScreenController>(
                    init: AppDrawerTopScreenController(),
                    builder: (_) => const AppDrawerTopScreen(),
                  ),
                );
              },
              leftBottomRow: Padding(
                padding: EdgeInsets.only(bottom: SizeConfig.getHeight(18)),
                child: Text(
                  S.of(context).sortBy,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: SizeConfig.getTextSize(18),
                    color: Colors.white,
                  ),
                ),
              ),
              rightBottomRow: GestureDetector(
                onTap: () => controller.onSortBottomSheet(),
                child: Padding(
                  padding: EdgeInsets.only(bottom: SizeConfig.getHeight(18)),
                  child: SvgPicture.asset(
                    Assets.svgs.filterIcon,
                    width: SizeConfig.getWidth(22),
                    height: SizeConfig.getHeight(22),
                  ),
                ),
              ),
              notificationCount: NotificationService().notificationCount,
              onExtraIconTap: () {
                Get.toNamed(Routes.NOTIFICATION_SCREEN);
              },
            ),
          );
        }),

        Expanded(
          child: Container(
            clipBehavior: Clip.hardEdge,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(SizeConfig.getWidth(20)),
                topRight: Radius.circular(SizeConfig.getWidth(20)),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: /* controller.isLoading.value && !controller.isUpdating.value
                  ? Center(child: CircularProgressIndicator(color: AppColors.primary))
                  : */ Column(
              children: [
                Expanded(child: MapView(bottomPadding: SizeConfig.getHeight(80))),
                Obx(() {
                  return Visibility(
                    visible: !controller.locationCheckedAfterPermission.value,
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              S.of(context).locationAccessIsTurnedOffTapEnableToTurnIt,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontSize: SizeConfig.responsiveTextSize(14),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onPressed: () async {
                              controller.locationController.fetchLocation(openSetting: true);

                              if (controller.locationController.latitude.value != 0.0) {
                                controller.userLocation.value = UserLocation(
                                  latitude: controller.locationController.latitude.value,
                                  longitude: controller.locationController.longitude.value,
                                  address: controller.locationController.address.value,
                                );
                                controller.getJobs();
                              }
                            },
                            child: Text(
                              S.current.enable,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: SizeConfig.responsiveTextSize(15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
