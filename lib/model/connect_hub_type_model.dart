// To parse this JSON data, do
//
//     final connectHubTypeModel = connectHubTypeModelFromJson(jsonString);

import 'dart:convert';

ConnectHubTypeModel connectHubTypeModelFromJson(String str) =>
    ConnectHubTypeModel.fromJson(json.decode(str));

String connectHubTypeModelToJson(ConnectHubTypeModel data) =>
    json.encode(data.toJson());

class ConnectHubTypeModel {
  String? status;
  List<ConnectTypeList>? data;

  ConnectHubTypeModel({
    this.status,
    this.data,
  });

  ConnectHubTypeModel copyWith({
    String? status,
    List<ConnectTypeList>? data,
  }) =>
      ConnectHubTypeModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory ConnectHubTypeModel.fromJson(Map<String, dynamic> json) =>
      ConnectHubTypeModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<ConnectTypeList>.from(
                json["data"]!.map((x) => ConnectTypeList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ConnectTypeList {
  int? id;
  String? title;
  int? isActive;
  int? createdBy;
  String? createdAt;
  String? updatedAt;

  ConnectTypeList({
    this.id,
    this.title,
    this.isActive,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  ConnectTypeList copyWith({
    int? id,
    String? title,
    int? isActive,
    int? createdBy,
    String? createdAt,
    String? updatedAt,
  }) =>
      ConnectTypeList(
        id: id ?? this.id,
        title: title ?? this.title,
        isActive: isActive ?? this.isActive,
        createdBy: createdBy ?? this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory ConnectTypeList.fromJson(Map<String, dynamic> json) =>
      ConnectTypeList(
        id: json["id"],
        title: json["title"],
        isActive: json["is_active"],
        createdBy: json["created_by"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "is_active": isActive,
        "created_by": createdBy,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
