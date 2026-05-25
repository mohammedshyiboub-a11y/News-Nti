import 'package:dartz/dartz.dart';

import '../model/new_model.dart';

abstract class HomeRepo {
  Future<Either<String, Map<String, dynamic>>> fetchWeather({
    required String lat,
    required String lon,
  });

  Future<Either<String, List<NewsModel>>> fetchEverythingNews({
    required String query,
  });

  Future<Either<String, List<NewsModel>>> fetchTopHeadlines({
    String? category,
    String? country,
  });
}