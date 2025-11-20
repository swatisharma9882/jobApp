import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen_controller.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/common_top_sheet.dart';

import '../controllers/user_chat_screen_controller.dart';

class UserChatScreenView extends GetView<UserChatScreenController> {
  const UserChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Column(
          children: [
            AssistanceHeader(
              height: SizeConfig.getHeight(135),
              greeting: S.of(context).messages,
              textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontSize: SizeConfig.getTextSize(18),
              ),
              isActionButton: true,
              actionWidget: GestureDetector(
                onTap: () {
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
                child: SvgPicture.asset(
                  Assets.svgs.drawerIcon,
                  width: SizeConfig.getWidth(56),
                  height: SizeConfig.getHeight(56),
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                clipBehavior: Clip.hardEdge,
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(22)),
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
                child: Column(
                  spacing: SizeConfig.getHeight(8),
                  children: [
                    SizedBox(height: SizeConfig.getHeight(8)),
                    TextFormField(
                      textCapitalization: TextCapitalization.sentences,

                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: SizeConfig.responsiveTextSizeDiff(16),
                      ),

                      validator: (value) => AppValidator.validateNotEmpty(value),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: AppColors.homeSubTextColor, size: 24),
                        hintText: S.of(context).search,
                        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.darkGrey,
                          fontSize: SizeConfig.responsiveTextSize(13),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(100),
                          borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(100),
                          borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(100),
                          borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
                        ),
                      ),
                      keyboardType: TextInputType.text,
                      inputFormatters: [],
                      controller: controller.searchController,
                      onChanged: controller.onSearchChanged,
                    ),
                    Expanded(
                      child: Obx(() {
                        if (controller.allUserList.isEmpty) {
                          return const Center(child: Text('No users found'));
                        }
                        final users = controller.filteredUserList;
                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: users.length,
                          itemBuilder: (context, index) {
                            final user = users[index];
                            return Column(
                              children: [
                                Visibility(
                                  visible: index != 0,
                                  child: Padding(
                                    padding: EdgeInsets.only(left: SizeConfig.getHeight(86)),
                                    child: Divider(
                                      thickness: 1,
                                      color: AppColors.ultraLightGrey,
                                      height: 1,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => controller.openDetailsScreen(user),
                                  child: Directionality(
                                    textDirection: Directionality.of(context),
                                    child: ListTile(
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: SizeConfig.getWidth(16),
                                        vertical: SizeConfig.getHeight(4),
                                      ),
                                      leading: CustomCachedImage(
                                        imageUrl: user.profileImage ?? '',
                                        isCircle: true,
                                        width: SizeConfig.getHeight(60),
                                        height: SizeConfig.getHeight(60),
                                      ),
                                      title: Text(
                                        user.name ?? '_',
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontSize: SizeConfig.responsiveTextSize(15),
                                        ),
                                        maxLines: 1,
                                        textAlign: Directionality.of(context) == TextDirection.rtl
                                            ? TextAlign.right
                                            : TextAlign.left,
                                      ),
                                      subtitle: Text(
                                        user.lastMessage ?? '',
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          fontSize: SizeConfig.responsiveTextSize(14),
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: Directionality.of(context) == TextDirection.rtl
                                            ? TextAlign.right
                                            : TextAlign.left,
                                      ),
                                      trailing: Text(
                                        user.lastMessageAgo ?? '',
                                        textDirection: TextDirection.ltr,
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          fontSize: SizeConfig.responsiveTextSize(12),
                                          color: AppColors.textFieldColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
