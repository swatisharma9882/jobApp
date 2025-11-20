import 'package:nas_iii/data/model/response_model/unreviewed_jobs_response.dart';

class ReviewedJobsResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final List<UnreviewedJob>? data;

  ReviewedJobsResponse({this.statusCode, this.status, this.message, this.data});

  factory ReviewedJobsResponse.fromJson(Map<String, dynamic> json) {
    return ReviewedJobsResponse(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List?)
          ?.map((e) => UnreviewedJob.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class JobReviewData {
  final String? id;
  final String? title;
  final String? description;
  final String? address;
  final Location? location;
  final String? image;
  final int? moneyOffered;
  final Hirer? hirer;
  final String? selectedAssistant;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final HirerReview? hirerReview;
  final String? role;

  JobReviewData({
    this.id,
    this.title,
    this.description,
    this.address,
    this.location,
    this.image,
    this.moneyOffered,
    this.hirer,
    this.selectedAssistant,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.hirerReview,
    this.role,
  });

  factory JobReviewData.fromJson(Map<String, dynamic> json) {
    return JobReviewData(
      id: json['_id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      address: json['address'] as String?,
      location: json['location'] != null
          ? Location.fromJson(json['location'] as Map<String, dynamic>)
          : null,
      image: json['image'] as String?,
      moneyOffered: json['moneyOffered'] as int?,
      hirer: json['hirer'] != null ? Hirer.fromJson(json['hirer'] as Map<String, dynamic>) : null,
      selectedAssistant: json['selectedAssistant'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']).toLocal() : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']).toLocal() : null,
      hirerReview: json['hirerReview'] != null
          ? HirerReview.fromJson(json['hirerReview'] as Map<String, dynamic>)
          : null,
      role: json['role'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'title': title,
    'description': description,
    'address': address,
    'location': location?.toJson(),
    'image': image,
    'moneyOffered': moneyOffered,
    'hirer': hirer?.toJson(),
    'selectedAssistant': selectedAssistant,
    'status': status,
    'createdAt': createdAt?.toUtc().toIso8601String(),
    'updatedAt': updatedAt?.toUtc().toIso8601String(),
    'hirerReview': hirerReview?.toJson(),
    'role': role,
  };
}

class Location {
  final String? type;
  final List<double>? coordinates;

  Location({this.type, this.coordinates});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      type: json['type'] as String?,
      coordinates: (json['coordinates'] as List?)?.map((x) => (x as num).toDouble()).toList(),
    );
  }

  Map<String, dynamic> toJson() => {'type': type, 'coordinates': coordinates};
}

class HirerReview {
  final int? rating;
  final String? comment;

  HirerReview({this.rating, this.comment});

  factory HirerReview.fromJson(Map<String, dynamic> json) {
    return HirerReview(rating: json['rating'] as int?, comment: json['comment'] as String?);
  }

  Map<String, dynamic> toJson() => {'rating': rating, 'comment': comment};
}

class Hirer {
  final String? id;
  final String? email;
  final String? name;
  final String? profilePhoto;

  Hirer({this.id, this.email, this.name, this.profilePhoto});

  factory Hirer.fromJson(Map<String, dynamic> json) {
    return Hirer(
      id: json['_id'] as String?,
      email: json['email'] as String?,
      name: json['name'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'email': email,
    'name': name,
    'profilePhoto': profilePhoto,
  };
}
