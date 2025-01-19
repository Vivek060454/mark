// To parse this JSON data, do
//
//     final orderHistoryModel = orderHistoryModelFromJson(jsonString);

import 'dart:convert';

OrderHistoryModel orderHistoryModelFromJson(String str) =>
    OrderHistoryModel.fromJson(json.decode(str));

String orderHistoryModelToJson(OrderHistoryModel data) =>
    json.encode(data.toJson());

class OrderHistoryModel {
  String? status;
  String? message;
  String? liveMits;
  String? totalMits;
  String? totalExecutions;
  OrderHistoryData? data;

  OrderHistoryModel({
    this.status,
    this.message,
    this.liveMits,
    this.totalMits,
    this.totalExecutions,
    this.data,
  });

  factory OrderHistoryModel.fromJson(Map<String, dynamic> json) =>
      OrderHistoryModel(
        status: json["status"],
        message: json["message"],
        liveMits: json["live_mits"],
        totalMits: json["total_mits"],
        totalExecutions: json["total_executions"],
        data: json["data"] ? null : OrderHistoryData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "live_mits": liveMits,
        "total_mits": totalMits,
        "total_executions": totalExecutions,
        "data": data?.toJson(),
      };
}

class OrderHistoryData {
  int? currentPage;
  List<UserData>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  OrderHistoryData({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory OrderHistoryData.fromJson(Map<String, dynamic> json) =>
      OrderHistoryData(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<UserData>.from(
                json["data"]!.map((x) => UserData.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? []
            : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null
            ? []
            : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class UserData {
  String? userName;
  String? channelName;
  String? countryName;
  String? phoneCode;
  int? id;
  String? outletName;
  String? ouName;
  String? acronynms;

  UserData({
    this.userName,
    this.channelName,
    this.countryName,
    this.phoneCode,
    this.id,
    this.outletName,
    this.ouName,
    this.acronynms,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        userName: json["user_name"],
        channelName: json["channel_name"],
        countryName: json["country_name"],
        phoneCode: json["phone_code"],
        id: json["id"],
        outletName: json["outlet_name"],
        ouName: json["ou_name"],
        acronynms: json["acronynms"],
      );

  Map<String, dynamic> toJson() => {
        "user_name": userName,
        "channel_name": channelName,
        "country_name": countryName,
        "phone_code": phoneCode,
        "id": id,
        "outlet_name": outletName,
        "ou_name": ouName,
        "acronynms": acronynms,
      };
}

class Link {
  String? url;
  String? label;
  bool? active;

  Link({
    this.url,
    this.label,
    this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
      };
}
