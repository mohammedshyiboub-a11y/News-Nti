import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/explore_repo.dart';
import 'explor_state.dart';

class ExploreCubit extends Cubit<ExploreState> {
  final ExploreRepo _exploreRepo;

  static const List<String> categories = [
    'Travel',
    'Technology',
    'Business',
    'Health',
    'Science',
  ];

  String _selectedCategory = categories.first;

  ExploreCubit(this._exploreRepo) : super(ExploreInitial());

  String get selectedCategory => _selectedCategory;

  Future<void> fetchArticles({String? category}) async {
    _selectedCategory = category ?? _selectedCategory;
    emit(ExploreLoading());

    final result = await _exploreRepo.fetchArticles(
      category: _selectedCategory,
    );

    result.fold(
          (error) => emit(ExploreError(message: error)),
          (articles) => emit(
        ExploreSuccess(
          articles: articles,
          selectedCategory: _selectedCategory,
        ),
      ),
    );
  }

  void changeCategory(String category) {
    if (category == _selectedCategory) return;
    fetchArticles(category: category);
  }
}
