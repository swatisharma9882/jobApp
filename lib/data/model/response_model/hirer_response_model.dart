class HirerResponseModel {
  final int? statusCode;
  final bool? status;
  final String? message;
  final UserProfileData? data;

  HirerResponseModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory HirerResponseModel.fromJson(Map<String, dynamic> json) {
    return HirerResponseModel(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? UserProfileData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'statusCode': statusCode,
    'status': status,
    'message': message,
    'data': data?.toJson(),
  };
}

class UserProfileData {
  final Location? location;
  final String? id;
  final String? email;
  final String? address;
  final String? bio;
  final List<dynamic>? blockedUsers;
  final String? createdAt;
  final bool? isBlocked;
  final bool? isDeleted;
  final bool? isEmailVerified;
  final bool? isOtpVerified;
  final bool? isProfileCompleted;
  final String? name;
  final String? profilePhoto;
  final double? rating;
  final bool? status;
  final int? totalJobsCompleted;
  final String? type;
  final String? updatedAt;
  final String? idPhoto;
  final String? mobile;
  final String? fcmToken;
  final String? dob;
  final int? ratingNumbers;
  final bool? adminNotify;
  final bool? newJobNotify;
  final String? accessToken;

  UserProfileData({
    this.location,
    this.id,
    this.email,
    this.address,
    this.bio,
    this.blockedUsers,
    this.createdAt,
    this.isBlocked,
    this.isDeleted,
    this.isEmailVerified,
    this.isOtpVerified,
    this.isProfileCompleted,
    this.name,
    this.profilePhoto,
    this.rating,
    this.status,
    this.totalJobsCompleted,
    this.type,
    this.updatedAt,
    this.idPhoto,
    this.mobile,
    this.fcmToken,
    this.dob,
    this.ratingNumbers,
    this.adminNotify,
    this.newJobNotify,
    this.accessToken,
  });

  factory UserProfileData.fromJson(Map<String, dynamic> json) {
    return UserProfileData(
      location: json['location'] != null ? Location.fromJson(json['location']) : null,
      id: json['_id'],
      email: json['email'],
      address: json['address'],
      bio: json['bio'],
      blockedUsers: json['blockedUsers'] ?? [],
      createdAt: json['createdAt'],
      isBlocked: json['isBlocked'],
      isDeleted: json['isDeleted'],
      isEmailVerified: json['isEmailVerified'],
      isOtpVerified: json['isOtpVerified'],
      isProfileCompleted: json['isProfileCompleted'],
      name: json['name'],
      profilePhoto: json['profilePhoto'],
      rating: (json['rating'] as num?)?.toDouble(),
      status: json['status'],
      totalJobsCompleted: json['totalJobsCompleted'],
      type: json['type'],
      updatedAt: json['updatedAt'],
      idPhoto: json['idPhoto'],
      mobile: json['mobile'],
      fcmToken: json['fcmToken'],
      dob: json['dob'],
      ratingNumbers: json['ratingNumbers'],
      adminNotify: json['AdminNotify'],
      newJobNotify: json['NewJobNotify'],
      accessToken: json['accessToken'],
    );
  }

  Map<String, dynamic> toJson() => {
    'location': location?.toJson(),
    '_id': id,
    'email': email,
    'address': address,
    'bio': bio,
    'blockedUsers': blockedUsers,
    'createdAt': createdAt,
    'isBlocked': isBlocked,
    'isDeleted': isDeleted,
    'isEmailVerified': isEmailVerified,
    'isOtpVerified': isOtpVerified,
    'isProfileCompleted': isProfileCompleted,
    'name': name,
    'profilePhoto': profilePhoto,
    'rating': rating,
    'status': status,
    'totalJobsCompleted': totalJobsCompleted,
    'type': type,
    'updatedAt': updatedAt,
    'idPhoto': idPhoto,
    'mobile': mobile,
    'fcmToken': fcmToken,
    'dob': dob,
    'ratingNumbers': ratingNumbers,
    'AdminNotify': adminNotify,
    'NewJobNotify': newJobNotify,
    'accessToken': accessToken,
  };
}

class Location {
  final String? type;
  final List<double>? coordinates;

  Location({this.type, this.coordinates});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      type: json['type'],
      coordinates: (json['coordinates'] as List?)?.map((e) => (e as num).toDouble()).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'type': type,
    'coordinates': coordinates,
  };
}
