import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/app/modules/hirer/hirer_profile/controllers/hirer_profile_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/extension_files.dart';

class HirerProfileView extends GetView<HirerProfileController> {
  const HirerProfileView({super.key});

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
        resizeToAvoidBottomInset: false,

        backgroundColor: AppColors.primary,
        body: Obx(() {
          return Form(
            key: controller.profileFormKey,

            child: Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: AssistanceHeader(greeting: controller.name.value),
                ),

                /// Profile card
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Obx(() {
                    return Container(
                      height: SizeConfig.getHeight(686),
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(
                        SizeConfig.getWidth(24),
                        SizeConfig.screenWidth > 800
                            ? SizeConfig.getHeight(110)
                            : SizeConfig.getHeight(85),
                        SizeConfig.getWidth(24),
                        SizeConfig.screenWidth > 800
                            ? SizeConfig.getHeight(40)
                            : SizeConfig.getHeight(24),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(SizeConfig.getHeight(34)),
                          topRight: Radius.circular(SizeConfig.getHeight(34)),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.darkGrey.withOpacity(0.2),
                            blurRadius: 14,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: SizeConfig.screenWidth>800?SizeConfig.getHeight(38):SizeConfig.getHeight(24)),
                            Visibility(
                              visible: !controller.isEditing.value,
                              child: Center(
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: SizeConfig.getWidth(20),
                                      vertical: SizeConfig.getHeight(8),
                                    ),
                                  ),
                                  onPressed: controller.toggleEdit,
                                  child: Text(
                                    S.of(context).editProfile,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium?.copyWith(color: Colors.white),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: SizeConfig.getHeight(24)),

                            /// Info tiles (editable or view)
                            _infoTile(
                              context,
                              label: S.of(context).emailId,
                              value: controller.email.value,
                              controller: controller.emailController,
                              isEditing: controller.isEditing.value,
                              isReadOnly: true,
                            ),
                            _infoTile(
                              context,
                              label: S.of(context).mobileNumber,
                              value: controller.phone.value,
                              controller: controller.phoneController,
                              isEditing: controller.isEditing.value,
                              validator: (value) => AppValidator.validateMobile(value, max: 12),
                              inputFormatter: [
                                LengthLimitingTextInputFormatter(12),
                                // FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
                              ],
                            ),
                            InkWell(
                              onTap: () => controller.isEditing.value
                                  ? controller.pickDateOfBirth(context)
                                  : null,
                              child: AbsorbPointer(
                                child: _infoTile(
                                  context,
                                  label: S.of(context).dateOfBirth,
                                  value: controller.dateOfBirth.value.formatDateOfBirth(),
                                  controller: controller.ageController,
                                  isEditing: controller.isEditing.value,
                                  isReadOnly: true,
                                  isCalender: true,
                                ),
                              ),
                            ),
                            InkWell(
                              // onTap: () => controller.onChangeId(context),
                              child: AbsorbPointer(
                                child: _infoTile(
                                  context,
                                  label: S.of(context).uploadId,
                                  value: controller.uploadedId.value.shortenFileName(),
                                  controller: controller.uploadedIdController,
                                  isEditing: controller.isEditing.value,
                                  isReadOnly: true,
                                  isCamera: true,
                                ),
                              ),
                            ),

                            _infoTile(
                              context,
                              label: S.of(context).contactInfo,
                              value: controller.contactInfo.value,
                              controller: controller.contactInfoController,
                              isEditing: controller.isEditing.value,
                              validator: (value) => AppValidator.validateNotEmpty(value),
                            ),
                            Container(
                              margin: EdgeInsetsGeometry.only(
                                bottom: MediaQuery.of(context).viewInsets.bottom > 0
                                    ? SizeConfig.getHeight(10)
                                    : SizeConfig.getHeight(
                                        controller.isEditing.value
                                            ? SizeConfig.getHeight(80)
                                            : SizeConfig.getHeight(40),
                                      ),
                              ),
                              child: _infoTile(
                                context,
                                label: S.of(context).bio,
                                value: controller.description.value,
                                controller: controller.descriptionController,
                                isEditing: controller.isEditing.value,
                                validator: (value) => AppValidator.validateNotEmpty(value),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),

                /// Avatar (floating between header and card)
                Positioned(
                  top: SizeConfig.getHeight(124),
                  child: Obx(() {
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CustomCachedImage(
                          imageUrl: controller.avatarPath.value,
                          file: controller.fileValue.value,
                          isCircle: true,
                          width: SizeConfig.getHeight(195),
                          height: SizeConfig.getHeight(195),
                        ),

                        /// Camera button (only in edit mode)
                        if (controller.isEditing.value)
                          Positioned(
                            bottom: 8,
                            right: 8,
                            child: GestureDetector(
                              onTap: () => controller.onChangeAvatar(context),
                              child: Container(
                                padding: EdgeInsets.all(SizeConfig.getWidth(8)),
                                width: SizeConfig.screenWidth > 800
                                    ? SizeConfig.getWidth(65)
                                    : SizeConfig.getWidth(44),
                                height: SizeConfig.screenWidth > 800
                                    ? SizeConfig.getHeight(65)
                                    : SizeConfig.getHeight(44),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(Assets.svgs.camera, fit: BoxFit.scaleDown),
                              ),
                            ),
                          ),
                      ],
                    );
                  }),
                ),

                Obx(() {
                  return Visibility(
                    visible: controller.isEditing.value,
                    child: Positioned(
                      bottom: SizeConfig.getHeight(28),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Center(
                          child: SizedBox(
                            width: SizeConfig.getWidth(357),
                            height: SizeConfig.getHeight(71.71),
                            child: ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(AppColors.primaryVariant),
                                shape: WidgetStateProperty.all(
                                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                ),
                              ),
                              onPressed: controller.updateUserProfile,
                              child: Text(
                                S.of(context).save,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        }),
      ),
    );
  }

  /// Reusable info tile

  Widget _infoTile(
    BuildContext context, {
    required String label,
    required String value,
    required TextEditingController controller,
    required bool isEditing,
    int? maxlines,
    final String? Function(String?)? validator,
    bool? isReadOnly = false,
    bool? isCalender = false,
    bool? isCamera = false,
    List<TextInputFormatter>? inputFormatter,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.getHeight(20)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.lightGrey,
                    fontSize: SizeConfig.getTextSize(14),
                  ),
                ),
                SizedBox(height: 4),
                isEditing
                    ? Builder(
                        builder: (fieldContext) {
                          return TextFormField(
                            readOnly: isReadOnly ?? false,
                            enableInteractiveSelection: !(isReadOnly ?? false),
                            controller: controller,
                            validator: validator,
                            inputFormatters: inputFormatter ?? [],
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: SizeConfig.getTextSize(16),
                              // color: AppColors.darkGrey,
                            ),
                            onTap: () {
                              if (isReadOnly == true) return;
                              Future.delayed(const Duration(milliseconds: 500), () {
                                final RenderObject? object = fieldContext.findRenderObject();
                                if (object is RenderBox) {
                                  final position = object.localToGlobal(Offset.zero);
                                  final screenHeight = MediaQuery.of(context).size.height;
                                  if (position.dy > screenHeight * 0.5) {
                                    Scrollable.ensureVisible(
                                      fieldContext,
                                      alignment: 0.01,
                                      duration: const Duration(milliseconds: 500),
                                    );
                                  }
                                }
                              });
                            },
                            // onSubmitted: (val) {
                            //   Future.delayed(const Duration(milliseconds: 500), () {
                            //     Scrollable.ensureVisible(
                            //       fieldContext,
                            //       alignment: 0.04,
                            //       duration: const Duration(milliseconds: 500),
                            //     );
                            //   });
                            // },
                            maxLines: maxlines,
                            keyboardType: TextInputType.text,
                            decoration: const InputDecoration(
                              isDense: true,
                              border: InputBorder.none,

                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                          );
                        },
                      )
                    : Text(
                        value,
                        maxLines: maxlines,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.copyWith(fontSize: SizeConfig.getTextSize(16)),
                      ),
              ],
            ),
          ),

          /// Pencil icon in edit mode
          if (isEditing && isReadOnly == false)
            SvgPicture.asset(
              Assets.svgs.editIcon,
              width: SizeConfig.getWidth(22),
              height: SizeConfig.getHeight(22),
            ),
          if (isEditing && isCamera == true && isReadOnly==false)
            SvgPicture.asset(
              Assets.svgs.cameraIcon,
              width: SizeConfig.getWidth(22),
              height: SizeConfig.getHeight(18),
              color: AppColors.darkGrey,
            ),
          if (isEditing && isCalender == true)
            Container(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: SvgPicture.asset(
                Assets.svgs.calenderIcon,
                width: SizeConfig.getWidth(22),
                height: SizeConfig.getHeight(18),
                color: AppColors.darkGrey,
              ),
            ),
        ],
      ),
    );
  }
}
