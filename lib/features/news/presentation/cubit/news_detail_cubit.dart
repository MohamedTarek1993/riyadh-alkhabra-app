import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/news_post.dart';
import '../../domain/repositories/news_repository.dart';

sealed class NewsDetailState extends Equatable {
  const NewsDetailState();

  @override
  List<Object?> get props => [];
}

class NewsDetailInitial extends NewsDetailState {
  const NewsDetailInitial();
}

class NewsDetailLoading extends NewsDetailState {
  const NewsDetailLoading();
}

class NewsDetailSuccess extends NewsDetailState {
  const NewsDetailSuccess(this.post);

  final NewsPost post;

  @override
  List<Object?> get props => [post];
}

class NewsDetailError extends NewsDetailState {
  const NewsDetailError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class NewsDetailCubit extends Cubit<NewsDetailState> {
  NewsDetailCubit(this._repository) : super(const NewsDetailInitial());

  final NewsRepository _repository;

  Future<void> load(int id) async {
    emit(const NewsDetailLoading());
    final result = await _repository.fetchPost(id);
    result.fold(
      (failure) => emit(NewsDetailError(failure.message)),
      (post) => emit(NewsDetailSuccess(post)),
    );
  }
}
