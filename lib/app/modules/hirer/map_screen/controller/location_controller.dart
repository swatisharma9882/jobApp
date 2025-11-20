import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/service/map_service.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/data/model/response_model/near_by_job_response.dart';
import 'package:nas_iii/data/model/response_model/user_location.dart';
import 'package:nas_iii/generated/assets.dart';

class LocationController extends GetxController {
  final Rx<double> latitude = 0.0.obs;
  final Rx<double> longitude = 0.0.obs;
  final Rx<String> address = "".obs;
  late BitmapDescriptor pinIcon;
  final RxBool hasLocationPermission = false.obs;
  final RxBool isLocationServiceEnabled = false.obs;
  final Rx<LatLng> selectedPosition = const LatLng(0, 0).obs;

  final RxBool showCurrentLocationMarker = true.obs;
  final String currentMarkerId = "selected";

  final RxBool hasModelMarkers = false.obs;

  GoogleMapController? mapController;
  StreamSubscription<ServiceStatus>? _serviceStatusStream;

  final RxSet<Marker> markers = <Marker>{}.obs;
  final circles = <Circle>{}.obs;

  LatLng get initialPosition => LatLng(
    latitude.value == 0.0 ? 0.0 : latitude.value,
    longitude.value == 0.0 ? 0.0 : longitude.value,
  );

  @override
  void onInit() {
    setCustomPin();
    _listenToLocationServiceStatus();
    _checkInitialStatus();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    fetchLocationAndMoveCamera();
  }

  @override
  void onClose() {
    _serviceStatusStream?.cancel();
    super.onClose();
  }

  void _listenToLocationServiceStatus() {
    _serviceStatusStream = Geolocator.getServiceStatusStream().listen((status) {
      final enabled = status == ServiceStatus.enabled;
      isLocationServiceEnabled.value = enabled;

      // When GPS is re-enabled, try fetching location again
      if (enabled) {
        fetchLocation();
      }
    });
  }

  /// Check current status at startup
  Future<void> _checkInitialStatus() async {
    isLocationServiceEnabled.value = await Geolocator.isLocationServiceEnabled();
    hasLocationPermission.value = await LocationService.requestPermission(
      openSettingsIfForeverDenied: false,
    );
  }

  Future<void> getPermission() async {
    bool granted = await LocationService.requestPermission(openSettingsIfForeverDenied: true);
    hasLocationPermission.value = granted;

    // Update location service state
    isLocationServiceEnabled.value = await Geolocator.isLocationServiceEnabled();

    if (granted && isLocationServiceEnabled.value) {
      await fetchLocation();
    }
  }

  Future<void> setCustomPin() async {
    pinIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 58)),
      Assets.imagesGoogleLocationPin,
    );
  }

  Future<void> onMapCreated(GoogleMapController controller) async {
    mapController = controller;
    // if (latitude.value != 0.0 && longitude.value != 0.0) {
    //   updateMarker(initialPosition);
    // }

    if (selectedPosition.value.latitude != 0.0 && selectedPosition.value.longitude != 0.0) {
      updateMarker(selectedPosition.value);
      await moveCamera(selectedPosition.value);
    }
  }

  Future<void> fetchLocationAndMoveCamera() async {
    await fetchLocation();
    final pos = LatLng(latitude.value, longitude.value);
    selectedPosition.value = pos;
    updateMarker(pos);
    moveCamera(pos);
  }

  Future<void> moveCamera(LatLng pos) async {
    if (mapController != null) {
      await mapController!.animateCamera(CameraUpdate.newLatLngZoom(pos, 14));
    }
  }

  Future<void> updateSelectedPosition(LatLng pos) async {
    selectedPosition.value = pos;
    if (!hasModelMarkers.value) {
      updateMarker(pos);
    }

    final position = Position(
      latitude: pos.latitude,
      longitude: pos.longitude,
      timestamp: DateTime.now(),
      accuracy: 0.0,
      altitude: 0.0,
      heading: 0.0,
      speed: 0.0,
      speedAccuracy: 0.0,
      altitudeAccuracy: 0.0,
      headingAccuracy: 0,
    );

    final localAddress = await LocationService.getAddressFromLatLng(position);
    if (localAddress != null) {
      address.value = localAddress;
    }
  }

  void updateMarker(LatLng pos) {
    markers.removeWhere((m) => m.markerId.value == "selected");
    if (!showCurrentLocationMarker.value) return;
    markers.add(
      Marker(
        markerId: const MarkerId("selected"),
        position: pos,
        draggable: true,
        onDragEnd: updateSelectedPosition,
        icon: pinIcon,
      ),
    );
  }

  Future<void> fetchLocation({openSetting = false}) async {
    try {
      final position = await LocationService.getCurrentPosition(
        openSettingsIfForeverDeniedBValue: openSetting,
      );
      if (position != null) {
        latitude.value = position.latitude;
        longitude.value = position.longitude;
        final localAddress = await LocationService.getAddressFromLatLng(position);
        hasLocationPermission.value = true;
        if (localAddress != null) {
          address.value = localAddress;
        }

        final userLocation = UserLocation(
          latitude: position.latitude,
          longitude: position.longitude,
          address: localAddress ?? '',
        );
        await AppStorage().saveLocation(userLocation);
      } else {
        hasLocationPermission.value = false;
      }
    } catch (e) {
      hasLocationPermission.value = false;
      AppLogger.instance.e("Fetch location error: $e");
    }
  }

  Future<void> moveCameraToCurrentLocation() async {
    showCurrentLocationMarker.value = true;
    final pos = LatLng(latitude.value, longitude.value);
    selectedPosition.value = pos;
    if (!hasModelMarkers.value) {
      updateMarker(pos);
    }

    await moveCamera(pos);
  }

  Future<void> addMarkersFromModel(
    NearByJobResponse models, {
    required void Function(int) callback,
  }) async {
    if (models.data == null) return;
    showCurrentLocationMarker.value = false;
    hasModelMarkers.value = true;

    markers.removeWhere((m) => m.markerId.value == currentMarkerId);

    Set<Marker> newMarkers = {};

    BitmapDescriptor redIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(58, 58)),
      Assets.imagesRedLocation,
    );
    BitmapDescriptor blueIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(45, 52)),
      Assets.imagesBlueLocation,
    );

    final data = models.data!;
    final half = (data.length / 2).ceil();
    for (int i = 0; i < models.data!.length; i++) {
      final iconPicture = (i < half) ? Assets.imagesBlueLocationIcon : Assets.imagesRedLocation;
      BitmapDescriptor icon = await bitmapDescriptorWithText(
        baseAssetPath: iconPicture,
        text: models.data?[i].moneyOffered.toString() ?? '',
        size: SizeConfig.getHeight(140),
      );

      final model = models.data![i];

      final marker = Marker(
        markerId: MarkerId('${model.sId}_'),
        position: LatLng(
          model.location?.coordinates?.last ?? 28.762223,
          model.location?.coordinates?.first ?? 77.322453,
        ),
        icon: icon,
        // infoWindow: InfoWindow(
        //   title: model.title ?? "",
        //   snippet: model.description ?? model.address ?? "",
        //   onTap: () {
        //     callback(i);
        //   },
        // ),
        onTap: () {
          HapticFeedback.heavyImpact();
          callback(i);
        },
      );
      newMarkers.add(marker);
    }
    markers.addAll(newMarkers);
    // markers.refresh();
  }

  Future<void> addMarkersFromModelAssistance(
    AppliedAssistance models, {
    required void Function(int) callback,
  }) async {
    if (models.acceptedUsers == null) return;
    showCurrentLocationMarker.value = false;
    hasModelMarkers.value = true;
    markers.removeWhere((m) => m.markerId.value == currentMarkerId);
    Set<Marker> newMarkers = {};
    BitmapDescriptor redIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(58, 58)),
      Assets.imagesRedLocation,
    );
    BitmapDescriptor blueIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(45, 52)),
      Assets.imagesBlueLocation,
    );

    final data = models.acceptedUsers!;
    final half = (data.length / 2).ceil();
    for (int i = 0; i < models.acceptedUsers!.length; i++) {
      final icon = (i < half) ? blueIcon : redIcon;
      final model = models.acceptedUsers![i];

      final marker = Marker(
        markerId: MarkerId('${model.sId}_'),
        position: LatLng(model.lat ?? 0, model.lng ?? 0),
        icon: icon,
        // infoWindow: InfoWindow(
        //   title: model.title ?? "",
        //   snippet: model.description ?? model.address ?? "",
        //   onTap: () {
        //     callback(i);
        //   },
        // ),
        onTap: () {
          HapticFeedback.lightImpact();
          callback(i);
        },
      );
      newMarkers.add(marker);
    }
    markers.addAll(newMarkers);
  }

  Future<BitmapDescriptor> bitmapDescriptorWithText({
    required String text, // price
    String baseAssetPath = Assets.imagesBlueLocation,
    double size = 180,
    double fontSize = 18,
    Color textColor = AppColors.locationIconPriceColor,
  }) async {
    final ByteData data = await rootBundle.load(baseAssetPath);
    final Uint8List bytes = data.buffer.asUint8List();
    final ui.Codec codec = await ui.instantiateImageCodec(bytes);
    final ui.FrameInfo fi = await codec.getNextFrame();

    final double originalWidth = fi.image.width.toDouble();
    final double originalHeight = fi.image.height.toDouble();

    final double aspectRatio = originalWidth / originalHeight;
    final double targetHeight = size.toDouble();
    final double targetWidth = targetHeight * aspectRatio;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paint = Paint()..isAntiAlias = true;

    final dx = (size - targetWidth) / 2;
    canvas.drawImageRect(
      fi.image,
      Rect.fromLTWH(0, 0, originalWidth, originalHeight),
      Rect.fromLTWH(dx, 0, targetWidth, targetHeight),
      paint,
    );

    final jdPainter = TextPainter(
      text: TextSpan(
        text: "JD",
        style: TextStyle(fontSize: fontSize * 0.9, fontWeight: FontWeight.bold, color: textColor),
      ),
      textDirection: TextDirection.ltr,
    );
    jdPainter.layout();

    final pricePainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: textColor),
      ),
      textDirection: TextDirection.ltr,
    );
    pricePainter.layout();

    final totalHeight = jdPainter.height + pricePainter.height + 2;
    final startY = (targetHeight / 2.5) - (totalHeight / 2);
    final jdOffset = Offset((size - jdPainter.width) / 2, startY);
    jdPainter.paint(canvas, jdOffset);

    final priceOffset = Offset((size - pricePainter.width) / 2, startY + jdPainter.height + 2);
    pricePainter.paint(canvas, priceOffset);

    final img = await recorder.endRecording().toImage(size.toInt(), size.toInt());
    final pngBytes = await img.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(pngBytes!.buffer.asUint8List());
  }

  ///TODO: this code comment for the future purpose

  ///  Convert URL image to BitmapDescriptor
  /*Future<BitmapDescriptor> _bitmapDescriptorFromUrl(String url, {int width = 120}) async {
    final response = await http.get(Uri.parse(url));
    final Uint8List bytes = response.bodyBytes;

    final codec = await ui.instantiateImageCodec(bytes, targetWidth: width);
    final frame = await codec.getNextFrame();
    final data = await frame.image.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.bytes(data!.buffer.asUint8List());
  }*/

  ///Covert image in to static icon
  // Future<BitmapDescriptor> bitmapDescriptorFromUrlWithBase({
  //   required String imageUrl,
  //   required String baseAssetPath,
  //   int baseSize = 70,
  //   double overlayScale = 0.6,
  //   double borderWidth = 2,
  // }) async {
  //   try {
  //     //  Load base marker image (HD)
  //     // final ByteData baseData = await rootBundle.load(baseAssetPath);
  //     // final Uint8List baseBytes = baseData.buffer.asUint8List();
  //     // final ui.Codec baseCodec = await ui.instantiateImageCodec(baseBytes);
  //     // final ui.FrameInfo baseFrame = await baseCodec.getNextFrame();
  //
  //     final ByteData baseData = await rootBundle.load(baseAssetPath);
  //     final Uint8List baseBytes = baseData.buffer.asUint8List();
  //     final ui.Codec baseCodec = await ui.instantiateImageCodec(
  //       baseBytes,
  //       targetWidth: baseSize, // Decode directly at target size
  //       targetHeight: baseSize,
  //     );
  //     final ui.FrameInfo baseFrame = await baseCodec.getNextFrame();
  //     //  Load network overlay image (profile/model)
  //     final http.Response response = await http.get(Uri.parse(imageUrl));
  //     final Uint8List overlayBytes = response.bodyBytes;
  //     final ui.Codec overlayCodec = await ui.instantiateImageCodec(overlayBytes);
  //     final ui.FrameInfo overlayFrame = await overlayCodec.getNextFrame();
  //
  //     //  Prepare canvas
  //     final recorder = ui.PictureRecorder();
  //     final canvas = ui.Canvas(recorder);
  //     final paint = ui.Paint()..isAntiAlias = true;
  //
  //     //  Draw base image scaled to desired size
  //     canvas.drawImageRect(
  //       baseFrame.image,
  //       Rect.fromLTWH(0, 0, baseFrame.image.width.toDouble(), baseFrame.image.height.toDouble()),
  //       Rect.fromLTWH(0, 0, baseSize.toDouble(), baseSize.toDouble()),
  //       paint,
  //     );
  //
  //
  //     final overlaySize = baseSize * overlayScale;
  //     final dx = (baseSize - overlaySize) / 2;
  //     final dy = (baseSize - overlaySize) / 2.8;
  //     final overlayRect = Rect.fromLTWH(dx, dy, overlaySize, overlaySize);
  //
  //     // Clip to circle
  //     canvas.save();
  //     canvas.clipPath(ui.Path()..addOval(overlayRect));
  //
  //     // Draw overlay image
  //     canvas.drawImageRect(
  //       overlayFrame.image,
  //       Rect.fromLTWH(
  //         0,
  //         0,
  //         overlayFrame.image.width.toDouble(),
  //         overlayFrame.image.height.toDouble(),
  //       ),
  //       overlayRect,
  //       paint,
  //     );
  //     canvas.restore();
  //
  //
  //     final borderPaint = ui.Paint()
  //       ..style = ui.PaintingStyle.stroke
  //       ..strokeWidth = borderWidth
  //       ..color = const ui.Color(0xFFFFFFFF)
  //       ..isAntiAlias = true;
  //     canvas.drawOval(overlayRect, borderPaint);
  //
  //
  //     final finalImage = await recorder.endRecording().toImage(baseSize, baseSize);
  //     final pngBytes = await finalImage.toByteData(format: ui.ImageByteFormat.png);
  //
  //
  //     return BitmapDescriptor.bytes(pngBytes!.buffer.asUint8List());
  //   } catch (e) {
  //     print(" Error creating marker icon: $e");
  //     return BitmapDescriptor.defaultMarker;
  //   }
  // }
}
