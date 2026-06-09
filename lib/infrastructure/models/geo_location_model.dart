class GeoLocation {
  final String name;
  final String displayName;
  final double latitude;
  final double longitude;

  GeoLocation({
    required this.name,
    required this.displayName,
    required this.latitude,
    required this.longitude,
  });

  factory GeoLocation.fromJson(Map<String, dynamic> json) {
    return GeoLocation(
      name: json['name'] ?? '',
      displayName: json['display_name'] ?? '',
      latitude: double.parse(json['lat'] ?? '0'),
      longitude: double.parse(json['lon'] ?? '0'),
    );
  }
}
