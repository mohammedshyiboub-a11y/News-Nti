import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/weather _repo.dart';
import '../state/weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherRepo weatherRepo;

  WeatherCubit(this.weatherRepo) : super(WeatherInitialState());

  static WeatherCubit get(context) => BlocProvider.of(context);

  Future<void> getWeather({required String city}) async {
    emit(WeatherLoadingState());

    final result = await weatherRepo.getWeather(city: city);

    result.fold(
          (error) => emit(WeatherErrorState(error)),
          (weather) => emit(WeatherSuccessState(weather)),
    );
  }
}
