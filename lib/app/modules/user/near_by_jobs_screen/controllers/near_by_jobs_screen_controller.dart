import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/views/screens/bottom_sheet/sorting_bottom_sheet.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/views/screens/dialog/get_ready_dialog.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/views/screens/bottom_sheet/picking_job_card.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/views/screens/dialog/take_job_dialog.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/request_model/near_by_job_request.dart';
import 'package:nas_iii/data/model/response_model/accept_job_response.dart';
import 'package:nas_iii/data/model/response_model/near_by_job_response.dart';
import 'package:nas_iii/data/model/response_model/user_location.dart';
import 'package:nas_iii/domain/repositories/near_by_jobs_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/genric_dialog.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';
import 'package:nas_iii/presentation/widgets/custom_bottom_sheet.dart';
import '../../../../../generated/assets.dart';

class NearByJobsScreenController extends SuperController {
  final nearByJobRepo = Get.find<NearByJobsRepository>();
  final locationController = Get.find<LocationController>();

  // --- Observables ---
  final Rx<String> name = ''.obs;
  final RxBool isLoading = false.obs;
  final RxBool isUpdating = false.obs;
  final Rx<double> latitude = Rx(0);
  final Rx<double> longitude = Rx(0);
  final Rx<String> updatedJobId = Rx('');
  final Rxn<UserLocation> userLocation = Rxn();
  final Rxn<NearByJobResponse> nearByJobResponse = Rxn();
  final Rxn<Jobs> jobs = Rxn();
  final RxBool locationCheckedAfterPermission = true.obs;

  // --- Filters ---
  static const String MIN_AMOUNT = "0";
  static const String MAX_AMOUNT = "10000";
  static const String RADIUS = '5 - 10 km';
  final RxString selectedRadiusLabel = RADIUS.obs;
  final RxDouble selectedRadiusValue = 10000.0.obs;

  final TextEditingController minAmount = TextEditingController(text: MIN_AMOUNT);
  final TextEditingController maxAmount = TextEditingController(text: MAX_AMOUNT);

  bool firstLocationUpdate = true;
  Worker? _locationWatcher;
  bool _isDialogShowing = false;

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _getDataFromStorage();

      // _locationWatcher?.dispose();
      // _locationWatcher = everAll(
      //   [locationController.latitude, locationController.longitude],
      //       (_) async {
      //     if (firstLocationUpdate) {
      //       firstLocationUpdate = false;
      //       return;
      //     }
      //
      //     final lat = locationController.latitude.value;
      //     final lng = locationController.longitude.value;
      //
      //     if (lat != 0 && lng != 0 && !isLoading.value) {
      //       userLocation.value = UserLocation(
      //         latitude: lat,
      //         longitude: lng,
      //         address: locationController.address.value,
      //       );
      //       await _getJobs();
      //     }
      //   },
      // );
    });
  }

  Future<void> getJobs({bool isUpdate = false, bool isFilter = false}) async {
    if (isLoading.value) return;
    if (Get.context == null) return;

    isLoading.value = true;
    Get.closeAllSnackbars();

    try {
      final lat = userLocation.value?.latitude ?? 0;
      final lng = userLocation.value?.longitude ?? 0;

      if (lat == 0 || lng == 0) {
        locationCheckedAfterPermission.value = false;
        await locationController.fetchLocation(openSetting: true);
        return;
      }

      if (!isUpdate && !_isDialogShowing) {
        _isDialogShowing = true;
        showLoaderDialog(Get.context!, blurSigma: 3);
      }

      JobFilterRequest request = JobFilterRequest(
        lat: lat,
        lng: lng,
        radius: selectedRadiusValue.value,
        minPrice: double.parse(minAmount.text),
        maxPrice: double.parse(maxAmount.text),
      );

      final result = await nearByJobRepo.getJobs(request);
      locationCheckedAfterPermission.value = true;

      if (result is ApiSuccess<NearByJobResponse>) {
        nearByJobResponse.value = result.data;

        if (nearByJobResponse.value != null) {
          await Future.delayed(const Duration(milliseconds: 300));

          if (locationController.mapController != null) {
            locationController.markers.clear();
            locationController.addMarkersFromModel(
              nearByJobResponse.value!,
              callback: (index) {
                final job = nearByJobResponse.value?.data?[index];
                if (job == null) return;
                jobs.value = job;
                _showBottomSheet(job);
              },
            );
          }
        }

        if (Get.isDialogOpen ?? false) {
          Get.back();
          _isDialogShowing = false;
        }

        await Future.delayed(const Duration(milliseconds: 300));
        locationController.moveCameraToCurrentLocation();

        if (!isUpdate && !isFilter && Get.context != null) {
          _getReadyDialog(Get.context!);
        }
      } else if (result is ApiFailure<NearByJobResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        Get.back();
        _isDialogShowing = false;
      }
      isLoading.value = false;
    }
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return S.current.goodMorning;
    } else if (hour >= 12 && hour < 17) {
      return S.current.goodAfternoon;
    } else {
      return S.current.goodEvening;
    }
  }

  Future<void> _getDataFromStorage() async {
    name.value = AppStorage().getUserName() ?? '';

    final double lat = locationController.latitude.value;
    final double lng = locationController.longitude.value;
    final bool hasValidLocation = lat != 0.0 && lng != 0.0;
    final storedLocation = await AppStorage().getLocation();

    if (hasValidLocation) {
      userLocation.value = UserLocation(
        latitude: lat,
        longitude: lng,
        address: locationController.address.value,
      );
      await getJobs();
      return;
    } else if (storedLocation != null &&
        storedLocation.latitude != 0.0 &&
        storedLocation.longitude != 0.0) {
      userLocation.value = storedLocation;
      await getJobs();
      return;
    }

    await getJobs();
  }

  Future<void> _showBottomSheet(Jobs job) async {
    if (Get.context == null) return;
    BottomSheetCustom.show(
      context: Get.context!,
      height: SizeConfig.getHeight(240),
      child: PickingJobCard(job: job),
    );
  }

  Future<void> _getReadyDialog(BuildContext context) async {
    if (context.mounted) {
      CustomFullScreenDialog.show(context, icon: null, card: GetReadyDialog());
    }
  }

  Future<void> onTakeItDialog(BuildContext context) async {
    if (context.mounted) {
      Get.back();
      CustomFullScreenDialog.show(
        context,
        icon: Image.asset(Assets.imagesClockIcon, scale: 4.2),
        card: TakeJobDialog(),
      );
    }
  }

  Future<void> onAcceptJob(String jobId) async {
    if (isLoading.value) return;
    if (Get.context == null) return;

    isLoading.value = true;
    isUpdating.value = true;
    Get.closeAllSnackbars();

    showLoaderDialog(Get.context!);

    try {
      JobRequest request = JobRequest(jobId: jobId);
      final result = await nearByJobRepo.acceptJob(request);

      if (Get.isDialogOpen ?? false) Get.back();

      if (result is ApiSuccess<AcceptJobResponse>) {
        updatedJobId.value = result.data.data?.jobId ?? '';
        onTakeItDialog(Get.context!);
      } else if (result is ApiFailure<AcceptJobResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) Get.back();
      isLoading.value = false;
      isUpdating.value = false;
    }
  }

  Future<void> onFilterApply() async => getJobs(isFilter: true);

  Future<void> onSortBottomSheet() async => SortingBottomSheet.show();

  void updateRadius(String label) {
    selectedRadiusLabel.value = label;

    final regex = RegExp(r'(\d+(\.\d+)?)');
    final matches = regex.allMatches(label);

    if (matches.isNotEmpty) {
      final lastMatch = matches.last.group(0);
      double value = double.tryParse(lastMatch ?? '0') ?? 0.0;

      if (label.contains('km')) {
        value *= 1000;
      }
      selectedRadiusValue.value = value;
    } else {
      selectedRadiusValue.value = 0;
    }
  }

  void resetFilters() {
    selectedRadiusValue.value = 1000;
    selectedRadiusLabel.value = RADIUS;
    minAmount.text = MIN_AMOUNT;
    maxAmount.text = MAX_AMOUNT;
  }

  @override
  void onClose() {
    maxAmount.dispose();
    minAmount.dispose();
    locationController.markers.clear();
    _locationWatcher?.dispose();
    super.onClose();
  }

  @override
  void onDetached() {}

  @override
  void onHidden() {}

  @override
  void onInactive() {}

  @override
  void onPaused() {}

  @override
  void onResumed() async {}
}
