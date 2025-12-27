enum Environment { development, production, staging, testing }

extension EnvironmentExtension on Environment {
  String get value {
    switch (this) {
      case Environment.development:
        return 'development';
      case Environment.production:
        return 'production';
      case Environment.staging:
        return 'staging';
      case Environment.testing:
        return 'testing';
    }
  }

  String get baseURL {
    switch (this) {
      case Environment.development:
        return 'openlibrary.org';
      case Environment.production:
        return 'openlibrary.org';
      case Environment.staging:
        return 'https://staging.com';
      case Environment.testing:
        return 'https://testing.com';
    }
  }

  String get baseImageUrl {
    switch (this) {
      case Environment.development:
        return 'covers.openlibrary.org/b/id';
      case Environment.production:
        return 'covers.openlibrary.org/b/id';
      case Environment.staging:
        return 'covers.openlibrary.org/b/id';
      case Environment.testing:
        return 'covers.openlibrary.org/b/id';
    }
  }

  bool get isDevelopMode {
    switch (this) {
      case Environment.development:
        return true;
      case Environment.production:
        return false;
      case Environment.staging:
        return false;
      case Environment.testing:
        return true;
    }
  }
}
