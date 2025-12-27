import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:simple_book_explorer/core/exception/network_exception.dart';
import 'package:simple_book_explorer/data/repositories/book_repository.dart';

import '../../../../data/model/book_detail_model.dart';
import '../../../../data/model/book_item_model.dart';

part 'book_state.dart';

class BookBloc extends Cubit<BookState> {
  BookBloc() : super(BookInitial());

  final BookRepository _bookRepository = BookRepositoryImpl.create();

  Future<void> fetchBooks() async {
    emit(BookLoading());
    try {
      final books = await _bookRepository.fetchBooks();
      emit(BookLoaded(books));
    } on NoInternetException {
      emit(BookNoInternet());
    } catch (e) {
      emit(BookError('Failed to fetch books: $e'));
    }
  }

  Future<void> fetchBookDetail(String key) async {
    emit(BookLoading());
    try {
      final bookDetail = await _bookRepository.fetchBookDetail(key);
      emit(BookDetailLoaded(bookDetail));
    } on NoInternetException {
      emit(BookNoInternet());
    } catch (e) {
      emit(BookError('Failed to fetch book detail: $e'));
    }
  }
}
