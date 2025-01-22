// To parse this JSON data, do
//
//     final showLanguageModel = showLanguageModelFromJson(jsonString);

import 'dart:convert';

ShowLanguageModel showLanguageModelFromJson(String str) =>
    ShowLanguageModel.fromJson(json.decode(str));

String showLanguageModelToJson(ShowLanguageModel data) =>
    json.encode(data.toJson());

class ShowLanguageModel {
  String? status;
  List<Datum>? data;

  ShowLanguageModel({
    this.status,
    this.data,
  });

  factory ShowLanguageModel.fromJson(Map<String, dynamic> json) =>
      ShowLanguageModel(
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
  String? name;
  String? code;
  int? isActive;
  int? createdBy;
  dynamic createdAt;
  dynamic updatedAt;

  Datum({
    this.id,
    this.name,
    this.code,
    this.isActive,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        code: json["code"],
        isActive: json["is_active"],
        createdBy: json["created_by"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "code": code,
        "is_active": isActive,
        "created_by": createdBy,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
