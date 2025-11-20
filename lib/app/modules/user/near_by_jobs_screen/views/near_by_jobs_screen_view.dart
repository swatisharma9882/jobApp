import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/controllers/near_by_jobs_screen_controller.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/views/screens/job_map_screen.dart';
import 'package:nas_iii/core/themes/colors.dart';

class NearByJobsScreenView extends GetView<NearByJobsScreenController> {
  const NearByJobsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(backgroundColor: AppColors.primary, body: JobMapScreen()),
    );
  }
}
