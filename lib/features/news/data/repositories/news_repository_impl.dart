import 'package:dartz/dartz.dart';

import '../../../../core/network/error_mapper.dart';
import '../../../../core/network/failure.dart';
import '../../domain/entities/news_category.dart';
import '../../domain/entities/news_post.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_data_source.dart';

class NewsRepositoryImpl implements NewsRepository {
  NewsRepositoryImpl(this._remote);

  final NewsRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<NewsCategory>>> fetchCategories() async {
    try {
      return Right(await _remote.fetchCategories());
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }

  @override
  Future<Either<Failure, List<NewsPost>>> fetchPosts({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? search,
  }) async {
    try {
      return Right(
        await _remote.fetchPosts(
          page: page,
          perPage: perPage,
          categoryId: categoryId,
          search: search,
        ),
      );
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }

  @override
  Future<Either<Failure, NewsPost>> fetchPost(int id) async {
    try {
      return Right(await _remote.fetchPost(id));
    } catch (error) {
      return Left(mapExceptionToFailure(error));
    }
  }
}
