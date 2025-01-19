// To parse this JSON data, do
//
//     final homeBannerModel = homeBannerModelFromJson(jsonString);

import 'dart:convert';

HomeBannerModel homeBannerModelFromJson(String str) =>
    HomeBannerModel.fromJson(json.decode(str));

String homeBannerModelToJson(HomeBannerModel data) =>
    json.encode(data.toJson());

class HomeBannerModel {
  String? status;
  List<ProjectImage>? projectImages;

  HomeBannerModel({
    this.status,
    this.projectImages,
  });

  HomeBannerModel copyWith({
    String? status,
    List<ProjectImage>? projectImages,
  }) =>
      HomeBannerModel(
        status: status ?? this.status,
        projectImages: projectImages ?? this.projectImages,
      );

  factory HomeBannerModel.fromJson(Map<String, dynamic> json) =>
      HomeBannerModel(
        status: json["status"],
        projectImages: json["project_images"] == null
            ? []
            : List<ProjectImage>.from(
                json["project_images"]!.map((x) => ProjectImage.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "project_images": projectImages == null
            ? []
            : List<dynamic>.from(projectImages!.map((x) => x.toJson())),
      };
}

class ProjectImage {
  int? id;
  String? file;
  int? isBanner;

  ProjectImage({
    this.id,
    this.file,
    this.isBanner,
  });

  ProjectImage copyWith({
    int? id,
    String? file,
    int? isBanner,
  }) =>
      ProjectImage(
        id: id ?? this.id,
        file: file ?? this.file,
        isBanner: isBanner ?? this.isBanner,
      );

  factory ProjectImage.fromJson(Map<String, dynamic> json) => ProjectImage(
        id: json["id"],
        file: json["file"],
        isBanner: json["is_banner"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "file": file,
        "is_banner": isBanner,
      };
}
