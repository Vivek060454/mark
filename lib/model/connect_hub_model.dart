// To parse this JSON data, do
//
//     final connectHubModel = connectHubModelFromJson(jsonString);

import 'dart:convert';

ConnectHubModel connectHubModelFromJson(String str) =>
    ConnectHubModel.fromJson(json.decode(str));

String connectHubModelToJson(ConnectHubModel data) =>
    json.encode(data.toJson());

class ConnectHubModel {
  String? status;
  Data? data;

  ConnectHubModel({
    this.status,
    this.data,
  });

  ConnectHubModel copyWith({
    String? status,
    Data? data,
  }) =>
      ConnectHubModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory ConnectHubModel.fromJson(Map<String, dynamic> json) =>
      ConnectHubModel(
        status: json["status"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
      };
}

class Data {
  int? currentPage;
  List<ConnectDataList>? data;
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

  Data({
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

  Data copyWith({
    int? currentPage,
    List<ConnectDataList>? data,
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
      Data(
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

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<ConnectDataList>.from(
                json["data"]!.map((x) => ConnectDataList.fromJson(x))),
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

class ConnectDataList {
  int? id;
  int? connectHubTypeId;
  String? headline;
  String? description;
  String? file;
  int? isBanner;
  int? isActive;
  int? createdBy;
  String? createdAt;
  String? updatedAt;
  String? connectHubTypeName;

  ConnectDataList({
    this.id,
    this.connectHubTypeId,
    this.headline,
    this.description,
    this.file,
    this.isBanner,
    this.isActive,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.connectHubTypeName,
  });

  ConnectDataList copyWith({
    int? id,
    int? connectHubTypeId,
    String? headline,
    String? description,
    String? file,
    int? isBanner,
    int? isActive,
    int? createdBy,
    String? createdAt,
    String? updatedAt,
    String? connectHubTypeName,
  }) =>
      ConnectDataList(
        id: id ?? this.id,
        connectHubTypeId: connectHubTypeId ?? this.connectHubTypeId,
        headline: headline ?? this.headline,
        description: description ?? this.description,
        file: file ?? this.file,
        isBanner: isBanner ?? this.isBanner,
        isActive: isActive ?? this.isActive,
        createdBy: createdBy ?? this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        connectHubTypeName: connectHubTypeName ?? this.connectHubTypeName,
      );

  factory ConnectDataList.fromJson(Map<String, dynamic> json) =>
      ConnectDataList(
        id: json["id"],
        connectHubTypeId: json["connect_hub_type_id"],
        headline: json["headline"],
        description: json["description"],
        file: json["file"],
        isBanner: json["is_banner"],
        isActive: json["is_active"],
        createdBy: json["created_by"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        connectHubTypeName: json["connect_hub_type_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "connect_hub_type_id": connectHubTypeId,
        "headline": headline,
        "description": description,
        "file": file,
        "is_banner": isBanner,
        "is_active": isActive,
        "created_by": createdBy,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "connect_hub_type_name": connectHubTypeName,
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
