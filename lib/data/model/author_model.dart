class Author {
  final String key;
  final String? name;

  Author({required this.key, this.name});

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      key: json['key'] as String? ?? '',
      name: json['name'] as String?,
    );
  }
}
