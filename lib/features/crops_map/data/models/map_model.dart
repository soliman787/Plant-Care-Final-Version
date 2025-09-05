class MapModel {
  final double latitude;
  final double longitude;
  final String name;

  MapModel({
    required this.latitude,
    required this.longitude,
    required this.name,
  });

  factory MapModel.fromJson(Map<String, dynamic> json) {
    return MapModel(
      latitude: double.parse(json['lat']),
      longitude: double.parse(json['lon']),
      name: json['display_name'] ?? "Location",
    );
  }
}
