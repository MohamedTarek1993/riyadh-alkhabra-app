import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../home/domain/entities/club_event.dart';
import '../../domain/repositories/matches_repository.dart';

sealed class EventDetailState extends Equatable {
  const EventDetailState();

  @override
  List<Object?> get props => [];
}

class EventDetailInitial extends EventDetailState {
  const EventDetailInitial();
}

class EventDetailLoading extends EventDetailState {
  const EventDetailLoading();
}

class EventDetailSuccess extends EventDetailState {
  const EventDetailSuccess(this.event);

  final ClubEvent event;

  @override
  List<Object?> get props => [event];
}

class EventDetailError extends EventDetailState {
  const EventDetailError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class EventDetailCubit extends Cubit<EventDetailState> {
  EventDetailCubit(this._repository) : super(const EventDetailInitial());

  final MatchesRepository _repository;

  Future<void> load(int id) async {
    emit(const EventDetailLoading());
    final result = await _repository.fetchEvent(id);
    result.fold(
      (failure) => emit(EventDetailError(failure.message)),
      (event) => emit(EventDetailSuccess(event)),
    );
  }
}
