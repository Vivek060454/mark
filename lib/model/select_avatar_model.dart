// To parse this JSON data, do
//
//     final selectAvatarModel = selectAvatarModelFromJson(jsonString);

import 'dart:convert';

SelectAvatarModel selectAvatarModelFromJson(String str) =>
    SelectAvatarModel.fromJson(json.decode(str));

String selectAvatarModelToJson(SelectAvatarModel data) =>
    json.encode(data.toJson());

class SelectAvatarModel {
  String? status;
  List<Datum>? data;

  SelectAvatarModel({
    this.status,
    this.data,
  });

  factory SelectAvatarModel.fromJson(Map<String, dynamic> json) =>
      SelectAvatarModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  String? image;
  int? isActive;
  int? createdBy;
  String? createdAt;
  String? updatedAt;

  Datum({
    this.id,
    this.image,
    this.isActive,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        image: json["image"],
        isActive: json["is_active"],
        createdBy: json["created_by"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "image": image,
        "is_active": isActive,
        "created_by": createdBy,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
