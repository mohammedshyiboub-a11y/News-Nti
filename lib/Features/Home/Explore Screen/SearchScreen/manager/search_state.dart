
import '../../data/model_explore.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final List<ArticleModel> articles;
  final String query;

  SearchSuccess({required this.articles, required this.query});
}

class SearchEmpty extends SearchState {
  final String query;
  SearchEmpty({required this.query});
}

class SearchError extends SearchState {
  final String message;
  SearchError({required this.message});
}
