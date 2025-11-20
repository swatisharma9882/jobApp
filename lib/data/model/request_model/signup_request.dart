import 'dart:io';

import 'package:nas_iii/domain/entities/enum/login_enum.dart';

class SignupRequest {
  final String name;
  final String email;
  final String? mobile;
  final String? bio;
  final double lat;
  final double lng;
  final String address;
  final String? uploadPhotoPath;
  final String? uploadIdPath;
  final bool isSocial;
  final String? socialImageUrl;
  final String fcmToken;

  SignupRequest({
    required this.name,
    required this.email,
    required this.fcmToken,
    this.mobile,
    this.bio,
    required this.lat,
    required this.lng,
    required this.address,
    this.uploadIdPath,
    this.uploadPhotoPath,
    this.isSocial = false,
    this.socialImageUrl,
  });

  Map<String, File> getUploadFiles() {
    final files = <String, File>{};

    if (uploadPhotoPath != null && uploadPhotoPath!.isNotEmpty) {
      files["profilePhoto"] = File(uploadPhotoPath!);
    }

    if (!isSocial && uploadIdPath != null && uploadIdPath!.isNotEmpty) {
      files["idPhoto"] = File(uploadIdPath!);
    }

    return files;
  }



  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "fcmToken": fcmToken,
      "email": email,
      "mobile": mobile,
      "type": isSocial ? SignUpEnum.social.toJson() : SignUpEnum.manual.toJson(),
      "bio": bio,
      "lat": lat,
      "lng": lng,
      "address": address,
      if (isSocial) "socialProfile": socialImageUrl,
    };
  }
}
