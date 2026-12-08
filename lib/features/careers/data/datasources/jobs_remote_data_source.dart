import '../../../../core/network/wordpress_api.dart';
import '../../domain/entities/job_opening.dart';

class JobsRemoteDataSource {
  JobsRemoteDataSource(this._api);

  final WordpressApi _api;

  Future<List<JobOpening>> fetchJobs() async {
    final List<dynamic> raw = await _api.getJobs(perPage: 20);
    return raw
        .whereType<Map>()
        .map((item) => JobOpening.fromJson(Map<String, dynamic>.from(item)))
        .where((job) => job.title.isNotEmpty)
        .toList();
  }
}
