import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';

class MapView extends GetView<LocationController> {
  final double initialZoom;
  final double? bottomPadding;
  final bool isLocationButton;

  const MapView({
    super.key,
    this.initialZoom = 14,
    this.bottomPadding = 20,
    this.isLocationButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Obx(
            () => GoogleMap(
              onMapCreated: controller.onMapCreated,
              initialCameraPosition: CameraPosition(
                target: controller.initialPosition,
                zoom: initialZoom,
              ),
              mapType: MapType.normal,
              buildingsEnabled: true,
              trafficEnabled: true,
              indoorViewEnabled: true,
              compassEnabled: true,
              markers: controller.markers.value,
              circles: controller.circles,
              onTap: controller.updateSelectedPosition,
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
            ),
          ),

          /// Current Location Button
          if (isLocationButton)
            Positioned(
              bottom: bottomPadding,
              right: 20,
              child: FloatingActionButton(
                backgroundColor: AppColors.primary,
                onPressed: () => controller.moveCameraToCurrentLocation(),
                child: const Icon(Icons.my_location),
              ),
            ),

          /// Optional: Show selected address
          // Positioned(
          //   top: 40,
          //   left: 20,
          //   right: 20,
          //   child: Obx(() {
          //     return Container(
          //       padding: const EdgeInsets.all(12),
          //       decoration: BoxDecoration(
          //         color: Colors.white.withOpacity(0.9),
          //         borderRadius: BorderRadius.circular(12),
          //       ),
          //       child: Text(
          //         controller.address.value.isNotEmpty
          //             ? controller.address.value
          //             : "Tap on map to select location",
          //         style: const TextStyle(
          //           fontSize: 16,
          //           fontWeight: FontWeight.w500,
          //         ),
          //       ),
          //     );
          //   }),
          // ),
        ],
      ),
    );
  }
}
