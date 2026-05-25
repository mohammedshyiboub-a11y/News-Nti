import '../../data/model/article_model.dart';

abstract class ArticleState {}

class ArticleInitialState extends ArticleState {}

class ArticleLoadingState extends ArticleState {}

class ArticleSuccessState extends ArticleState {
  final List<ArticleModel> articles;
  ArticleSuccessState(this.articles);
}

class ArticleErrorState extends ArticleState {
  final String error;
  ArticleErrorState(this.error);
}

class ArticleDetailState extends ArticleState {
  final ArticleModel article;
  ArticleDetailState(this.article);
}
