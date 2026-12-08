import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/failure.dart';
import '../../domain/entities/job_opening.dart';
import '../../domain/repositories/jobs_repository.dart';

sealed class JobsState extends Equatable {
  const JobsState();

  @override
  List<Object?> get props => [];
}

class JobsLoading extends JobsState {
  const JobsLoading();
}

class JobsReady extends JobsState {
  const JobsReady(this.jobs);

  final List<JobOpening> jobs;

  @override
  List<Object?> get props => [jobs];
}

class JobsFailure extends JobsState {
  const JobsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class JobsCubit extends Cubit<JobsState> {
  JobsCubit(this._repository) : super(const JobsLoading());

  final JobsRepository _repository;

  Future<void> load() async {
    emit(const JobsLoading());
    try {
      emit(JobsReady(await _repository.fetchJobs()));
    } on Failure catch (error) {
      emit(JobsFailure(error.message));
    }
  }
}
