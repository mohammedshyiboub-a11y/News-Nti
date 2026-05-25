import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/Features/Home/Explore%20Screen/SearchScreen/manager/search_state.dart';

import '../../data/explore_repo.dart';

class SearchCubit extends Cubit<SearchState> {
  final ExploreRepo _exploreRepo;
  Timer? _debounce;

  SearchCubit(this._exploreRepo) : super(SearchInitial());

  void onQueryChanged(String query) {
    _debounce?.cancel();

    if (query.trim().isEmpty) {
      emit(SearchInitial());
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () {
      _search(query.trim());
    });
  }

  Future<void> _search(String query) async {
    emit(SearchLoading());

    final result = await _exploreRepo.fetchArticles(category: query);

    result.fold(
          (error) => emit(SearchError(message: error)),
          (articles) {
        if (articles.isEmpty) {
          emit(SearchEmpty(query: query));
        } else {
          emit(SearchSuccess(articles: articles, query: query));
        }
      },
    );
  }

  void clearSearch() {
    _debounce?.cancel();
    emit(SearchInitial());
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
