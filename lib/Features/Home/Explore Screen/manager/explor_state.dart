
import '../data/model_explore.dart';

abstract class ExploreState {}

class ExploreInitial extends ExploreState {}

class ExploreLoading extends ExploreState {}

class ExploreSuccess extends ExploreState {
  final List<ArticleModel> articles;
  final String selectedCategory;

  ExploreSuccess({
    required this.articles,
    required this.selectedCategory,
  });
}

class ExploreError extends ExploreState {
  final String message;

  ExploreError({required this.message});
}
