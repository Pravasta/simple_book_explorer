import 'package:simple_book_explorer/data/model/author_model.dart';

class BookItem {
  final String key;
  final String title;
  final List<Author> authors;
  final int? coverId;

  BookItem({
    required this.key,
    required this.title,
    required this.authors,
    this.coverId,
  });

  factory BookItem.fromJson(Map<String, dynamic> json) {
    var authorsJson = json['authors'] as List<dynamic>? ?? [];
    List<Author> authorsList = authorsJson
        .map((authorJson) => Author.fromJson(authorJson))
        .toList();

    return BookItem(
      key: json['key'] as String,
      title: json['title'] as String,
      authors: authorsList,
      coverId: json['cover_id'] as int?,
    );
  }
}
