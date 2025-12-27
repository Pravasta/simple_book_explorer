import 'package:simple_book_explorer/core/injection/env.dart';
import 'package:simple_book_explorer/core/network/http_client.dart';

import '../../main_app.dart';

class Injection {
  static const String fontFamily = 'Inter';
  // static final AppSharedPrefKey sharedPrefKey = AppSharedPrefKey();
  static final HttpClient httpClient = CustomHttpClient.create();
  static final String baseUrl = appEnvironment.baseURL;
  static final String baseImageUrl = appEnvironment.baseImageUrl;
  static final bool isDevelopMode = appEnvironment.isDevelopMode;
  // static final HeaderProvider headerProvider = AppHeaderProvider.create();
}
