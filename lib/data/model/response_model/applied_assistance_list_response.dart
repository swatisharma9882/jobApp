class AppliedAssistanceListResponse {
  int? statusCode;
  bool? status;
  String? message;
  AppliedAssistance? data;

  AppliedAssistanceListResponse(
      {this.statusCode, this.status, this.message, this.data});

  AppliedAssistanceListResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? AppliedAssistance.fromJson(json['data']) : null;
  }


}

class AppliedAssistance {
  String? sId;
  String? title;
  String? description;
  String? address;
  int? moneyOffered;
  String? image;
  String? status;
  String? createdAt;
  List<AcceptedUsers>? acceptedUsers;

  AppliedAssistance(
      {this.sId,
        this.title,
        this.description,
        this.address,
        this.moneyOffered,
        this.image,
        this.status,
        this.createdAt,
        this.acceptedUsers});

  AppliedAssistance.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    address = json['address'];
    moneyOffered = json['moneyOffered'];
    image = json['image'];
    status = json['status'];
    createdAt = json['createdAt'];
    if (json['acceptedUsers'] != null) {
      acceptedUsers = <AcceptedUsers>[];
      json['acceptedUsers'].forEach((v) {
        acceptedUsers!.add(AcceptedUsers.fromJson(v));
      });
    }
  }


}
class AcceptedUsers {
  String? sId;
  String? email;
  String? mobile;
  String? name;
  String? bio;
  String? profilePhoto;
  double? rating;
  int? totalJobsCompleted;
  double? distance;
  double? lat;
  double? lng;
  double? similerJobs;

  AcceptedUsers({
    this.sId,
    this.email,
    this.mobile,
    this.name,
    this.bio,
    this.profilePhoto,
    this.rating,
    this.totalJobsCompleted,
    this.distance,
    this.lat,
    this.lng,
    this.similerJobs,
  });

  AcceptedUsers.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    mobile = json['mobile'];
    name = json['name'];
    bio = json['bio'];
    profilePhoto = json['profilePhoto'];
    rating = (json['rating'] is int)
        ? (json['rating'] as int).toDouble()
        : (json['rating'] ?? 0.0).toDouble();
    similerJobs = (json['similerJobs'] is int)
        ? (json['similerJobs'] as int).toDouble()
        : (json['similerJobs'] ?? 0.0).toDouble();

    totalJobsCompleted = json['totalJobsCompleted'];
    distance = (json['distance'] as num?)?.toDouble();
    lat = (json['lat'] as num?)?.toDouble();
    lng = (json['lng'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['email'] = email;
    data['mobile'] = mobile;
    data['name'] = name;
    data['profilePhoto'] = profilePhoto;
    data['rating'] = rating;
    data['totalJobsCompleted'] = totalJobsCompleted;
    data['distance'] = distance;
    data['lat'] = lat;
    data['lng'] = lng;
    return data;
  }

  String get formattedDistance {
    final km = distance ?? 0.0;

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

