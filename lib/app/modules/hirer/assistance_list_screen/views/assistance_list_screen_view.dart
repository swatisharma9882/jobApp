import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_list_screen/views/widgets/assistance_map_view.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/view/map_view.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen_controller.dart';
import 'package:nas_iii/presentation/widgets/common_top_sheet.dart';
import 'package:nas_iii/presentation/widgets/profile_header.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/assets.dart' as Svg;
import '../controllers/assistance_list_screen_controller.dart';
import 'widgets/assistance_card.dart';

class AssistanceListScreenView extends GetView<AssistanceListScreenController> {
  const AssistanceListScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Obx(() {
        return Column(
          children: [
            Obx(() {
              return ProfileHeader(
                height: 140,
                userProfile: Rx(''),
                isLeftCenterText: true,
                isLeftCenter: Padding(
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(18)),
                  child: GestureDetector(
                    onTap: controller.openJobDropdown,
                    child: SizedBox(
                      width: Get.width * 0.5,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              "${controller.selectedJobTitle.value} ",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontSize: SizeConfig.responsiveTextSize(20),
                              ),
                            ),
                          ),
                          if (!controller.noJobPost.value)
                            SvgPicture.asset(Svg.Assets.svgsDownArrow),
                        ],
                      ),
                    ),
                  ),
                ),
                extraIconAsset: Assets.svgs.notificationIcon,
                onExtraIconTap: () {
                  NotificationService().resetNotificationCount();
                  Get.toNamed(Routes.NOTIFICATION_SCREEN);
                },
                showExtraIcon: true,
                isBottomRowVisible: false,
                isProfilePicture: false,
                notificationCount: NotificationService().notificationCount,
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
                rightBottomRow: Padding(
                  padding: EdgeInsets.only(bottom: SizeConfig.getHeight(18)),
                  child: SvgPicture.asset(
                    Assets.svgs.filterIcon,
                    width: SizeConfig.getWidth(22),
                    height: SizeConfig.getHeight(22),
                  ),
                ),
                showDrawerIcon: true,
                onDrawerTap: () {
                  TopSheet.show(
                    context: context,
                    height: SizeConfig.getHeight(328),
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                    child: GetBuilder<AppDrawerTopScreenController>(
                      init: AppDrawerTopScreenController(),
                      builder: (_) => const AppDrawerTopScreen(),
                    ),
                  ).then((_) {
                    controller.setStatusBarTheme();
                  });
                },
              );
            }),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(SizeConfig.getHeight(22)),
                    topRight: Radius.circular(SizeConfig.getHeight(22)),
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getWidth(32),
                  // vertical: SizeConfig.getHeight(18),
                ),
                child: controller.assistanceUserList.isEmpty
                    ? Center(
                        child: Text(
                          S.of(context).noActiveAssistance,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: SizeConfig.responsiveTextSize(17),
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(18)),
                        itemCount: controller.assistanceUserList.length + 1,
                        itemBuilder: (BuildContext context, int index) {
                          if (index < controller.assistanceUserList.length) {
                            final user = controller.assistanceUserList[index];
                            return AssistantCard(
                              appliedAssistanceData: controller.appliedAssistanceData.value,
                              acceptedUsers: user,
                              onViewProfile: (data) => controller.onViewProfile(data),
                              onSelectAssistant: (value) {
                                controller.selectAssistant(value);
                              },
                            );
                          } else {
                            return SizedBox(
                              height: SizeConfig.getHeight(500),
                              child: Stack(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(SizeConfig.getHeight(22)),
                                    ),
                                    clipBehavior: Clip.hardEdge,
                                    child: MapView(
                                      isLocationButton: false,
                                      key: ValueKey(controller.assistanceUserList[index - 1].sId),
                                    ),
                                  ),

                                  Positioned(
                                    bottom: 16,
                                    left: 0,
                                    right: 0,
                                    child: Center(
                                      child: GestureDetector(
                                        onTap: () {
                                          Get.to(() => AssistanceMapView())?.then((result) {
                                            controller.refreshList();
                                          });
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 32,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.black,
                                            borderRadius: BorderRadius.circular(24),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black26,
                                                blurRadius: 4,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: Text(
                                            S.of(context).mapView,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleMedium?.copyWith(color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
