import 'author_model.dart';

class BookDetail {
  final String key;
  final String title;
  final String? description;
  final List<Author>? authors;
  final List<int>? coverIds;
  final String? firstPublishDate;
  final List<String>? subjects;
  final List<String>? subjectsPlaces;

  BookDetail({
    required this.key,
    required this.title,
    this.description,
    this.authors,
    this.coverIds,
    this.firstPublishDate,
    this.subjects,
    this.subjectsPlaces,
  });

  factory BookDetail.fromJson(Map<String, dynamic> json) {
    return BookDetail(
      key: json['key'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: _parseDescription(json['description']),
      authors: (json['authors'] as List<dynamic>?)
          ?.map((e) {
            final authorJson = e['author'];
            if (authorJson is Map<String, dynamic>) {
              return Author.fromJson(authorJson);
            }
            return null;
          })
          .whereType<Author>()
          .toList(),
      coverIds: (json['covers'] as List<dynamic>?)?.whereType<int>().toList(),
      firstPublishDate: json['first_publish_date'] as String?,
      subjects: (json['subjects'] as List<dynamic>?)
          ?.whereType<String>()
          .toList(),
      subjectsPlaces: (json['subject_places'] as List<dynamic>?)
          ?.whereType<String>()
          .toList(),
    );
  }

  static String? _parseDescription(dynamic description) {
    if (description == null) {
      return null;
    } else if (description is String) {
      return description;
    } else if (description is Map<String, dynamic>) {
      return description['value'] as String?;
    }
    return null;
  }
}
