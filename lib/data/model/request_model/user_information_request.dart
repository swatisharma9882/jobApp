import 'dart:io';

class UserInformationRequest {
  final String name;
  final String mobile;
  final String bio;
  final double lat;
  final double lng;
  final String address;
  final String? idPhoto;
  final String? profilePhoto;

  UserInformationRequest({
    required this.name,
    required this.mobile,
    required this.bio,
    required this.lat,
    required this.lng,
    required this.address,
    this.profilePhoto,
    this.idPhoto,
  });

  Map<String, File> getUploadFiles() {
    final files = <String, File>{};

    if (profilePhoto != null && profilePhoto!.isNotEmpty) {
      files["profilePhoto"] = File(profilePhoto!);
    }

    if (idPhoto != null && idPhoto!.isNotEmpty) {
      files["idPhoto"] = File(idPhoto!);
    }

    return files;
  }

  Map<String, dynamic> toJson() {
    return {"name": name, "mobile": mobile, "bio": bio, "lat": lat, "lng": lng, "address": address};
  }
}
