import 'dart:io';

import 'package:nas_iii/presentation/widgets/extension_files.dart';

class UpdateProfileRequest {
  final String name;
  final String mobile;
  final String bio;
  final double lng;
  final double lat;
  final String address;
  final String? uploadIdPath;
  final DateTime? dateOfBirth;
  final String? uploadPhotoPath;

  UpdateProfileRequest({
    required this.name,
    required this.mobile,
    required this.bio,
    required this.lng,
    required this.lat,
    required this.address,
    required this.uploadIdPath,
    this.dateOfBirth,
    this.uploadPhotoPath
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "mobile": mobile,
      "bio": bio,
      "lng": lng,
      "lat": lat,
      "address": address,
      'dob':dateOfBirth?.toApiDate()
    };
  }

  Map<String, File> getUploadFiles() {
    final files = <String, File>{};

    if ( uploadIdPath?.isNotEmpty==true) {
      files["idPhoto"] = File(uploadIdPath??'');
    }

    if (uploadPhotoPath != null && uploadPhotoPath!.isNotEmpty) {
      files["profilePhoto"] = File(uploadPhotoPath!);
    }

    return files;
  }

}
