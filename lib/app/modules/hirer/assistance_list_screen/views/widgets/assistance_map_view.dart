import 'package:flutter/material.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/view/map_view.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class AssistanceMapView extends StatelessWidget {
  const AssistanceMapView({super.key});



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          AssistanceHeader(
            height: SizeConfig.getHeight(135),
            greeting: "Selected Assistance",
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: SizeConfig.getTextSize(18),
            ),
          ),
          Expanded(child: MapView(isLocationButton: false)),
        ],
      ),
    );
  }
}
