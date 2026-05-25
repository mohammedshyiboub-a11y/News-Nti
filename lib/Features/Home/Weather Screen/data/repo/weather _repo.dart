import 'package:dartz/dartz.dart';
import '../../../../../Core/Network/api_helper.dart';
import '../../../../../Core/Network/end_points.dart';
import '../model/weather_model. dart.dart';

abstract class WeatherRepo {
  Future<Either<String, WeatherModel>> getWeather({
    required String city,
  });
}

class WeatherRepoImpl extends WeatherRepo {
  @override
  Future<Either<String, WeatherModel>> getWeather({
    required String city,
  }) async {
    final result = await ApiHelper.get(
      url: '${EndPoints.weatherBaseUrl}${EndPoints.weather}',
      queryParameters: {
        'q': city,
        'units': 'metric',
      },
    );

    return result.fold(
          (error) => Left(error),
          (data) {
        try {
          return Right(WeatherModel.fromJson(data));
        } catch (e) {
          return const Left('Parse Error');
        }
      },
    );
  }
}