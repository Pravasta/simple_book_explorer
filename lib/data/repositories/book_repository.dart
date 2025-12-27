import 'package:simple_book_explorer/data/datasources/remote/book_remote_datasource.dart';
import 'package:simple_book_explorer/data/model/book_detail_model.dart';
import 'package:simple_book_explorer/data/model/book_item_model.dart';

abstract class BookRepository {
  Future<List<BookItem>> fetchBooks();
  Future<BookDetail> fetchBookDetail(String key);
}

class BookRepositoryImpl implements BookRepository {
  final BookRemoteDatasource _remoteDatasource;

  BookRepositoryImpl(this._remoteDatasource);

  @override
  Future<BookDetail> fetchBookDetail(String key) async {
    return _remoteDatasource.fetchBookDetail(key);
  }

  @override
  Future<List<BookItem>> fetchBooks() async {
    return _remoteDatasource.fetchBooks();
  }

  factory BookRepositoryImpl.create() {
    return BookRepositoryImpl(BookRemoteDatasourceImpl.create());
  }
}
