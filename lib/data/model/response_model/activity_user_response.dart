import 'package:nas_iii/data/model/response_model/activity_hirer_response.dart';
import 'package:nas_iii/domain/entities/enum/activity_status.dart';

class ActivityUserResponse {
  final int statusCode;
  final bool status;
  final String message;
  final UserResponse data;

  ActivityUserResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.data,
  });

  factory ActivityUserResponse.fromJson(Map<String, dynamic> json) => ActivityUserResponse(
    statusCode: json["statusCode"] ?? 0,
    status: json["status"] ?? false,
    message: json["message"] ?? '',
    data: json["data"] != null
        ? UserResponse.fromJson(json["data"])
        : throw Exception("data field is null"),
  );
}

class UserResponse {
  final List<Pending> pending;
  final List<InProgress> inProgress;
  final List<Completed> completed;

  UserResponse({required this.pending, required this.inProgress, required this.completed});

  factory UserResponse.fromJson(Map<String, dynamic> json) => UserResponse(
    pending: json["pending"] != null
        ? List<Pending>.from(json["pending"].map((x) => Pending.fromJson(x)))
        : [],
    inProgress: json["in_progress"] != null
        ? List<InProgress>.from(json["in_progress"].map((x) => InProgress.fromJson(x)))
        : [],
    completed: json["completed"] != null
        ? List<Completed>.from(json["completed"].map((x) => Completed.fromJson(x)))
        : [],
  );
}

class Completed {
  final String id;
  final String title;
  final String description;
  final String address;
  final Location location;
  final String image;
  final double moneyOffered;
  final Hirer hirer;
  final Hirer selectedAssistant;
  final ActivityStatusEnum status;
  final String createdAt;
  final String updatedAt;
  final int v;
  final double distanceKm;
  final int distanceMeters;
  final HirerReview? hirerReview;
  final HirerReview? userReview;

  Completed({
    required this.id,
    required this.title,
    required this.description,
    required this.address,
    required this.location,
    required this.image,
    required this.moneyOffered,
    required this.hirer,
    required this.selectedAssistant,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    this.hirerReview,
    this.userReview,
    required this.distanceKm,
    required this.distanceMeters,
  });

  factory Completed.fromJson(Map<String, dynamic> json) => Completed(
    id: json["_id"] ?? '',
    title: json["title"] ?? '',
    description: json["description"] ?? '',
    address: json["address"] ?? '',
    location: json["location"] != null
        ? Location.fromJson(json["location"])
        : Location(type: '', coordinates: []),
    image: json["image"] ?? '',
    moneyOffered: parseToDouble(json['moneyOffered']),
    distanceKm: parseToDouble(json["distanceKm"]),

    hirer: json["hirer"] != null ? Hirer.fromJson(json["hirer"]) : throw Exception("hirer is null"),
    selectedAssistant: json["selectedAssistant"] != null
        ? Hirer.fromJson(json["selectedAssistant"])
        : throw Exception("selectedAssistant is null"),
    status: json["status"] != null
        ? ActivityStatusEnum.fromJson(json["status"])
        : ActivityStatusEnum.inProgress,
    hirerReview: json['hirerReview'] != null
        ? HirerReview.fromJson(json['hirerReview'] as Map<String, dynamic>)
        : null,
    userReview: json['userReview'] != null
        ? HirerReview.fromJson(json['userReview'] as Map<String, dynamic>)
        : null,
    createdAt: json["createdAt"] ?? '',
    updatedAt: json["updatedAt"] ?? '',
    v: json["__v"] ?? 0,

    distanceMeters: json["distanceMeters"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "address": address,
    "location": location.toJson(),
    "image": image,
    "moneyOffered": moneyOffered,
    "hirer": hirer.toJson(),
    "selectedAssistant": selectedAssistant.toJson(),
    "status": status.value,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "__v": v,
    "distanceKm": distanceKm,
    "distanceMeters": distanceMeters,
  };

  String get formattedDistance {
    final km = distanceKm;

    if (km < 1) {
      // Convert to meters if less than 1 km
      final meters = km * 1000;
      return "${meters.toStringAsFixed(0)} m away";
    } else if (km < 10) {
      // Show 1 decimal for distances below 10 km
      return "${km.toStringAsFixed(1)} km away";
    } else {
      // Round to whole number for larger distances
      return "${km.toStringAsFixed(0)} km away";
    }
  }
}

class Hirer {
  final String id;
  final String email;
  final Location location;
  final String name;
  final String profilePhoto;

  Hirer({required this.id, required this.email, required this.location, required this.name,required this.profilePhoto});

  factory Hirer.fromJson(Map<String, dynamic> json) => Hirer(
    id: json["_id"] ?? '',
    email: json["email"] ?? '',
    location: json["location"] != null
        ? Location.fromJson(json["location"])
        : Location(type: '', coordinates: []),
    name: json["name"] ?? '',
    profilePhoto: json["profilePhoto"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "email": email,
    "location": location.toJson(),
    "name": name,
    "profilePhoto": profilePhoto,
  };
}

class Location {
  final String type;
  final List<double> coordinates;

  Location({required this.type, required this.coordinates});

  factory Location.fromJson(Map<String, dynamic> json) => Location(
    type: json["type"] ?? '',
    coordinates: json["coordinates"] != null
        ? List<double>.from(json["coordinates"].map((x) => x.toDouble()))
        : [],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "coordinates": List<dynamic>.from(coordinates.map((x) => x)),
  };
}

class InProgress {
  final String id;
  final String title;
  final String description;
  final String address;
  final Location location;
  final String image;
  final double moneyOffered;
  final Hirer hirer;
  final Hirer selectedAssistant;
  final ActivityStatusEnum status;
  final String createdAt;
  final String updatedAt;
  final int v;
  final double distanceKm;
  final int distanceMeters;

  InProgress({
    required this.id,
    required this.title,
    required this.description,
    required this.address,
    required this.location,
    required this.image,
    required this.moneyOffered,
    required this.hirer,
    required this.selectedAssistant,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.distanceKm,
    required this.distanceMeters,
  });

  factory InProgress.fromJson(Map<String, dynamic> json) => InProgress(
    id: json["_id"] ?? '',
    title: json["title"] ?? '',
    description: json["description"] ?? '',
    address: json["address"] ?? '',
    location: json["location"] != null
        ? Location.fromJson(json["location"])
        : Location(type: '', coordinates: []),
    image: json["image"] ?? '',
    moneyOffered: parseToDouble(json['moneyOffered']),
    distanceKm: parseToDouble(json["distanceKm"]),

    hirer: json["hirer"] != null ? Hirer.fromJson(json["hirer"]) : throw Exception("hirer is null"),
    selectedAssistant: json["selectedAssistant"] != null
        ? Hirer.fromJson(json["selectedAssistant"])
        : throw Exception("selectedAssistant is null"),
    status: json["status"] != null
        ? ActivityStatusEnum.fromJson(json["status"])
        : ActivityStatusEnum.inProgress,
    createdAt: json["createdAt"] ?? '',
    updatedAt: json["updatedAt"] ?? '',
    v: json["__v"] ?? 0,
    distanceMeters: json["distanceMeters"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "address": address,
    "location": location.toJson(),
    "image": image,
    "moneyOffered": moneyOffered,
    "hirer": hirer.toJson(),
    "selectedAssistant": selectedAssistant.toJson(),
    "status": status.value,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "__v": v,
    "distanceKm": distanceKm,
    "distanceMeters": distanceMeters,
  };
}

class Pending {
  final String id;
  final JobId? jobId;
  final Hirer hirerId;
  final Hirer userId;
  final ActivityStatusEnum status;
  final String createdAt;
  final String updatedAt;
  final int v;
  final double distanceKm;
  final int distanceMeters;

  Pending({
    required this.id,
    required this.jobId,
    required this.hirerId,
    required this.userId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.distanceKm,
    required this.distanceMeters,
  });

  factory Pending.fromJson(Map<String, dynamic> json) => Pending(
    id: json["_id"] ?? '',
    jobId: json["jobId"] != null ? JobId.fromJson(json["jobId"]) : null,
    hirerId: json["hirerId"] != null
        ? Hirer.fromJson(json["hirerId"])
        : throw Exception("hirerId is null"),
    userId: json["userId"] != null
        ? Hirer.fromJson(json["userId"])
        : throw Exception("userId is null"),
    status: json["status"] != null
        ? ActivityStatusEnum.fromJson(json["status"])
        : ActivityStatusEnum.inProgress,
    createdAt: json["createdAt"] ?? '',
    updatedAt: json["updatedAt"] ?? '',
    v: json["__v"] ?? 0,
    distanceKm: parseToDouble(json["distanceKm"]),
    distanceMeters: json["distanceMeters"] ?? 0,
  );
}

class JobId {
  final String id;
  final String title;
  final String description;
  final String address;
  final Location location;
  final String image;
  final double moneyOffered;

  JobId({
    required this.id,
    required this.title,
    required this.description,
    required this.address,
    required this.location,
    required this.image,
    required this.moneyOffered,
  });

  factory JobId.fromJson(Map<String, dynamic> json) => JobId(
    id: json["_id"] ?? '',
    title: json["title"] ?? '',
    description: json["description"] ?? '',
    address: json["address"] ?? '',
    location: json["location"] != null
        ? Location.fromJson(json["location"])
        : Location(type: '', coordinates: []),
    image: json["image"] ?? '',
    moneyOffered: parseToDouble(json['moneyOffered']),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "address": address,
    "location": location.toJson(),
    "image": image,
    "moneyOffered": moneyOffered,
  };
}

double parseToDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  return double.tryParse(value.toString()) ?? 0.0;
}
