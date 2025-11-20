class NearByJobResponse {
  int? statusCode;
  bool? status;
  String? message;
  List<Jobs>? data;
  final List<String> radiusOptions = [
    '0 - 100 m',
    '100 - 200 m',
    '200 - 500 m',
    '500 m - 1 km',
    '1 - 2 km',
    '2 - 3 km',
    '3 - 5 km',
    '5 - 10 km',
    '10 - 20 km',
    '20 - 30 km',
    '30 - 50 km',
    '50 - 75 km',
    '75 - 100 km',
    '100 km+',
  ];
  List<String> get radiusValuesOnly {
    return radiusOptions.map((option) {
      // Extract the last number in the string
      final regex = RegExp(r'(\d+(\.\d+)?)');
      final matches = regex.allMatches(option);
      if (matches.isNotEmpty) {
        final lastMatch = matches.last.group(0);
        return lastMatch ?? '0';
      }
      return '0';
    }).toList();
  }
  NearByJobResponse({this.statusCode, this.status, this.message, this.data});

  NearByJobResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Jobs>[];
      json['data'].forEach((v) {
        data!.add(Jobs.fromJson(v));
      });
    }
  }
}

class Jobs {
  String? sId;
  String? title;
  String? description;
  String? address;
  Location? location;
  String? image;
  double? moneyOffered;
  Hirer? hirer;
  String? status;
  String? createdAt;
  double? distance;

  Jobs({
    this.sId,
    this.title,
    this.description,
    this.address,
    this.location,
    this.image,
    this.moneyOffered,
    this.hirer,
    this.status,
    this.createdAt,
    this.distance,
  });

  Jobs.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    address = json['address'];
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
    image = json['image'];
    moneyOffered = 0.0;
    if (json['moneyOffered'] != null) {
      final value = json['moneyOffered'];
      if (value is int) {
        moneyOffered = value.toDouble();
      } else if (value is double) {
        moneyOffered = value;
      } else if (value is String) {
        moneyOffered = double.tryParse(value) ?? 0.0;
      }
    }
    hirer = json['hirer'] != null ? Hirer.fromJson(json['hirer']) : null;
    status = json['status'];
    createdAt = json['createdAt'];
    distance = 0.0;
    if (json['distance'] != null) {
      final value = json['distance'];
      if (value is int) {
        distance = value.toDouble();
      } else if (value is double) {
        distance = value;
      } else if (value is String) {
        distance = double.tryParse(value) ?? 0.0;
      }
    }
  }
}

class Location {
  String? type;
  List<double>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = json['coordinates'].cast<double>();
  }
}

class Hirer {
  String? sId;
  String? name;
  double? rating;

  Hirer({this.sId, this.name, this.rating});

  Hirer.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    rating = (json['rating'] as num?)?.toDouble();  }
}
