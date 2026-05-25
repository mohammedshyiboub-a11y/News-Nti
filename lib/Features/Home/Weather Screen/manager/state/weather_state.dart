
import '../../data/model/weather_model. dart.dart';

abstract class WeatherState {}

class WeatherInitialState extends WeatherState {}

class WeatherLoadingState extends WeatherState {}

class WeatherSuccessState extends WeatherState {
  final WeatherModel weather;

  WeatherSuccessState(this.weather);
}

class WeatherErrorState extends WeatherState {
  final String error;

  WeatherErrorState(this.error);
}