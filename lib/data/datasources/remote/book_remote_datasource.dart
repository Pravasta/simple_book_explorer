import 'dart:convert';

import 'package:simple_book_explorer/core/endpoint/app_endpoint.dart';
import 'package:simple_book_explorer/core/network/http_client.dart';
import 'package:simple_book_explorer/data/model/book_detail_model.dart';
import 'package:simple_book_explorer/data/model/book_item_model.dart';

abstract class BookRemoteDatasource {
  Future<List<BookItem>> fetchBooks();
  Future<BookDetail> fetchBookDetail(String key);
}

class BookRemoteDatasourceImpl implements BookRemoteDatasource {
  final CustomHttpClient _httpClient;
  final AppEndpoint _endpoint;

  BookRemoteDatasourceImpl(this._httpClient, this._endpoint);

  @override
  Future<BookDetail> fetchBookDetail(String key) async {
    final url = _endpoint.fetchBookDetail(key);
    final response = await _httpClient.get(url);

    final jsonData = jsonDecode(response.body) as Map<String, dynamic>;

    return BookDetail.fromJson(jsonData);
  }

  @override
  Future<List<BookItem>> fetchBooks() async {
    final url = _endpoint.fetchBooks();
    final response = await _httpClient.get(url);

    final jsonData = jsonDecode(response.body) as Map<String, dynamic>;
    final works = jsonData['works'] as List<dynamic>? ?? [];

    return works
        .map((bookJson) => BookItem.fromJson(bookJson as Map<String, dynamic>))
        .toList();
  }

  factory BookRemoteDatasourceImpl.create() {
    final httpClient = CustomHttpClient.create();
    final endpoint = AppEndpoint.create();

    return BookRemoteDatasourceImpl(httpClient, endpoint);
  }
}
