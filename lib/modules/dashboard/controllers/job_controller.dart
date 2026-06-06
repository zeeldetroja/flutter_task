import 'package:get/get.dart';
import '../../../data/models/job_model.dart';
import '../../../data/repositories/job_repository.dart';

class JobController extends GetxController {
  final JobRepository _jobRepository;

  JobController(this._jobRepository);

  final RxList<JobModel> jobs = <JobModel>[].obs;
  final RxList<JobModel> filteredJobs = <JobModel>[].obs;
  
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  
  final RxSet<String> bookmarks = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchJobs();
  }

  Future<void> fetchJobs() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final fetchedJobs = await _jobRepository.fetchJobs();
      jobs.assignAll(fetchedJobs);
      filteredJobs.assignAll(fetchedJobs);
      
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  void searchJobs(String query) {
    if (query.isEmpty) {
      filteredJobs.assignAll(jobs);
      return;
    }

    final lowerQuery = query.toLowerCase();
    final results = jobs.where((job) {
      final titleMatch = job.title.toLowerCase().contains(lowerQuery);
      final companyMatch = job.companyName.toLowerCase().contains(lowerQuery);
      return titleMatch || companyMatch;
    }).toList();
    
    filteredJobs.assignAll(results);
  }

  void toggleBookmark(String slug) {
    if (bookmarks.contains(slug)) {
      bookmarks.remove(slug);
    } else {
      bookmarks.add(slug);
    }
  }

  void retryFetch() {
    fetchJobs();
  }
}
