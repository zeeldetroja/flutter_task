import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/loading_view.dart';
import '../controllers/job_controller.dart';
import '../widgets/job_card.dart';
import '../widgets/search_bar_widget.dart';

class DashboardView extends GetView<JobController> {
  const DashboardView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HireHub'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          SearchBarWidget(
            onChanged: controller.searchJobs,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const LoadingView();
              }

              if (controller.errorMessage.value.isNotEmpty) {
                return ErrorView(
                  message: controller.errorMessage.value,
                  onRetry: controller.retryFetch,
                );
              }

              if (controller.filteredJobs.isEmpty) {
                return const Center(
                  child: Text('No jobs found.'),
                );
              }

              return ListView.builder(
                itemCount: controller.filteredJobs.length,
                itemBuilder: (context, index) {
                  final job = controller.filteredJobs[index];
                  return JobCard(
                    job: job,
                    onTap: () {
                      Get.toNamed(AppRoutes.jobDetail, arguments: job);
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
