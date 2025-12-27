import '../../../../core/injection/injection.dart';
import '../../../../data/model/author_model.dart';

class BookUtils {
  static String getCoverUrl(int? coverId) {
    if (coverId == null || coverId < 0) {
      return '';
    }

    return 'https://${Injection.baseImageUrl}/$coverId-M.jpg';
  }

  static String getAuthor(List<Author> authors) {
    if (authors.isEmpty) {
      return 'Unknown Author';
    }
    return authors.map((e) => e.name).join(', ');
  }
}
