// To parse this JSON data, do
//
//     final ouModel = ouModelFromJson(jsonString);

import 'dart:convert';

OuModel ouModelFromJson(String str) => OuModel.fromJson(json.decode(str));

String ouModelToJson(OuModel data) => json.encode(data.toJson());

class OuModel {
  String? status;
  List<OuList>? data;

  OuModel({
    this.status,
    this.data,
  });

  OuModel copyWith({
    String? status,
    List<OuList>? data,
  }) =>
      OuModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory OuModel.fromJson(Map<String, dynamic> json) => OuModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<OuList>.from(json["data"]!.map((x) => OuList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class OuList {
  String? image;
  dynamic colorCode;
  String? name;
  String? acronyms;
  int? id;
  int? isActive;

  OuList({
    this.image,
    this.colorCode,
    this.name,
    this.acronyms,
    this.id,
    this.isActive,
  });

  OuList copyWith({
    String? image,
    dynamic colorCode,
    String? name,
    String? acronyms,
    int? id,
    int? isActive,
  }) =>
      OuList(
        image: image ?? this.image,
        colorCode: colorCode ?? this.colorCode,
        name: name ?? this.name,
        acronyms: acronyms ?? this.acronyms,
        id: id ?? this.id,
        isActive: isActive ?? this.isActive,
      );

  factory OuList.fromJson(Map<String, dynamic> json) => OuList(
        image: json["image"],
        colorCode: json["color_code"],
        name: json["name"],
        acronyms: json["acronyms"],
        id: json["id"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toJson() => {
        "image": image,
        "color_code": colorCode,
        "name": name,
        "acronyms": acronyms,
        "id": id,
        "is_active": isActive,
      };
}
