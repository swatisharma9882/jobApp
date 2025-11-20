class DropdownListResponse {
  int? statusCode;
  bool? status;
  String? message;
  List<DropDownMenuItem>? data;

  DropdownListResponse({this.statusCode, this.status, this.message, this.data});

  DropdownListResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DropDownMenuItem>[];
      json['data'].forEach((v) {
        data!.add(DropDownMenuItem.fromJson(v));
      });
    }
  }
}

class DropDownMenuItem {
  String? sId;
  String? title;

  DropDownMenuItem({this.sId, this.title});

  DropDownMenuItem.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
  }
}
