import '../../../../core/network/error_mapper.dart';
import '../../domain/entities/job_opening.dart';
import '../../domain/repositories/jobs_repository.dart';
import '../datasources/jobs_remote_data_source.dart';

class JobsRepositoryImpl implements JobsRepository {
  JobsRepositoryImpl(this._remote);

  final JobsRemoteDataSource _remote;

  @override
  Future<List<JobOpening>> fetchJobs() async {
    try {
      return await _remote.fetchJobs();
    } catch (error) {
      throw mapExceptionToFailure(error);
    }
  }
}
