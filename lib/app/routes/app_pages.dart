import 'package:get/get.dart';
import '../../modules/dashboard/views/dashboard_view.dart';
import '../../modules/job_detail/views/job_detail_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
    ),
    GetPage(
      name: AppRoutes.jobDetail,
      page: () => const JobDetailView(),
    ),
  ];
}
