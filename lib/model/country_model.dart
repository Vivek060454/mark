// To parse this JSON data, do
//
//     final countryModel = countryModelFromJson(jsonString);

import 'dart:convert';

CountryModel countryModelFromJson(String str) => CountryModel.fromJson(json.decode(str));

String countryModelToJson(CountryModel data) => json.encode(data.toJson());

class CountryModel {
  String? status;
  String? message;
  List<CountryDatum>? ouData;

  CountryModel({
    this.status,
    this.message,
    this.ouData,
  });

  CountryModel copyWith({
    String? status,
    String? message,
    List<CountryDatum>? ouData,
  }) =>
      CountryModel(
        status: status ?? this.status,
        message: message ?? this.message,
        ouData: ouData ?? this.ouData,
      );

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
    status: json["status"],
    message: json["message"],
    ouData: json["ouData"] == null ? [] : List<CountryDatum>.from(json["ouData"]!.map((x) => CountryDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "ouData": ouData == null ? [] : List<dynamic>.from(ouData!.map((x) => x.toJson())),
  };
}

class CountryDatum {
  String? name;
  int? id;

  CountryDatum({
    this.name,
    this.id,
  });

  CountryDatum copyWith({
    String? name,
    int? id,
  }) =>
      CountryDatum(
        name: name ?? this.name,
        id: id ?? this.id,
      );

  factory CountryDatum.fromJson(Map<String, dynamic> json) => CountryDatum(
    name: json["name"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "id": id,
  };
}
