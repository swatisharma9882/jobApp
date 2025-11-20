import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_status.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/location_request.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/data/model/response_model/user_location.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

import '../../map_screen/controller/location_controller.dart';

class HomeScreenController extends GetxController {
  final locationController = Get.find<LocationController>();
  final loginRepo = Get.find<LoginRepository>();
  final Rx<String> customerName = ''.obs;
  final Rx<String> userProfile = ''.obs;
  final Rxn<UserLocation> userLocation = Rxn();

  final isLoading = false.obs;

  @override
  void onReady() {
    getDataFromStorage();
    setStatusBarTheme();
    _listenToLocationChanges();
    NotificationService().requestAndroidNotificationPermission();
    super.onReady();
  }

  void _listenToLocationChanges() {
    everAll(
      [locationController.hasLocationPermission, locationController.isLocationServiceEnabled],
          (values) async {
        final hasPermission = locationController.hasLocationPermission.value;
        final isEnabled = locationController.isLocationServiceEnabled.value;

        if (hasPermission && isEnabled) {
          await _updateUserLocation();
        }
      },
    );
  }

  Future<void> getDataFromStorage() async {
    customerName.value = AppStorage().getUserName() ?? '';
    userProfile.value = AppStorage().getProfile() ?? '';
    userLocation.value = await AppStorage().getLocation();
    locationController.fetchLocation();
  }

  Future<void> _updateUserLocation() async {
    if (isLoading.value) return;

    isLoading.value = true;
    try {
      await locationController.fetchLocation();
      final lat = locationController.latitude.value;
      final lng = locationController.longitude.value;

      if (lat == 0.0 && lng == 0.0) {
        SnackbarUtil.showError(S.current.unableToGetCurrentLocation);
        return;
      }

      final request = LocationRequest(lat: lat, lng: lng);
      final result = await loginRepo.updateLocation(request);

      if (result is ApiSuccess<SuccessResponseModel>) {
        userLocation.value = UserLocation(
          latitude: lat,
          longitude: lng,
          address: locationController.address.value,
        );

        await AppStorage().saveLocation(userLocation.value!);
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error} $e');
    } finally {
      isLoading.value = false;
    }
  }

  setStatusBarTheme() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppStatusBar.setStatusBar(color: AppColors.primary, iconBrightness: Brightness.dark);
    });
  }
}
