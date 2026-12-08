import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../entities/news_category.dart';
import '../entities/news_post.dart';

abstract class NewsRepository {
  Future<Either<Failure, List<NewsCategory>>> fetchCategories();

  Future<Either<Failure, List<NewsPost>>> fetchPosts({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? search,
  });

  Future<Either<Failure, NewsPost>> fetchPost(int id);
}
