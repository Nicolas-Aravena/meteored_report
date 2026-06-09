class SavedLocation {
  final String name;
  final String query;

  SavedLocation({required this.name, required this.query});

  Map<String, dynamic> toJson() => {'name': name, 'query': query};

  factory SavedLocation.fromJson(Map<String, dynamic> json) {
    return SavedLocation(
      name: json['name'] as String,
      query: json['query'] as String,
    );
  }
}
