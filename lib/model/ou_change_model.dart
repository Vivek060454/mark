// To parse this JSON data, do
//
//     final ouChangesModel = ouChangesModelFromJson(jsonString);

import 'dart:convert';

OuChangesModel ouChangesModelFromJson(String str) => OuChangesModel.fromJson(json.decode(str));

String ouChangesModelToJson(OuChangesModel data) => json.encode(data.toJson());

class OuChangesModel {
  String? status;
  String? message;
  OuData? ouData;

  OuChangesModel({
    this.status,
    this.message,
    this.ouData,
  });

  OuChangesModel copyWith({
    String? status,
    String? message,
    OuData? ouData,
  }) =>
      OuChangesModel(
        status: status ?? this.status,
        message: message ?? this.message,
        ouData: ouData ?? this.ouData,
      );

  factory OuChangesModel.fromJson(Map<String, dynamic> json) => OuChangesModel(
    status: json["status"],
    message: json["message"],
    ouData: json["ouData"] == null ? null : OuData.fromJson(json["ouData"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "ouData": ouData?.toJson(),
  };
}

class OuData {
  int? id;
  String? name;
  String? acronynms;
  int? createdBy;
  String? image;
  dynamic colorCode;
  int? isActive;
  dynamic createdAt;
  DateTime? updatedAt;

  OuData({
    this.id,
    this.name,
    this.acronynms,
    this.createdBy,
    this.image,
    this.colorCode,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  OuData copyWith({
    int? id,
    String? name,
    String? acronynms,
    int? createdBy,
    String? image,
    dynamic colorCode,
    int? isActive,
    dynamic createdAt,
    DateTime? updatedAt,
  }) =>
      OuData(
        id: id ?? this.id,
        name: name ?? this.name,
        acronynms: acronynms ?? this.acronynms,
        createdBy: createdBy ?? this.createdBy,
        image: image ?? this.image,
        colorCode: colorCode ?? this.colorCode,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory OuData.fromJson(Map<String, dynamic> json) => OuData(
    id: json["id"],
    name: json["name"],
    acronynms: json["acronynms"],
    createdBy: json["created_by"],
    image: json["image"],
    colorCode: json["color_code"],
    isActive: json["is_active"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "acronynms": acronynms,
    "created_by": createdBy,
    "image": image,
    "color_code": colorCode,
    "is_active": isActive,
    "created_at": createdAt,
    "updated_at": updatedAt?.toIso8601String(),
  };
}
