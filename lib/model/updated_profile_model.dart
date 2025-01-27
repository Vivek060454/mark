// To parse this JSON data, do
//
//     final updatedProfileModel = updatedProfileModelFromJson(jsonString);

import 'dart:convert';

UpdatedProfileModel updatedProfileModelFromJson(String str) => UpdatedProfileModel.fromJson(json.decode(str));

String updatedProfileModelToJson(UpdatedProfileModel data) => json.encode(data.toJson());

class UpdatedProfileModel {
  final String? status;
  final String? message;
  final String? profileImage;

  UpdatedProfileModel({
    this.status,
    this.message,
    this.profileImage,
  });

  factory UpdatedProfileModel.fromJson(Map<String, dynamic> json) => UpdatedProfileModel(
    status: json["status"],
    message: json["message"],
    profileImage: json["profile_image"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "profile_image": profileImage,
  };
}
