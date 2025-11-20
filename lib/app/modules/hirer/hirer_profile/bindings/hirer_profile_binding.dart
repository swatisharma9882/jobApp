import 'package:get/get.dart';
import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/domain/repositories/hirer_profile_repository.dart';
import 'package:nas_iii/domain/repositories_impl/hirer_profile_repository_impl.dart';

import '../controllers/hirer_profile_controller.dart';

class HirerProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HirerProfileController>(() => HirerProfileController());

    Get.lazyPut<HirerProfileRepository>(
      () => HirerProfileRepositoryImpl(client: Get.find<ApiClient>()),
      fenix: true,
    );
  }
}
