import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../Core/Network/api_helper.dart';
import '../../../../../Core/Network/end_points.dart';
import '../../../Explore Screen/data/model_explore.dart';
import '../state/home_state.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);

  Future<void> getWeather({required String city}) async {
    emit(HomeWeatherLoadingState());

    final result = await ApiHelper.get(
      url: '${EndPoints.weatherBaseUrl}${EndPoints.weather}',
      queryParameters: {
        'q': city,
        'units': 'metric',
      },
    );

    result.fold(
      (error) => emit(HomeWeatherErrorState(error)),
      (data) => emit(
        HomeWeatherSuccessState(
          condition: data['weather'][0]['main'] ?? '',
          temp: (data['main']['temp'] as num).toDouble(),
        ),
      ),
    );
  }

  Future<void> fetchTopHeadlines({String country = 'us'}) async {
    emit(HomeNewsLoadingState());

    final result = await ApiHelper.get(
      url: '${EndPoints.newsBaseUrl}${EndPoints.topHeadlines}',
      queryParameters: {
        'country': country,
        'pageSize': '10',
      },
    );

    result.fold(
      (error) => emit(HomeNewsErrorState(error)),
      (data) {
        final articles = (data['articles'] as List<dynamic>)
            .map((e) => ArticleModel.fromJson(e as Map<String, dynamic>))
            .where((a) => a.title.isNotEmpty)
            .toList();

        emit(HomeNewsSuccessState(articles));
      },
    );
  }
}
