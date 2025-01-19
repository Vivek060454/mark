// To parse this JSON data, do
//
//     final channelMilestonesModel = channelMilestonesModelFromJson(jsonString);

import 'dart:convert';

ChannelMilestonesModel channelMilestonesModelFromJson(String str) =>
    ChannelMilestonesModel.fromJson(json.decode(str));

String channelMilestonesModelToJson(ChannelMilestonesModel data) =>
    json.encode(data.toJson());

class ChannelMilestonesModel {
  String? status;
  List<ChannelMilestonesData>? data;

  ChannelMilestonesModel({
    this.status,
    this.data,
  });

  factory ChannelMilestonesModel.fromJson(Map<String, dynamic> json) =>
      ChannelMilestonesModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<ChannelMilestonesData>.from(
                json["data"]!.map((x) => ChannelMilestonesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ChannelMilestonesData {
  int? id;
  String? title;
  String? image;
  int? countryId;
  int? channelId;
  int? createdBy;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  List<Milestoneoption>? milestoneoptions;

  ChannelMilestonesData({
    this.id,
    this.title,
    this.image,
    this.countryId,
    this.channelId,
    this.createdBy,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.milestoneoptions,
  });

  factory ChannelMilestonesData.fromJson(Map<String, dynamic> json) =>
      ChannelMilestonesData(
        id: json["id"],
        title: json["title"],
        image: json["image"],
        countryId: json["country_id"],
        channelId: json["channel_id"],
        createdBy: json["created_by"],
        isActive: json["is_active"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        milestoneoptions: json["milestoneoptions"] == null
            ? []
            : List<Milestoneoption>.from(json["milestoneoptions"]!
                .map((x) => Milestoneoption.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image": image,
        "country_id": countryId,
        "channel_id": channelId,
        "created_by": createdBy,
        "is_active": isActive,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "milestoneoptions": milestoneoptions == null
            ? []
            : List<dynamic>.from(milestoneoptions!.map((x) => x.toJson())),
      };
}

class Milestoneoption {
  int? id;
  int? milestoneId;
  String? option;
  int? isActive;
  String? createdAt;
  String? updatedAt;

  Milestoneoption({
    this.id,
    this.milestoneId,
    this.option,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Milestoneoption.fromJson(Map<String, dynamic> json) =>
      Milestoneoption(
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
