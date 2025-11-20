import 'package:get/get.dart';
import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/domain/repositories/near_by_jobs_repository.dart';
import 'package:nas_iii/domain/repositories_impl/near_by_job_repository_impl.dart';

import '../controllers/near_by_jobs_screen_controller.dart';

class NearByJobsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NearByJobsScreenController>(() => NearByJobsScreenController());

    Get.lazyPut<NearByJobsRepository>(() => NearByJobRepositoryImpl(client: Get.find<ApiClient>()));
  }
}
