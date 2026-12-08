import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../home/domain/entities/club_event.dart';
import '../../domain/repositories/matches_repository.dart';

sealed class MatchesState extends Equatable {
  const MatchesState();

  @override
  List<Object?> get props => [];
}

class MatchesInitial extends MatchesState {
  const MatchesInitial();
}

class MatchesLoading extends MatchesState {
  const MatchesLoading();
}

class MatchesSuccess extends MatchesState {
  const MatchesSuccess({required this.upcoming, required this.past});

  final List<ClubEvent> upcoming;
  final List<ClubEvent> past;

  @override
  List<Object?> get props => [upcoming, past];
}

class MatchesError extends MatchesState {
  const MatchesError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class MatchesCubit extends Cubit<MatchesState> {
  MatchesCubit(this._repository) : super(const MatchesInitial());

  final MatchesRepository _repository;

  Future<void> load() async {
    emit(const MatchesLoading());
    await _fetch();
  }

  Future<void> refresh() => _fetch();

  Future<void> _fetch() async {
    final result = await _repository.fetchEvents();
    result.fold((failure) => emit(MatchesError(failure.message)), (events) {
      final List<ClubEvent> upcoming = events
          .where((event) => !event.isPast)
          .toList();
      final List<ClubEvent> past = events
          .where((event) => event.isPast)
          .toList();
      upcoming.sort(_byDisplayDate);
      past.sort((a, b) => _byDisplayDate(b, a));
      emit(MatchesSuccess(upcoming: upcoming, past: past));
    });
  }

  static int _byDisplayDate(ClubEvent a, ClubEvent b) {
    final DateTime aDate =
        a.displayDate ?? DateTime.fromMillisecondsSinceEpoch(0);
    final DateTime bDate =
        b.displayDate ?? DateTime.fromMillisecondsSinceEpoch(0);
    return aDate.compareTo(bDate);
  }
}
