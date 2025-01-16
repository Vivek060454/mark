// To parse this JSON data, do
//
//     final homeBannerModel = homeBannerModelFromJson(jsonString);

import 'dart:convert';

HomeBannerModel homeBannerModelFromJson(String str) => HomeBannerModel.fromJson(json.decode(str));

String homeBannerModelToJson(HomeBannerModel data) => json.encode(data.toJson());

class HomeBannerModel {
  String? status;
  String? projectImages;

  HomeBannerModel({
    this.status,
    this.projectImages,
  });

  HomeBannerModel copyWith({
    String? status,
    String? projectImages,
  }) =>
      HomeBannerModel(
        status: status ?? this.status,
        projectImages: projectImages ?? this.projectImages,
      );

  factory HomeBannerModel.fromJson(Map<String, dynamic> json) => HomeBannerModel(
    status: json["status"],
    projectImages: json["project_images"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "project_images": projectImages,
  };
}
