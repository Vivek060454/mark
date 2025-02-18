// To parse this JSON data, do
//
//     final channelDataModel = channelDataModelFromJson(jsonString);

import 'dart:convert';

ChannelDataModel channelDataModelFromJson(String str) => ChannelDataModel.fromJson(json.decode(str));

String channelDataModelToJson(ChannelDataModel data) => json.encode(data.toJson());

class ChannelDataModel {
  String? status;
  List<ChannelData>? data;

  ChannelDataModel({
    this.status,
    this.data,
  });

  factory ChannelDataModel.fromJson(Map<String, dynamic> json) => ChannelDataModel(
        status: json["status"],
        data: json["data"] == null ? [] : List<ChannelData>.from(json["data"]!.map((x) => ChannelData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ChannelData {
  int? id;
  String? name;
  String? nickname;
  int? countryId;
  int? createdBy;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  List<Milestone>? milestones;

  ChannelData({
    this.id,
    this.name,
    this.nickname,
    this.countryId,
    this.createdBy,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.milestones,
  });

  factory ChannelData.fromJson(Map<String, dynamic> json) => ChannelData(
        id: json["id"],
        name: json["name"],
        nickname: json["nickname"],
        countryId: json["country_id"],
        createdBy: json["created_by"],
        isActive: json["is_active"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        milestones: json["milestones"] == null
            ? []
            : List<Milestone>.from(json["milestones"]!.map((x) => Milestone.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "nickname": nickname,
        "country_id": countryId,
        "created_by": createdBy,
        "is_active": isActive,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "milestones": milestones == null ? [] : List<dynamic>.from(milestones!.map((x) => x.toJson())),
      };
}

class Milestone {
  int? id;
  String? title;
  String? link;
  dynamic image;
  dynamic coverImage;
  dynamic hashtag;
  int? countryId;
  int? channelId;
  int? createdBy;
  int? isActive;
  dynamic createdAt;
  dynamic taskTypeId;
  dynamic updatedAt;
  List<Milestoneoption>? milestoneoptions;

  Milestone({
    this.id,
    this.title,
    this.link,
    this.image,
    this.hashtag,
    this.countryId,
    this.coverImage,
    this.channelId,
    this.createdBy,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.taskTypeId,
    this.milestoneoptions,
  });

  factory Milestone.fromJson(Map<String, dynamic> json) => Milestone(
        id: json["id"],
        title: json["title"],
        link: json["link"],
        image: json["image"],
        hashtag: json["hashtag"],
        coverImage: json["cover_image"],
        countryId: json["country_id"],
        channelId: json["channel_id"],
        createdBy: json["created_by"],
        isActive: json["is_active"],
        createdAt: json["created_at"],
        taskTypeId: json["task_type_id"],
        updatedAt: json["updated_at"],
        milestoneoptions: json["milestoneoptions"] == null
            ? []
            : List<Milestoneoption>.from(json["milestoneoptions"]!.map((x) => Milestoneoption.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "link": link,
        "image": image,
        "country_id": countryId,
        "hashtag": hashtag,
        "channel_id": channelId,
        "cover_image": coverImage,
        "created_by": createdBy,
        "is_active": isActive,
        "created_at": createdAt,
        "task_type_id": taskTypeId,
        "updated_at": updatedAt,
        "milestoneoptions":
            milestoneoptions == null ? [] : List<dynamic>.from(milestoneoptions!.map((x) => x.toJson())),
      };
}

class Milestoneoption {
  int? id;
  int? milestoneId;
  String? option;
  int? isActive;
  dynamic createdAt;
  dynamic updatedAt;

  Milestoneoption({
    this.id,
    this.milestoneId,
    this.option,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Milestoneoption.fromJson(Map<String, dynamic> json) => Milestoneoption(
        id: json["id"],
        milestoneId: json["milestone_id"],
        option: json["option"],
        isActive: json["is_active"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "milestone_id": milestoneId,
        "option": option,
        "is_active": isActive,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
