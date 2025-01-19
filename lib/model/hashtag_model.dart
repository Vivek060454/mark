// To parse this JSON data, do
//
//     final hashtagModel = hashtagModelFromJson(jsonString);

import 'dart:convert';

HashtagModel hashtagModelFromJson(String str) =>
    HashtagModel.fromJson(json.decode(str));

String hashtagModelToJson(HashtagModel data) => json.encode(data.toJson());

class HashtagModel {
  String? status;
  List<HashtagList>? data;

  HashtagModel({
    this.status,
    this.data,
  });

  HashtagModel copyWith({
    String? status,
    List<HashtagList>? data,
  }) =>
      HashtagModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory HashtagModel.fromJson(Map<String, dynamic> json) => HashtagModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<HashtagList>.from(
                json["data"]!.map((x) => HashtagList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class HashtagList {
  int? id;
  String? title;
  String? countryName;
  String? phoneCode;
  int? createdBy;
  String? ouName;
  String? ouImage;

  HashtagList({
    this.id,
    this.title,
    this.countryName,
    this.phoneCode,
    this.createdBy,
    this.ouName,
    this.ouImage,
  });

  HashtagList copyWith({
    int? id,
    String? title,
    String? countryName,
    String? phoneCode,
    int? createdBy,
    String? ouName,
    String? ouImage,
  }) =>
      HashtagList(
        id: id ?? this.id,
        title: title ?? this.title,
        countryName: countryName ?? this.countryName,
        phoneCode: phoneCode ?? this.phoneCode,
        createdBy: createdBy ?? this.createdBy,
        ouName: ouName ?? this.ouName,
        ouImage: ouImage ?? this.ouImage,
      );

  factory HashtagList.fromJson(Map<String, dynamic> json) => HashtagList(
        id: json["id"],
        title: json["title"],
        countryName: json["country_name"],
        phoneCode: json["phone_code"],
        createdBy: json["created_by"],
        ouName: json["ou_name"],
        ouImage: json["ou_image"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "country_name": countryName,
        "phone_code": phoneCode,
        "created_by": createdBy,
        "ou_name": ouName,
        "ou_image": ouImage,
      };
}
