class LoginResponse {
  final int statusCode;
  final bool status;
  final String message;
  final UserData? data;

  LoginResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "statusCode": statusCode,
      "status": status,
      "message": message,
      "data": data?.toJson(),
    };
  }
}

class UserData {
  final Location? location;
  final String id;
  final String email;
  final int v;
  final String address;
  final String bio;
  final List<dynamic> blockedUsers;
  final String createdAt;
  final String idPhoto;
  final bool isBlocked;
  final bool isDeleted;
  final bool isEmailVerified;
  final bool isOtpVerified;
  final bool isProfileCompleted;
  final String mobile;
  final String name;
  final int otp;
  final String otpExpiresAt;
  final String profilePhoto;
  final double? rating;
  final bool status;
  final int totalJobsCompleted;
  final String type;
  final String updatedAt;
  final String accessToken;

  UserData({
    this.location,
    required this.id,
    required this.email,
    required this.v,
    required this.address,
    required this.bio,
    required this.blockedUsers,
    required this.createdAt,
    required this.idPhoto,
    required this.isBlocked,
    required this.isDeleted,
    required this.isEmailVerified,
    required this.isOtpVerified,
    required this.isProfileCompleted,
    required this.mobile,
    required this.name,
    required this.otp,
    required this.otpExpiresAt,
    required this.profilePhoto,
    required this.rating,
    required this.status,
    required this.totalJobsCompleted,
    required this.type,
    required this.updatedAt,
    required this.accessToken,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      location: json['location'] != null ? Location.fromJson(json['location']) : null,
      id: json['_id'] ?? "",
      email: json['email'] ?? "",
      v: json['__v'] ?? 0,
      address: json['address'] ?? "",
      bio: json['bio'] ?? "",
      blockedUsers: json['blockedUsers'] ?? [],
      createdAt: json['createdAt'] ?? "",
      idPhoto: json['idPhoto'] ?? "",
      isBlocked: json['isBlocked'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      isEmailVerified: json['isEmailVerified'] ?? false,
      isOtpVerified: json['isOtpVerified'] ?? false,
      isProfileCompleted: json['isProfileCompleted'] ?? false,
      mobile: json['mobile'] ?? "",
      name: json['name'] ?? "",
      otp: json['otp'] ?? 0,
      otpExpiresAt: json['otpExpiresAt'] ?? "",
      profilePhoto: json['profilePhoto'] ?? "",
      rating : (json['rating'] as num?)?.toDouble(),
      status: json['status'] ?? false,
      totalJobsCompleted: json['totalJobsCompleted'] ?? 0,
      type: json['type'] ?? "",
      updatedAt: json['updatedAt'] ?? "",
      accessToken: json['accessToken'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "location": location?.toJson(),
      "_id": id,
      "email": email,
      "__v": v,
      "address": address,
      "bio": bio,
      "blockedUsers": blockedUsers,
      "createdAt": createdAt,
      "idPhoto": idPhoto,
      "isBlocked": isBlocked,
      "isDeleted": isDeleted,
      "isEmailVerified": isEmailVerified,
      "isOtpVerified": isOtpVerified,
      "isProfileCompleted": isProfileCompleted,
      "mobile": mobile,
      "name": name,
      "otp": otp,
      "otpExpiresAt": otpExpiresAt,
      "profilePhoto": profilePhoto,
      "rating": rating,
      "status": status,
      "totalJobsCompleted": totalJobsCompleted,
      "type": type,
      "updatedAt": updatedAt,
      "accessToken": accessToken,
    };
  }
}

class Location {
  final String type;
  final List<double> coordinates;

  Location({required this.type, required this.coordinates});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      type: json['type'] ?? "",
      coordinates: (json['coordinates'] as List)
          .map((e) => (e as num).toDouble())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "coordinates": coordinates,
    };
  }
}
