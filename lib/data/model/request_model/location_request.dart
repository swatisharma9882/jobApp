class LocationRequest {
  final double lat;
  final double lng;

  LocationRequest({
    required this.lat,
    required this.lng,
  });

  // Convert Dart object to JSON
  Map<String, dynamic> toJson() {
    return {
      "lat": lat,
      "lng": lng,
    };
  }

  // Create Dart object from JSON
  factory LocationRequest.fromJson(Map<String, dynamic> json) {
    return LocationRequest(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }
}
