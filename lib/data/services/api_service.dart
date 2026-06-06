import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../shared/constants/api_constants.dart';

class ApiService {
  final http.Client _client = http.Client();

  Future<Map<String, dynamic>> fetchJobs() async {
    try {
      final response = await _client
          .get(Uri.parse(ApiConstants.jobBoardEndpoint))
          .timeout(const Duration(seconds: ApiConstants.timeoutDuration));

      if (response.statusCode == 200) {
        final decodedData = json.decode(response.body);
        if (decodedData is Map<String, dynamic>) {
          return decodedData;
        } else {
          throw Exception('Invalid JSON format from API.');
        }
      } else {
        throw Exception('Failed to load jobs. Status Code: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No Internet connection. Please try again.');
    } on TimeoutException {
      throw Exception('The request timed out. Please try again.');
    } on FormatException {
      throw Exception('Bad response format.');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
