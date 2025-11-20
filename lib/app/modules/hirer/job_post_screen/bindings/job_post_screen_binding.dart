import 'package:get/get.dart';
import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/domain/repositories/job_repository.dart';
import 'package:nas_iii/domain/repositories_impl/job_repository_impl.dart';

import '../controllers/job_post_screen_controller.dart';

class JobPostScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobPostScreenController>(() => JobPostScreenController());

    Get.lazyPut<JobRepository>(() => JobRepositoryImpl(client: Get.find<ApiClient>()), fenix: true);
  }
}
