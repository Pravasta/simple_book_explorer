import '../injection/injection.dart';
import 'uri_helper.dart';

class AppEndpoint {
  final String _baseUrl;

  AppEndpoint({required String baseUrl}) : _baseUrl = baseUrl;

  Uri fetchBooks({int limit = 10}) {
    return UriHelper.createUrl(
      host: _baseUrl,
      path: 'subjects/love.json',
      queryParameters: {'limit': limit},
    );
  }

  Uri fetchBookDetail(String key) {
    return UriHelper.createUrl(host: _baseUrl, path: '$key.json');
  }

  factory AppEndpoint.create() {
    return AppEndpoint(baseUrl: Injection.baseUrl);
  }
}
