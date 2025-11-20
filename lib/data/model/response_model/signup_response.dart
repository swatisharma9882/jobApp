class SignupResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final UserData? data;

  SignupResponse({this.statusCode, this.status, this.message, this.data});

  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? UserData.fromJson(json['data']) : null,
    );
  }
}

class UserData {
  final String? id;
  final String? email;
  final String? accessToken;
  final String? address;
  final String? bio;
  final String? name;
  final String? profilePhoto;
  final String? type;
  final bool? isBlocked;
  final bool? isDeleted;
  final bool? isEmailVerified;
  final bool? isOtpVerified;
  final bool? isProfileCompleted;
  final bool? status;
  final double? rating;
  final int? totalJobsCompleted;
  final String? createdAt;
  final String? updatedAt;
  final int? v;
  final String? userId;

  final Location? location;

  UserData({
    this.id,
    this.email,
    this.accessToken,
    this.address,
    this.bio,
    this.name,
    this.profilePhoto,
    this.type,
    this.isBlocked,
    this.isDeleted,
    this.isEmailVerified,
    this.isOtpVerified,
    this.isProfileCompleted,
    this.status,
    this.rating,
    this.totalJobsCompleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.location,
    this.userId,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['_id'] as String?,
      email: json['email'] as String?,
      accessToken: json['accessToken'] as String?,
      address: json['address'] as String?,
      bio: json['bio'] as String?,
      name: json['name'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
      type: json['type'] as String?,
      isBlocked: json['isBlocked'] as bool?,
      isDeleted: json['isDeleted'] as bool?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      isOtpVerified: json['isOtpVerified'] as bool?,
      isProfileCompleted: json['isProfileCompleted'] as bool?,
      status: json['status'] as bool?,
      rating : (json['rating'] as num?)?.toDouble(),
      totalJobsCompleted: json['totalJobsCompleted'] as int?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      v: json['__v'] as int?,
      userId: json['userId'] as String?,
      location: json['location'] != null ? Location.fromJson(json['location']) : null,
    );
  }
}

class Location {
  final String? type;
  final List<double>? coordinates;

  Location({this.type, this.coordinates});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      type: json['type'] as String?,
      coordinates: (json['coordinates'] as List?)?.map((e) => (e as num).toDouble()).toList(),
    );
  }
}
