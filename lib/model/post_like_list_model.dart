// To parse this JSON data, do
//
//     final postLikeListModel = postLikeListModelFromJson(jsonString);

import 'dart:convert';

PostLikeListModel postLikeListModelFromJson(String str) =>
    PostLikeListModel.fromJson(json.decode(str));

String postLikeListModelToJson(PostLikeListModel data) =>
    json.encode(data.toJson());

class PostLikeListModel {
  String? status;
  String? message;
  LikeData? data;

  PostLikeListModel({
    this.status,
    this.message,
    this.data,
  });

  PostLikeListModel copyWith({
    String? status,
    String? message,
    LikeData? likeData,
  }) =>
      PostLikeListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: likeData ?? this.data,
      );

  factory PostLikeListModel.fromJson(Map<String, dynamic> json) =>
      PostLikeListModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : LikeData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class LikeData {
  int? currentPage;
  List<PostLikeList>? data;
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

  LikeData({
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

  LikeData copyWith({
    int? currentPage,
    List<PostLikeList>? data,
    String? firstPageUrl,
    int? from,
    int? lastPage,
    String? lastPageUrl,
    List<Link>? links,
    dynamic nextPageUrl,
    String? path,
    int? perPage,
    dynamic prevPageUrl,
    int? to,
    int? total,
  }) =>
      LikeData(
        currentPage: currentPage ?? this.currentPage,
        data: data ?? this.data,
        firstPageUrl: firstPageUrl ?? this.firstPageUrl,
        from: from ?? this.from,
        lastPage: lastPage ?? this.lastPage,
        lastPageUrl: lastPageUrl ?? this.lastPageUrl,
        links: links ?? this.links,
        nextPageUrl: nextPageUrl ?? this.nextPageUrl,
        path: path ?? this.path,
        perPage: perPage ?? this.perPage,
        prevPageUrl: prevPageUrl ?? this.prevPageUrl,
        to: to ?? this.to,
        total: total ?? this.total,
      );

  factory LikeData.fromJson(Map<String, dynamic> json) => LikeData(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<PostLikeList>.from(
                json["data"]!.map((x) => PostLikeList.fromJson(x))),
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

class PostLikeList {
  String? name;
  String? profileImage;
  int? userId;

  PostLikeList({
    this.name,
    this.profileImage,
    this.userId,
  });

  PostLikeList copyWith({
    String? name,
    String? profileImage,
    int? userId,
  }) =>
      PostLikeList(
        name: name ?? this.name,
        profileImage: profileImage ?? this.profileImage,
        userId: userId ?? this.userId,
      );

  factory PostLikeList.fromJson(Map<String, dynamic> json) => PostLikeList(
        name: json["name"],
        profileImage: json["profile_image"],
        userId: json["user_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "profile_image": profileImage,
        "user_id": userId,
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

  Link copyWith({
    String? url,
    String? label,
    bool? active,
  }) =>
      Link(
        url: url ?? this.url,
        label: label ?? this.label,
        active: active ?? this.active,
      );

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
