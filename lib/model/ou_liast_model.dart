// To parse this JSON data, do
//
//     final ouLlistModel = ouLlistModelFromJson(jsonString);

import 'dart:convert';

OuLlistModel ouLlistModelFromJson(String str) => OuLlistModel.fromJson(json.decode(str));

String ouLlistModelToJson(OuLlistModel data) => json.encode(data.toJson());

class OuLlistModel {
  String? status;
  String? message;
  List<OuDatum>? ouData;

  OuLlistModel({
    this.status,
    this.message,
    this.ouData,
  });

  OuLlistModel copyWith({
    String? status,
    String? message,
    List<OuDatum>? ouData,
  }) =>
      OuLlistModel(
        status: status ?? this.status,
        message: message ?? this.message,
        ouData: ouData ?? this.ouData,
      );

  factory OuLlistModel.fromJson(Map<String, dynamic> json) => OuLlistModel(
    status: json["status"],
    message: json["message"],
    ouData: json["ouData"] == null ? [] : List<OuDatum>.from(json["ouData"]!.map((x) => OuDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "ouData": ouData == null ? [] : List<dynamic>.from(ouData!.map((x) => x.toJson())),
  };
}

class OuDatum {
  int? id;
  String? name;
  String? acronynms;
  int? createdBy;
  String? image;
  dynamic colorCode;
  int? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  OuDatum({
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

  OuDatum copyWith({
    int? id,
    String? name,
    String? acronynms,
    int? createdBy,
    String? image,
    dynamic colorCode,
    int? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      OuDatum(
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

  factory OuDatum.fromJson(Map<String, dynamic> json) => OuDatum(
    id: json["id"],
    name: json["name"],
    acronynms: json["acronynms"],
    createdBy: json["created_by"],
    image: json["image"],
    colorCode: json["color_code"],
    isActive: json["is_active"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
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
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
