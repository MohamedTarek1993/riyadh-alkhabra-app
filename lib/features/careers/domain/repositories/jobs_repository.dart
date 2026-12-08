import '../entities/job_opening.dart';

abstract interface class JobsRepository {
  Future<List<JobOpening>> fetchJobs();
}
