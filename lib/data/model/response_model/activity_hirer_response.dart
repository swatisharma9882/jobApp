import 'package:nas_iii/domain/entities/enum/activity_status.dart';

class ActivityHireResponse {
  int? statusCode;
  bool? status;
  String? message;
  ActivityData? data;

  ActivityHireResponse({this.statusCode, this.status, this.message, this.data});

  ActivityHireResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? ActivityData.fromJson(json['data']) : null;
  }
}

class ActivityData {
  List<ActiveAssistent>? activeAssistent;
  List<PastAssistent>? pastAssistent;

  ActivityData({this.activeAssistent, this.pastAssistent});

  ActivityData.fromJson(Map<String, dynamic> json) {
    if (json['ActiveAssistent'] != null) {
      activeAssistent = List.from(json['ActiveAssistent'].map((v) => ActiveAssistent.fromJson(v)));
    }
    if (json['PastAssistent'] != null) {
      pastAssistent = List.from(json['PastAssistent'].map((v) => PastAssistent.fromJson(v)));
    }
  }
}

class ActiveAssistent {
  Location? location;
  String? sId;
  String? title;
  String? description;
  String? address;
  String? image;
  double? moneyOffered;
  String? hirer;
  SelectedAssistant? selectedAssistant;
  ActivityStatusEnum? status;
  String? createdAt;
  String? updatedAt;
  int? iV;
  double? distanceKm;

  ActiveAssistent({
    this.location,
    this.sId,
    this.title,
    this.description,
    this.address,
    this.image,
    this.moneyOffered,
    this.hirer,
    this.selectedAssistant,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.distanceKm,
  });

  ActiveAssistent.fromJson(Map<String, dynamic> json) {
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    address = json['address'];
    image = json['image'];
    hirer = json['hirer'];
    selectedAssistant = json['selectedAssistant'] != null
        ? SelectedAssistant.fromJson(json['selectedAssistant'])
        : null;
    status = json['status'] != null ? ActivityStatusEnum.fromJson(json['status']) : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    moneyOffered = parseToDouble(json['moneyOffered']);
    distanceKm = parseToDouble(json["assistantDistanceKm"] ?? json["distanceKm"]);
  }
}

class Location {
  String? type;
  List<double>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = (json['coordinates'] as List?)?.map((e) => parseToDouble(e)).toList();
  }

  Map<String, dynamic> toJson() => {'type': type, 'coordinates': coordinates};
}

class SelectedAssistant {
  String? sId;
  String? email;
  String? name;
  String? profilePhoto;

  SelectedAssistant({this.sId, this.email, this.name, this.profilePhoto});

  SelectedAssistant.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    name = json['name'];
    profilePhoto = json['profilePhoto'];
  }

  Map<String, dynamic> toJson() => {
    '_id': sId,
    'email': email,
    'name': name,
    'profilePhoto': profilePhoto,
  };
}

class PastAssistent {
  Location? location;
  HirerReview? hirerReview;
  String? sId;
  String? title;
  String? description;
  String? address;
  String? image;
  double? moneyOffered;
  String? hirer;
  SelectedAssistant? selectedAssistant;
  String? status;
  String? createdAt;
  String? updatedAt;
  int? iV;
  double? assistantDistanceKm;
  HirerReview? userReview;

  PastAssistent({
    this.location,
    this.hirerReview,
    this.sId,
    this.title,
    this.description,
    this.address,
    this.image,
    this.moneyOffered,
    this.hirer,
    this.selectedAssistant,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.userReview,
    this.assistantDistanceKm,
  });

  PastAssistent.fromJson(Map<String, dynamic> json) {
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
    hirerReview = json['hirerReview'] != null ? HirerReview.fromJson(json['hirerReview']) : null;
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    address = json['address'];
    image = json['image'];
    moneyOffered = parseToDouble(json['moneyOffered']);
    hirer = json['hirer'];
    selectedAssistant = json['selectedAssistant'] != null
        ? SelectedAssistant.fromJson(json['selectedAssistant'])
        : null;
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userReview = json['userReview'] != null
        ? HirerReview.fromJson(json['userReview'] as Map<String, dynamic>)
        : null;
    iV = json['__v'];
    assistantDistanceKm = parseToDouble(json['assistantDistanceKm']);
  }

  /// 👇 Nicely formatted distance text
  String get formattedDistance {
    final km = assistantDistanceKm ?? 0.0;

    if (km < 1) {
      final meters = km * 1000;
      return "${meters.toStringAsFixed(0)} m away";
    } else if (km < 10) {
      return "${km.toStringAsFixed(1)} km away";
    } else {
      return "${km.toStringAsFixed(0)} km away";
    }
  }
}

class HirerReview {
  double? rating;
  String? comment;

  HirerReview({this.rating, this.comment});

  HirerReview.fromJson(Map<String, dynamic> json) {
    rating = (json['rating'] as num?)?.toDouble();
    comment = json['comment'];
  }

  Map<String, dynamic> toJson() => {'rating': rating, 'comment': comment};
}

/// ✅ Universal safe number parser
double parseToDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  return double.tryParse(value.toString()) ?? 0.0;
}
