import '../models/job_model.dart';
import '../services/api_service.dart';

class JobRepository {
  final ApiService _apiService;

  JobRepository(this._apiService);

  Future<List<JobModel>> fetchJobs() async {
    final data = await _apiService.fetchJobs();
    if (data.containsKey('data') && data['data'] is List) {
      final List<dynamic> jobsList = data['data'];
      return jobsList.map((json) => JobModel.fromJson(json)).toList();
    } else {
      throw Exception('Unexpected data format: Missing "data" list.');
    }
  }
}
