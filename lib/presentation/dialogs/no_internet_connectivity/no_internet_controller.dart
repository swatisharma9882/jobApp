import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/presentation/dialogs/genric_dialog.dart';
import 'no_internet_screen.dart';

class ConnectivityController extends GetxController {
  late StreamSubscription<List<ConnectivityResult>> _subscription;
  RxBool isConnected = false.obs;
  final RxBool isRetrying = false.obs;

  @override
  void onInit() {
    super.onInit();
    _listenConnectivity();
  }

  Future<void> _listenConnectivity() async {
    _subscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> resultList,
    ) {
      bool currentlyConnected =
          resultList.isNotEmpty &&
          resultList.any((r) => r == ConnectivityResult.wifi || r == ConnectivityResult.mobile);
      // AppLogger.instance.t("-----> listen$currentlyConnected");
      _handleConnectivityChange(currentlyConnected);
    });
  }

  Future<void> _handleConnectivityChange(bool currentlyConnected) async {
    if (isConnected.value != currentlyConnected) {
      isConnected.value = currentlyConnected;

      if (!currentlyConnected) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!(Get.isDialogOpen ?? false)) {
            CustomFullScreenDialog.show(
              Get.context!,
              icon: const SizedBox(),
              card: InternetDialog(onRetry: retryConnection),
              backgroundColor: Colors.black54,
              dismissible: false,
            );
          }
        });
      } else {
        await Future.delayed(Duration(milliseconds: 2000));
        Get.back();
      }
    } else {
      isRetrying.value = false;
    }
  }

  /// Retry button logic
  Future<void> retryConnection() async {
    isRetrying.value = true;
    final List<ConnectivityResult> connectivityResult = await Connectivity().checkConnectivity();
    bool currentlyConnected =
        connectivityResult == [ConnectivityResult.mobile, ConnectivityResult.wifi];

    // AppLogger.instance.t("-----> retry$currentlyConnected");
    _handleConnectivityChange(currentlyConnected);
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }
}
