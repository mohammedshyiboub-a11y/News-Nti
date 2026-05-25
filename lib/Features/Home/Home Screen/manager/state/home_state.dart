import '../../../Explore Screen/data/model_explore.dart';

abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class HomeWeatherLoadingState extends HomeStates {}
class HomeWeatherSuccessState extends HomeStates {
  final String condition;
  final double temp;
  HomeWeatherSuccessState({required this.condition, required this.temp});
}
class HomeWeatherErrorState extends HomeStates {
  final String message;
  HomeWeatherErrorState(this.message);
}

class HomeNewsLoadingState extends HomeStates {}
class HomeNewsSuccessState extends HomeStates {
  final List<ArticleModel> articles;
  HomeNewsSuccessState(this.articles);
}
class HomeNewsErrorState extends HomeStates {
  final String message;
  HomeNewsErrorState(this.message);
}
