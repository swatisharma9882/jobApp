import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_list_screen/views/widgets/assign_job_dialog.dart';
import 'package:nas_iii/app/modules/hirer/assistance_list_screen/views/widgets/dropdown_menu.dart';
import 'package:nas_iii/app/modules/hirer/assistance_list_screen/views/widgets/info_job_card.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/app_status.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/response_model/accepted_assistance_response.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/data/model/response_model/dropdown_list_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/assistance_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/genric_dialog.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';
import 'package:nas_iii/presentation/widgets/custom_bottom_sheet.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../generated/assets.dart';

class AssistanceListScreenController extends GetxController {
  final assistanceRepo = Get.find<AssistanceRepository>();
  final locationController = Get.find<LocationController>();

  final Rx<String> selectedJobTitle = ''.obs;
  final Rx<String> selectedJobId = ''.obs;
  final Rx<String> selectedUserId = ''.obs;
  final Rx<bool> isMapInteractive = Rx(false);
  final Rxn<AppliedAssistance> appliedAssistanceData = Rxn();

  Rx<bool> noJobPost = Rx(false);

  final RxList<DropDownMenuItem> jobs = RxList();
  final RxList<AcceptedUsers> assistanceUserList = RxList();

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getDropdownList();
    });

    super.onInit();
  }

  Future<void> _getDropdownList() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      var result = await assistanceRepo.getDropDown();

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      jobs.clear();
      assistanceUserList.clear();
      appliedAssistanceData.value = null;

      if (result is ApiSuccess<DropdownListResponse>) {
        final jobData = result.data.data;

        if (jobData == null || jobData.isEmpty) {
          noJobPost.value = true;
          selectedJobId.value = '';
          selectedJobTitle.value = S.current.noJobFound;
        } else {
          noJobPost.value = false;
          jobs.addAll(jobData);

          final firstJob = jobs.first;
          selectedJobId.value = firstJob.sId ?? '';
          selectedJobTitle.value = firstJob.title ?? '';
          isLoading.value = false;
          if (selectedJobId.value.isNotEmpty) {
            await _getAssistanceList(isUpdate: true);
          }
        }
      } else if (result is ApiFailure<DropdownListResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(const Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  Future<void> _getAssistanceList({bool isUpdate = false}) async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();

    if (!isUpdate) {
      showLoaderDialog(Get.context!);
    }

    try {
      JobRequest request = JobRequest(jobId: selectedJobId.value);
      var result = await assistanceRepo.getAppliedAssistanceList(request);

      if (!isUpdate) {
        if (Get.isDialogOpen ?? false) {
          Get.back();
        }
      }

      if (result is ApiSuccess<AppliedAssistanceListResponse>) {
        if (result.data.data != null) {
          if (assistanceUserList.isNotEmpty) {
            assistanceUserList.clear();
          }
          assistanceUserList.addAll(result.data.data?.acceptedUsers ?? []);
          appliedAssistanceData.value = result.data.data;
          locationController.markers.clear();
          locationController.addMarkersFromModelAssistance(
            result.data.data!,
            callback: (index) {
              _showBottomSheet(index);
            },
          );
        }
      } else if (result is ApiFailure<AppliedAssistanceListResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (!isUpdate) {
        if (Get.isDialogOpen ?? false) {
          await Future.delayed(Duration(milliseconds: 1500));
          Get.back();
        }
      }
      isLoading.value = false;
    }
  }

  /// Call this after fetching jobs from API
  void openJobDropdown() async {
    if (jobs.isEmpty) return;

    await JobSelector.show(
      jobs: jobs,
      onSelected: (id) {
        final job = jobs.firstWhere((job) => job.sId == id);
        selectedJobId.value = id;
        selectedJobTitle.value = job.title ?? '';
        // if (Get.isBottomSheetOpen ?? false) {
        //   Get.back();
        // }
        _getAssistanceList(isUpdate: true);
      },
      onDelete: (id) => onDeleteJob(id),
    );
  }

  Future<void> selectAssistant(AcceptedUsers value) async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      JobRequest request = JobRequest(jobId: selectedJobId.value, userId: value.sId);
      var result = await assistanceRepo.acceptAssistanceRequest(request);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<AcceptedAssistanceResponse>) {
        isLoading.value = false;
        onAcceptAssistanceDialog(Get.context!, value);
      } else if (result is ApiFailure<AcceptedAssistanceResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  Future<void> onDeleteJob(String id) async {

    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      JobRequest request = JobRequest(jobId: id);
      var result = await assistanceRepo.onDeleteJob(request);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<SuccessResponseModel>) {
        isLoading.value = false;
        SnackbarUtil.showError(result.data.message ?? '');
        _getDropdownList();
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackbarUtil.showError(title: S.current.deleteJob,result.error.message,duration: 2);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  Future<void> onAcceptAssistanceDialog(BuildContext context, AcceptedUsers value) async {
    CustomFullScreenDialog.show(
      context,
      icon: Image.asset(Assets.imagesDoneTick, scale: 4.4),
      card: AssignedJobDialog(
        assignedName: value.name ?? '',
        rating: value.rating ?? 0,
        onCall: () {
          makePhoneCall(phoneNumber: value.mobile ?? '');
        },
        onChat: () {
          Get.toNamed(Routes.USER_CHAT_SCREEN);
        },
        onWhatsApp: () {
          openWhatsApp(phoneNumber: value.mobile ?? '');
        },
        onClose: () {
          Get.back();
          if (Get.currentRoute == Routes.ASSISTANCE_LIST_SCREEN) {
            refreshList();
          } else {
            Get.back();
          }
        },
      ),
    );
  }

  Future<void> openWhatsApp({required String phoneNumber, String? message}) async {
    final encodedMessage = Uri.encodeComponent(message ?? "Hello!");
    final Uri whatsappUri = Uri.parse("https://wa.me/$phoneNumber?text=$encodedMessage");

    try {
      final launched = await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      if (!launched) {
        Get.snackbar("Error", "Could not open WhatsApp");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to launch WhatsApp: $e");
    }
  }

  Future<void> makePhoneCall({required String phoneNumber}) async {
    final Uri phoneUri = Uri.parse("tel:$phoneNumber");

    try {
      final launched = await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
      if (!launched) {
        Get.snackbar("Error", "Could not start the call");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to make call: $e");
    }
  }

  Future<void> _showBottomSheet(int index) async {
    var acceptedUser = assistanceUserList[index];
    BottomSheetCustom.show(
      context: Get.context!,
      height: SizeConfig.getHeight(270),
      child: InfoJobCard(
        acceptedUser: acceptedUser,
        jobName: appliedAssistanceData.value?.title ?? '',
      ),
    );
  }

  Future<void> onViewProfile(AcceptedUsers userData) async {
    Get.toNamed(Routes.ASSISTANCE_PROFILE_SCREEN, arguments: {
      "id": userData.sId,
      "title": appliedAssistanceData.value?.title??'',
    },)?.then((result) {
      AppLogger.instance.i(result);
      if (result == true) {
        selectAssistant(userData);
      }
    });
  }

  Future<void> refreshList() async {
    if (Get.currentRoute == Routes.ASSISTANCE_LIST_SCREEN) {
      _getDropdownList();
    } else {
      Get.back();
    }
  }

  setStatusBarTheme() {
    AppStatusBar.setStatusBar(color: AppColors.primary, iconBrightness: Brightness.light);
  }
}
