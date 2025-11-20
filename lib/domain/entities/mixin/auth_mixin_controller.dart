import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/signup_request.dart';
import 'package:nas_iii/data/model/response_model/signup_response.dart';
import 'package:nas_iii/domain/repositories/auth_repository.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

mixin AuthControllerMixin {
  final AuthRepository _repo = AuthRepository();
  final loginRepo = Get.find<LoginRepository>();
  final locationController = Get.find<LocationController>();
  final Rxn<SignupResponse> response = Rxn();

  Future<void> signInWithGoogle() async {
    try {
      final user = await _repo.signInWithGoogle();
      if (user != null) {
        Get.closeAllSnackbars();
        showLoaderDialog(Get.context!);
        SignupRequest request = SignupRequest(
          name: user.displayName ?? '',
          email: user.email ?? '',
          lat: locationController.latitude.value,
          lng: locationController.longitude.value,
          address: locationController.address.value,
          socialImageUrl: user.photoURL,
          fcmToken: await NotificationService().getToken() ?? '',
          isSocial: true,
        );
        var result = await loginRepo.signup(request);
        if (Get.isDialogOpen ?? false) {
          Get.back();
        }

        if (result is ApiSuccess<SignupResponse>) {
          response.value = result.data;
          SnackbarUtil.showSuccess(result.data.message ?? '');
          if (result.data.data?.isProfileCompleted == false) {
            Get.toNamed(Routes.USER_INFORMATION, arguments: response.value);
          } else {
            saveLogin(response.value);
            await Future.delayed(Duration(milliseconds: 500));
            Get.offAllNamed(Routes.HOME_SCREEN);
          }
        } else if (result is ApiFailure<SignupResponse>) {
          SnackbarUtil.showError(result.error.message);
          AppLogger.instance.e(result.error);
        }
      }
    } catch (e) {
      AppLogger.instance.e(e);
      SnackbarUtil.showError(title: S.current.error, e.toString());
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
    }
  }

  Future<void> signInWithFacebook() async {
    try {
      final user = await _repo.signInWithFacebook();
      if (user != null) {
        Get.closeAllSnackbars();
        showLoaderDialog(Get.context!);
        SignupRequest request = SignupRequest(
          name: user.displayName ?? '',
          email: user.email ?? '',
          lat: locationController.latitude.value,
          lng: locationController.longitude.value,
          address: locationController.address.value,
          socialImageUrl: user.photoURL,
          isSocial: true,
          fcmToken: await NotificationService().getToken() ?? '',
        );
        var result = await loginRepo.signup(request);
        if (Get.isDialogOpen ?? false) {
          Get.back();
        }

        if (result is ApiSuccess<SignupResponse>) {
          response.value = result.data;
          SnackbarUtil.showSuccess(result.data.message ?? '');
          if (result.data.data?.isProfileCompleted == false) {
            Get.toNamed(Routes.USER_INFORMATION, arguments: response.value);
          } else {
            saveLogin(response.value);
            Get.offAllNamed(Routes.HOME_SCREEN);
          }
        } else if (result is ApiFailure<SignupResponse>) {
          SnackbarUtil.showError(result.error.message);
          AppLogger.instance.e(result.error);
        }
      }
    } catch (e) {
      AppLogger.instance.e(e);
      SnackbarUtil.showError(title: S.current.error, e.toString());
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
    }
  }

  Future<void> saveLogin(SignupResponse? signupResponse) async {
    try {
      await AppStorage().setLoggedIn(true);
      final userData = signupResponse?.data;
      await Future.wait([
        AppStorage().saveUserId(userData?.id ?? ''),
        AppStorage().saveUserName(userData?.name ?? ''),
        AppStorage().saveUserEmail(userData?.email ?? ''),
        AppStorage().saveProfile(userData?.profilePhoto ?? ''),
      ]);
    } catch (e) {
      AppLogger.instance.e('Error saving user info: $e');
    }
  }

  Future<void> signOut() async {
    await _repo.signOut();
    Get.snackbar('Logout', S.current.signedOutSuccessfully);
  }
}
