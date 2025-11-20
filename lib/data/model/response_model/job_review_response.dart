class JobDetailResponse {
  final int statusCode;
  final bool status;
  final String message;
  final JobDetailData? data;

  JobDetailResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory JobDetailResponse.fromJson(Map<String, dynamic> json) => JobDetailResponse(
    statusCode: json["statusCode"],
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : JobDetailData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class JobDetailData {
  final JobData? jobData;

  JobDetailData({this.jobData, });

  factory JobDetailData.fromJson(Map<String, dynamic> json) => JobDetailData(
    jobData: json["JobData"] == null ? null : JobData.fromJson(json["JobData"]),

  );

  Map<String, dynamic> toJson() => {"JobData": jobData?.toJson(), };
}

class JobData {
  final Location? location;
  final String id;
  final String title;
  final String description;
  final String address;
  final String image;
  final double moneyOffered;
  final Hirer? hirer;
  final dynamic selectedAssistant;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  JobData({
    this.location,
    required this.id,
    required this.title,
    required this.description,
    required this.address,
    required this.image,
    required this.moneyOffered,
    this.hirer,
    this.selectedAssistant,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory JobData.fromJson(Map<String, dynamic> json) => JobData(
    location: json["location"] == null ? null : Location.fromJson(json["location"]),
    id: json["_id"] ?? '',
    title: json["title"] ?? '',
    description: json["description"] ?? '',
    address: json["address"] ?? '',
    image: json["image"] ?? '',
    moneyOffered: (json["moneyOffered"] ?? 0).toDouble(),
    hirer: json["hirer"] == null ? null : Hirer.fromJson(json["hirer"]),
    selectedAssistant: json["selectedAssistant"],
    status: json["status"] ?? '',
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "location": location?.toJson(),
    "_id": id,
    "title": title,
    "description": description,
    "address": address,
    "image": image,
    "moneyOffered": moneyOffered,
    "hirer": hirer?.toJson(),
    "selectedAssistant": selectedAssistant,
    "status": status,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
  };
}

class Hirer {
  final String id;
  final String email;
  final String name;
  final String mobile;
  final double rating;
  final String profilePhoto;

  Hirer({
    required this.id,
    required this.email,
    required this.name,
    required this.mobile,
    required this.rating,
    required this.profilePhoto,
  });

  factory Hirer.fromJson(Map<String, dynamic> json) => Hirer(
    id: json["_id"] ?? '',
    email: json["email"] ?? '',
    name: json["name"] ?? '',
    mobile: json["mobile"] ?? '',
    rating: (json["rating"] as num?)?.toDouble() ?? 0.0,
    profilePhoto: json["profilePhoto"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "email": email,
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
    coordinates: json["coordinates"] == null
        ? []
        : List<double>.from(json["coordinates"].map((x) => x.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "coordinates": List<dynamic>.from(coordinates.map((x) => x)),
  };
}
