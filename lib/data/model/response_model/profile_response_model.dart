import 'package:nas_iii/core/utils/app_logger.dart';

class ProfileResponseModel {
  final int statusCode;
  final bool status;
  final String message;
  final UserData data;

  ProfileResponseModel({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return ProfileResponseModel(
      statusCode: safeParse<int>(json['statusCode'], defaultValue: 0),
      status: safeParse<bool>(json['status'], defaultValue: false),
      message: safeParse<String>(json['message'], defaultValue: ''),
      data: UserData.fromJson(json['data'] ?? {}),
    );
  }
}

class UserData {
  final String id;
  final String email;
  final String address;
  final String bio;
  final List<dynamic> blockedUsers;
  final String createdAt;
  final String? idPhoto;
  final bool isBlocked;
  final bool isDeleted;
  final bool isEmailVerified;
  final bool isOtpVerified;
  final bool isProfileCompleted;
  final String mobile;
  final String name;
  final dynamic otp;
  final dynamic otpExpiresAt;
  final String profilePhoto;
  final double rating;
  final bool status;
  final int totalJobsCompleted;
  final String type;
  final String updatedAt;
  final String accessToken;
  final String password;
  final Location location;
  final DateTime dateOfBirth;

  UserData({
    required this.id,
    required this.email,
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
    required this.password,
    required this.location,
    required this.dateOfBirth,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    DateTime dob;
    try {
      dob = json['dob'] != null ? DateTime.parse(json['dob']) : DateTime(1900);
    } catch (_) {
      dob = DateTime(1900);
    }

    return UserData(
      id: safeParse<String>(json['_id'], defaultValue: ''),
      email: safeParse<String>(json['email'], defaultValue: ''),
      address: safeParse<String>(json['address'], defaultValue: ''),
      bio: safeParse<String>(json['bio'], defaultValue: ''),
      blockedUsers: json['blockedUsers'] ?? [],
      createdAt: safeParse<String>(json['createdAt'], defaultValue: ''),
      idPhoto: safeParse<String?>(json['idPhoto'], defaultValue: ''),
      isBlocked: safeParse<bool>(json['isBlocked'], defaultValue: false),
      isDeleted: safeParse<bool>(json['isDeleted'], defaultValue: false),
      isEmailVerified: safeParse<bool>(json['isEmailVerified'], defaultValue: false),
      isOtpVerified: safeParse<bool>(json['isOtpVerified'], defaultValue: false),
      isProfileCompleted: safeParse<bool>(json['isProfileCompleted'], defaultValue: false),
      mobile: safeParse<String>(json['mobile'], defaultValue: ''),
      name: safeParse<String>(json['name'], defaultValue: ''),
      otp: json['otp'],
      otpExpiresAt: json['otpExpiresAt'],
      profilePhoto: safeParse<String>(json['profilePhoto'], defaultValue: ''),
      rating: parseRating(json['rating'], defaultValue: 0.0),
      status: safeParse<bool>(json['status'], defaultValue: false),
      totalJobsCompleted: safeParse<int>(json['totalJobsCompleted'], defaultValue: 0),
      type: safeParse<String>(json['type'], defaultValue: ''),
      updatedAt: safeParse<String>(json['updatedAt'], defaultValue: ''),
      accessToken: safeParse<String>(json['accessToken'], defaultValue: ''),
      password: safeParse<String>(json['password'], defaultValue: ''),
      dateOfBirth: dob,
      location: Location.fromJson(json['location'] ?? {}),
    );
  }
}

class Location {
  final String type;
  final List<double> coordinates;

  Location({required this.type, required this.coordinates});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      type: safeParse<String>(json['type'], defaultValue: ''),
      coordinates: json['coordinates'] != null
          ? List<double>.from(json['coordinates'].map((x) => x.toDouble()))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {"type": type, "coordinates": coordinates};
  }
}

T safeParse<T>(dynamic value, {required T defaultValue}) {
  try {
    if (value == null) return defaultValue;
    return value as T;
  } catch (e) {
    AppLogger.instance.e('Error parsing value: $value -> $e');
    return defaultValue;
  }
}

double parseRating(dynamic value, {double defaultValue = 0.0}) {
  if (value == null) return defaultValue;

  if (value is double) return value;
  if (value is int) return value.toDouble();

  return defaultValue;
}
