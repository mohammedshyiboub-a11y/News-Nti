import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/model/article_model.dart';
import '../../data/repo/article_repo.dart';
import '../state/article_state.dart';

class ArticleCubit extends Cubit<ArticleState> {
  final ArticleRepo articleRepo;

  ArticleCubit(this.articleRepo) : super(ArticleInitialState());

  static ArticleCubit get(BuildContext context) => BlocProvider.of<ArticleCubit>(context);

  List<ArticleModel> _articles = [];

  Future<void> getArticles({
    String? query,
    String? category,
    String? country,
  }) async {
    emit(ArticleLoadingState());

    final result = await articleRepo.getArticles(
      query: query,
      category: category,
      country: country,
    );

    result.fold(
      (error) => emit(ArticleErrorState(error)),
      (articles) {
        _articles = articles;
        emit(ArticleSuccessState(_articles));
      },
    );
  }

  void toggleBookmark(int index) {
    if (index >= 0 && index < _articles.length) {
      _articles[index] = _articles[index].copyWith(
        isBookmarked: !_articles[index].isBookmarked,
      );
      emit(ArticleSuccessState(List.from(_articles)));
    }
  }

  void toggleBookmarkOnDetail(ArticleModel article) {
    final updated = article.copyWith(isBookmarked: !article.isBookmarked);

    final index = _articles.indexWhere((a) => a.url == article.url);
    if (index != -1) {
      _articles[index] = updated;
    }

    emit(ArticleDetailState(updated));
    emit(ArticleSuccessState(List.from(_articles)));
  }
}
