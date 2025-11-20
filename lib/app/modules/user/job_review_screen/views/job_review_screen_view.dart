import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:nas_iii/app/modules/user/job_review_screen/controllers/job_review_screen_controller.dart';
import 'package:nas_iii/app/modules/user/job_review_screen/views/screens/job_review_widget.dart';

class JobReviewScreenView extends GetView<JobReviewScreenController> {
  const JobReviewScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: JobReviewWidget());
  }
}
