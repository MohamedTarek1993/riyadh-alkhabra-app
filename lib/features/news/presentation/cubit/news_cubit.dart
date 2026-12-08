import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/news_category.dart';
import '../../domain/entities/news_post.dart';
import '../../domain/repositories/news_repository.dart';

sealed class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object?> get props => [];
}

class NewsInitial extends NewsState {
  const NewsInitial();
}

class NewsLoading extends NewsState {
  const NewsLoading();
}

class NewsSuccess extends NewsState {
  const NewsSuccess({
    required this.posts,
    required this.categories,
    this.selectedCategoryId,
    this.searchQuery = '',
  });

  final List<NewsPost> posts;
  final List<NewsCategory> categories;
  final int? selectedCategoryId;
  final String searchQuery;

  NewsSuccess copyWith({
    List<NewsPost>? posts,
    List<NewsCategory>? categories,
    int? selectedCategoryId,
    bool clearCategory = false,
    String? searchQuery,
  }) {
    return NewsSuccess(
      posts: posts ?? this.posts,
      categories: categories ?? this.categories,
      selectedCategoryId: clearCategory
          ? null
          : (selectedCategoryId ?? this.selectedCategoryId),
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
    posts,
    categories,
    selectedCategoryId,
    searchQuery,
  ];
}

class NewsError extends NewsState {
  const NewsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this._repository) : super(const NewsInitial());

  final NewsRepository _repository;

  List<NewsCategory> _categories = const [];
  int? _selectedCategoryId;
  String _searchQuery = '';

  Future<void> load() async {
    emit(const NewsLoading());

    final categoriesResult = await _repository.fetchCategories();
    categoriesResult.fold((failure) {
      // Categories are optional; continue with posts.
      _categories = const [];
    }, (categories) => _categories = categories);

    await _fetchPosts();
  }

  Future<void> selectCategory(int? categoryId) async {
    _selectedCategoryId = categoryId;
    emit(const NewsLoading());
    await _fetchPosts();
  }

  Future<void> search(String query) async {
    _searchQuery = query.trim();
    emit(const NewsLoading());
    await _fetchPosts();
  }

  Future<void> refresh() => _fetchPosts(keepCurrentUi: true);

  Future<void> _fetchPosts({bool keepCurrentUi = false}) async {
    if (!keepCurrentUi) {
      emit(const NewsLoading());
    }

    final result = await _repository.fetchPosts(
      perPage: 20,
      categoryId: _selectedCategoryId,
      search: _searchQuery.isEmpty ? null : _searchQuery,
    );

    result.fold(
      (failure) => emit(NewsError(failure.message)),
      (posts) => emit(
        NewsSuccess(
          posts: posts,
          categories: _categories,
          selectedCategoryId: _selectedCategoryId,
          searchQuery: _searchQuery,
        ),
      ),
    );
  }
}
