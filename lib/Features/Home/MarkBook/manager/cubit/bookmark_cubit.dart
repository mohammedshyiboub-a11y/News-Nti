import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/bookmark_repo.dart';
import '../State/bookmark_state.dart';

class BookmarkCubit extends Cubit<BookmarkState> {
  final BookmarkRepo _repo;

  BookmarkCubit(this._repo) : super(BookmarkInitial());

  void fetchBookmarks() {
    emit(BookmarkLoading());
    try {
      final data = _repo.getBookmarks();
      emit(BookmarkSuccess(data));
    } catch (e) {
      emit(BookmarkError(e.toString()));
    }
  }

  void removeBookmark(String title) {
    if (state is BookmarkSuccess) {
      final currentList = (state as BookmarkSuccess).bookmarks;
      final newList = currentList.where((item) => item.title != title).toList();
      emit(BookmarkSuccess(newList));
    }
  }
}
