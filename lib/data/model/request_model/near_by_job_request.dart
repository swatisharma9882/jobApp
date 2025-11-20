class JobFilterRequest {
  final double lat;
  final double lng;
  final double? minPrice;
  final double? radius;
  final double? maxPrice;

  JobFilterRequest({
    required this.lat,
    required this.lng,
    this.minPrice,
    this.maxPrice,
    this.radius,
  });

  /// Convert to JSON for API request
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {'lat': lat, 'lng': lng};

    if (minPrice != null) data['minPrice'] = minPrice;
    if (maxPrice != null) data['maxPrice'] = maxPrice;
    if (radius != null) data['radius'] = radius;

    return data;
  }

  /// Optional: create from JSON if needed
  factory JobFilterRequest.fromJson(Map<String, dynamic> json) {
    return JobFilterRequest(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      minPrice: (json['minPrice'] as num).toDouble(),
      maxPrice: (json['maxPrice'] as num).toDouble(),
    );
  }
}
