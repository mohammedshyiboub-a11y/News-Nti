import 'package:dartz/dartz.dart';
import '../../../../../Core/Network/api_helper.dart';
import '../../../../../Core/Network/end_points.dart';
import '../model/article_model.dart';

abstract class ArticleRepo {
  Future<Either<String, List<ArticleModel>>> getArticles({
    String? query,
    String? category,
    String? country,
  });
}

class ArticleRepoImpl extends ArticleRepo {
  @override
  Future<Either<String, List<ArticleModel>>> getArticles({
    String? query,
    String? category,
    String? country,
  }) async {
    final Map<String, dynamic> params = {};

    String endpoint;

    if (query != null && query.isNotEmpty) {
      endpoint = '${EndPoints.newsBaseUrl}${EndPoints.everything}';
      params['q'] = query;
      params['sortBy'] = 'publishedAt';
    } else {
      endpoint = '${EndPoints.newsBaseUrl}${EndPoints.topHeadlines}';
      if (category != null) params['category'] = category;
      params['country'] = country ?? 'us';
    }

    final result = await ApiHelper.get(
      url: endpoint,
      queryParameters: params,
    );

    return result.fold(
          (error) => Left(error),
          (data) {
        try {
          final articles = (data['articles'] as List)
              .map((e) => ArticleModel.fromJson(e))
              .toList();
          return Right(articles);
        } catch (e) {
          return Left('Failed to parse articles');
        }
      },
    );
  }
}
