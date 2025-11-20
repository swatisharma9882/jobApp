import 'package:nas_iii/data/model/response_model/activity_hirer_response.dart';

class UnreviewedJobsResponse {
  final int statusCode;
  final bool status;
  final String message;
  final List<UnreviewedJob> data;

  UnreviewedJobsResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.data,
  });

  factory UnreviewedJobsResponse.fromJson(Map<String, dynamic> json) {
    return UnreviewedJobsResponse(
      statusCode: json['statusCode'] ?? 0,
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)?.map((e) => UnreviewedJob.fromJson(e)).toList() ?? [],
    );
  }
}

class UnreviewedJob {
  final String id;
  final String title;
  final String description;
  final String address;
  final Location location;
  final String image;
  final num moneyOffered;
  final Hirer? hirer;
  final String? hirerId;
  final Hirer? selectedAssistant;
  final String? selectedAssistantId;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final HirerReview? hirerReview;
  final HirerReview? userReview;

  final int v;
  final String role;
  final bool isHirer;

  UnreviewedJob({
    required this.id,
    required this.title,
    required this.description,
    required this.address,
    required this.location,
    required this.image,
    required this.moneyOffered,
    this.hirer,
    this.hirerId,
    this.selectedAssistant,
    this.selectedAssistantId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.role,
    this.hirerReview,
    this.userReview,
    this.isHirer = false,
  });

  factory UnreviewedJob.fromJson(Map<String, dynamic> json) {
    final role = json['role'] ?? '';

    Hirer? hirerObj;
    String? hirerId;
    final hirerData = json['hirer'];
    if (hirerData is Map<String, dynamic>) {
      hirerObj = Hirer.fromJson(hirerData);
    } else if (hirerData is String) {
      hirerId = hirerData;
    }

    Hirer? assistantObj;
    String? assistantId;
    final assistantData = json['selectedAssistant'];
    if (assistantData is Map<String, dynamic>) {
      assistantObj = Hirer.fromJson(assistantData);
    } else if (assistantData is String) {
      assistantId = assistantData;
    }

    final isHirer = role == 'hirer';

    return UnreviewedJob(
      id: json['_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      location: Location.fromJson(json['location'] ?? {}),
      image: json['image'] ?? '',
      moneyOffered: json['moneyOffered'] ?? 0,
      hirer: hirerObj,
      hirerId: hirerId,
      selectedAssistant: assistantObj,
      selectedAssistantId: assistantId,
      status: json['status'] ?? '',
      hirerReview: json['hirerReview'] != null
          ? HirerReview.fromJson(json['hirerReview'] as Map<String, dynamic>)
          : null,
      userReview: json['userReview'] != null
          ? HirerReview.fromJson(json['userReview'] as Map<String, dynamic>)
          : null,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
      v: json['__v'] ?? 0,
      role: role,
      isHirer: isHirer,
    );
  }

  String get formattedDistance => "1 km";
}

class Location {
  final String type;
  final List<double> coordinates;

  Location({required this.type, required this.coordinates});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      type: json['type'] ?? '',
      coordinates:
          (json['coordinates'] as List<dynamic>?)?.map((e) => (e as num).toDouble()).toList() ?? [],
    );
  }
}

class Hirer {
  final String id;
  final String email;
  final String name;
  final String profilePhoto;
  final double rating;

  Hirer({
    required this.id,
    required this.email,
    required this.name,
    required this.profilePhoto,
    required this.rating,
  });

  factory Hirer.fromJson(Map<String, dynamic> json) {
    return Hirer(
      id: json['_id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      profilePhoto: json['profilePhoto'] ?? '',
      rating: (json["rating"] as num?)?.toDouble() ?? 0.0,
    );
  }
}
