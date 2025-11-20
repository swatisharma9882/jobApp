import 'dart:io';

class JobRequestModel {
  final String title;
  final String description;
  final String? imagePath;
  final String address;
  final double lat;
  final double lng;
  final double moneyOffered;

  JobRequestModel({
    required this.title,
    required this.description,
    required this.address,
    required this.lat,
    required this.lng,
    required this.moneyOffered,
    this.imagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'address': address,
      'lat': lat,
      'lng': lng,
      'moneyOffered': moneyOffered,
    };
  }

  factory JobRequestModel.fromJson(Map<String, dynamic> json) {
    return JobRequestModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      lat: (json['lat'] ?? 0).toDouble(),
      lng: (json['lng'] ?? 0).toDouble(),
      moneyOffered: (json['moneyOffered'] ?? 0).toDouble(),
    );
  }

  Map<String, File> getUploadFiles() {
    final files = <String, File>{};

    if (imagePath?.isNotEmpty == true) {
      files["image"] = File(imagePath ?? '');
    }

    return files;
  }
}
