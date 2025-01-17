// To parse this JSON data, do
//
//     final ouModel = ouModelFromJson(jsonString);

import 'dart:convert';

OuModel ouModelFromJson(String str) => OuModel.fromJson(json.decode(str));

String ouModelToJson(OuModel data) => json.encode(data.toJson());

class OuModel {
  String? status;
  List<Datum>? data;

  OuModel({
    this.status,
    this.data,
  });

  OuModel copyWith({
    String? status,
    List<Datum>? data,
  }) =>
      OuModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory OuModel.fromJson(Map<String, dynamic> json) => OuModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  String? name;
  String? acronyms;
  int? id;
  int? isActive;

  Datum({
    this.name,
    this.acronyms,
    this.id,
    this.isActive,
  });

  Datum copyWith({
    String? name,
    String? acronyms,
    int? id,
    int? isActive,
  }) =>
      Datum(
        name: name ?? this.name,
        acronyms: acronyms ?? this.acronyms,
        id: id ?? this.id,
        isActive: isActive ?? this.isActive,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    name: json["name"],
    acronyms: json["acronyms"],
    id: json["id"],
    isActive: json["is_active"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "acronyms": acronyms,
    "id": id,
    "is_active": isActive,
  };
}
