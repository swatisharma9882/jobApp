import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class LocationService {
  static bool _snackbarShown = false;

  /// Request location permission with full flow
  static Future<bool> requestPermission({bool openSettingsIfForeverDenied = true}) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      if (openSettingsIfForeverDenied) {
        await Geolocator.openAppSettings();
      }
      return false;
    }

    return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
  }

  static Future<bool> isPermissionForeverDenied() async {
    try {
      final permission = await Geolocator.checkPermission();
      return permission == LocationPermission.deniedForever;
    } catch (e) {
      return false;
    }
  }

  /// Get current position (lat, lon)
  static Future<Position?> getCurrentPosition({openSettingsIfForeverDeniedBValue = false}) async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return null;
      }

      bool hasPermission = await requestPermission(
        openSettingsIfForeverDenied: openSettingsIfForeverDeniedBValue,
      );
      if (!hasPermission) {
        if (!_snackbarShown) {
          _snackbarShown = true;
          SnackbarUtil.showError(
            title: S.current.locationPermission,
            S.current.locationPermissionRequiredToContinue,
          );

          Future.delayed(const Duration(seconds: 3), () => _snackbarShown = false);
        }
        return null;
      }
      return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    } catch (e) {
      AppLogger.instance.e("Location error: $e");
      return null;
    }
  }

  /// Get address from coordinates
  static Future<String?> getAddressFromLatLng(Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
      }
    } catch (e) {
      AppLogger.instance.e("Address error: $e");
    }
    return null;
  }
}
