// To parse this JSON data, do
//
//     final connectHubDetailModel = connectHubDetailModelFromJson(jsonString);

import 'dart:convert';

ConnectHubDetailModel connectHubDetailModelFromJson(String str) => ConnectHubDetailModel.fromJson(json.decode(str));

String connectHubDetailModelToJson(ConnectHubDetailModel data) => json.encode(data.toJson());

class ConnectHubDetailModel {
  String? status;
  Data? data;

  ConnectHubDetailModel({
    this.status,
    this.data,
  });

  ConnectHubDetailModel copyWith({
    String? status,
    Data? data,
  }) =>
      ConnectHubDetailModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory ConnectHubDetailModel.fromJson(Map<String, dynamic> json) => ConnectHubDetailModel(
    status: json["status"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
  };
}

class Data {
  int? id;
  dynamic connectHubTypeId;
  String? headline;
  String? description;
  String? file;
  int? isBanner;
  int? isActive;
  int? createdBy;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? status;
  dynamic connectHubTypeName;

  Data({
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
    this.status,
    this.connectHubTypeName,
  });

  Data copyWith({
    int? id,
    dynamic connectHubTypeId,
    String? headline,
    String? description,
    String? file,
    int? isBanner,
    int? isActive,
    int? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? status,
    dynamic connectHubTypeName,
  }) =>
      Data(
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
        status: status ?? this.status,
        connectHubTypeName: connectHubTypeName ?? this.connectHubTypeName,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    connectHubTypeId: json["connect_hub_type_id"],
    headline: json["headline"],
    description: json["description"],
    file: json["file"],
    isBanner: json["is_banner"],
    isActive: json["is_active"],
    createdBy: json["created_by"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: json["status"],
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
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": status,
    "connect_hub_type_name": connectHubTypeName,
  };
}
