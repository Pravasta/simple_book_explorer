part of 'book_bloc.dart';

sealed class BookState extends Equatable {
  const BookState();

  @override
  List<Object> get props => [];
}

final class BookInitial extends BookState {}

final class BookLoading extends BookState {}

final class BookLoaded extends BookState {
  final List<BookItem> books;

  const BookLoaded(this.books);

  @override
  List<Object> get props => [books];
}

final class BookError extends BookState {
  final String message;

  const BookError(this.message);

  @override
  List<Object> get props => [message];
}

final class BookDetailLoaded extends BookState {
  final BookDetail bookDetail;

  const BookDetailLoaded(this.bookDetail);

  @override
  List<Object> get props => [bookDetail];
}

final class BookNoInternet extends BookState {}
