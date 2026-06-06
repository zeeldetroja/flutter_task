import 'package:get/get.dart';
import '../../data/services/api_service.dart';
import '../../data/repositories/job_repository.dart';
import '../../modules/dashboard/controllers/job_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService(), fenix: true);
    Get.lazyPut<JobRepository>(() => JobRepository(Get.find<ApiService>()), fenix: true);
    Get.lazyPut<JobController>(() => JobController(Get.find<JobRepository>()), fenix: true);
  }
}
