import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:nas_iii/app/modules/hirer/job_post_screen/views/screens/job_success_dialog.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/common_file_picker.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/job_request.dart';
import 'package:nas_iii/data/model/response_model/job_response.dart';
import 'package:nas_iii/domain/repositories/job_repository.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/genric_dialog.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class JobPostScreenController extends GetxController {
  final jobRepo = Get.find<JobRepository>();
  var locationController = Get.find<LocationController>();
  final jobFormKey = GlobalKey<FormState>();
  final Rx<String> customerName = ''.obs;
  final Rx<String> userProfile = ''.obs;
  final Rxn<double> keyboardHeight = Rxn();
  final Rxn<String> address = Rxn();
  final Rx<String> title = "".obs;
  final Rxn<String> imagePath = Rxn();
  final Rx<String> description = "".obs;
  final Rx<int> moneyOffered = 0.obs;
  final isLoading = false.obs;
  final Rx<LatLng> selectedPosition = const LatLng(37.7749, -122.4194).obs;

  final descriptionFocusNode = FocusNode();
  final amountFocusNode = FocusNode();

  ///Edit text controllers
  final TextEditingController titleEditController = TextEditingController();
  final TextEditingController descriptionEditController = TextEditingController();
  final TextEditingController moneyOfferedEditController = TextEditingController();

  @override
  void onInit() {
    _getFetchLocation();
    _getDataFromStorage();
    super.onInit();
  }

  _getDataFromStorage() {
    customerName.value = ' ${AppStorage().getUserName()}';
    userProfile.value = AppStorage().getProfile() ?? '';
  }

  _getFetchLocation() {
    locationController.markers.clear();
    locationController.fetchLocation();
  }

  Future<void> pickPhotoFile(BuildContext context) async {
    final PickedFileResult? result = await FilePickerUtil.pickImageFromCameraOrGallery(context);

    if (result != null) {
      imagePath.value = result.path;
    }
  }

  Future<void> postJobDialog(BuildContext context) async {
    CustomFullScreenDialog.show(
      context,
      icon: Image.asset(Assets.imagesDoneTick, scale: 4.2),
      card: JobSuccessDialog(),
      dismissible: false,
    );
  }

  void setLocationData() {
    selectedPosition.value = locationController.selectedPosition.value;
    address.value = locationController.address.value;
  }

  Future<void> onCreateJob() async {
    if (isLoading.value) return;
    if (!(locationController.hasLocationPermission.value) ||
        address.value == null ||
        address.value!.isEmpty) {
      SnackbarUtil.showError("Please enable location and select a valid address before posting.");
      return;
    }
    isLoading.value = true;
    if (jobFormKey.currentState!.validate()) {
      try {
        JobRequestModel request = JobRequestModel(
          title: titleEditController.text,
          description: descriptionEditController.text,
          address: address.value ?? '',
          lat: selectedPosition.value.latitude,
          lng: selectedPosition.value.longitude,
          imagePath: imagePath.value,
          moneyOffered: double.parse(moneyOfferedEditController.text),
        );
        Get.closeAllSnackbars();
        showLoaderDialog(Get.context!);
        final result = await jobRepo.createJob(request);

        if (Get.isDialogOpen ?? false) {
          Get.back();
        }
        if (result is ApiSuccess<JobResponseModel>) {
          postJobDialog(Get.context!);
        } else if (result is ApiFailure<JobResponseModel>) {
          SnackbarUtil.showError(result.error.message);
        }
      } catch (e) {
        SnackbarUtil.showError('${S.current.error} $e');
      } finally {
        if (Get.isDialogOpen ?? false) {
          await Future.delayed(Duration(milliseconds: 1500));
          Get.back();
        }
        isLoading.value = false;
      }
    } else {
      isLoading.value = false;
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }
}
