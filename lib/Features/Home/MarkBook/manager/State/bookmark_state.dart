import '../../../Explore Screen/data/model_explore.dart';
abstract class BookmarkState {}

class BookmarkInitial extends BookmarkState {}

class BookmarkLoading extends BookmarkState {}

class BookmarkSuccess extends BookmarkState {
  final List<ArticleModel> bookmarks;
  BookmarkSuccess(this.bookmarks);
}

class BookmarkError extends BookmarkState {
  final String message;
  BookmarkError(this.message);
}
