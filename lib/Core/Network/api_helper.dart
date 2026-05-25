import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../Cache/cache_keys.dart';

abstract class ApiHelper {
  static late Dio dio;

  static void init() {
    dio = Dio(
      BaseOptions(
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (options.path.contains('newsapi.org')) {
            options.queryParameters.addAll({'apiKey': CacheKeys.newsApiKey});
          }
          return handler.next(options);
        },
        onResponse: (response, handler) => handler.next(response),
        onError: (error, handler) => handler.next(error),
      ),
    );
  }

  static Future<Either<String, Map<String, dynamic>>> get({
    required String url,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final Map<String, dynamic> params = queryParameters ?? {};

      if (url.contains('openweathermap.org')) {
        params.addAll({'appid': CacheKeys.weatherApiKey});
      }

      var response = await dio.get(
        url,
        queryParameters: params,
        options: Options(headers: headers),
      );

      return Right(response.data as Map<String, dynamic>);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  static String _handleError(dynamic e) {
    if (e is DioException) {
      if (e.response?.data != null && e.response?.data is Map<String, dynamic>) {
        return e.response?.data['message'] ?? 'Something went wrong';
      }
      return e.message ?? 'Network error';
    }
    return 'Unexpected error occurred';
  }
}