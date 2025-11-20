
class UserLocation {
  final double latitude;
  final double longitude;
  final String address;

  UserLocation({required this.latitude, required this.longitude, required this.address});

  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
    'address': address,
  };

  static UserLocation fromJson(Map<String, dynamic> json) => UserLocation(
    latitude: json['latitude'],
    longitude: json['longitude'],
    address: json['address'],
  );
}
