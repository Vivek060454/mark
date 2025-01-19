// To parse this JSON data, do
//
//     final galleryModel = galleryModelFromJson(jsonString);

import 'dart:convert';

GalleryModel galleryModelFromJson(String str) =>
    GalleryModel.fromJson(json.decode(str));

String galleryModelToJson(GalleryModel data) => json.encode(data.toJson());

class GalleryModel {
  String? status;
  String? message;
  List<Datum>? data;

  GalleryModel({
    this.status,
    this.message,
    this.data,
  });

  GalleryModel copyWith({
    String? status,
    String? message,
    List<Datum>? data,
  }) =>
      GalleryModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory GalleryModel.fromJson(Map<String, dynamic> json) => GalleryModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  int? orderId;
  int? milestoneId;
  int? optionId;
  String? taskImage;
  int? isApproved;
  String? createdAt;
  String? updatedAt;
  String? title;
  String? image;
  int? countryId;
  int? channelId;
  int? createdBy;
  int? isActive;

  Datum({
    this.id,
    this.orderId,
    this.milestoneId,
    this.optionId,
    this.taskImage,
    this.isApproved,
    this.createdAt,
    this.updatedAt,
    this.title,
    this.image,
    this.countryId,
    this.channelId,
    this.createdBy,
    this.isActive,
  });

  Datum copyWith({
    int? id,
    int? orderId,
    int? milestoneId,
    int? optionId,
    String? taskImage,
    int? isApproved,
    String? createdAt,
    String? updatedAt,
    String? title,
    String? image,
    int? countryId,
    int? channelId,
    int? createdBy,
    int? isActive,
  }) =>
      Datum(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        milestoneId: milestoneId ?? this.milestoneId,
        optionId: optionId ?? this.optionId,
        taskImage: taskImage ?? this.taskImage,
        isApproved: isApproved ?? this.isApproved,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        title: title ?? this.title,
        image: image ?? this.image,
        countryId: countryId ?? this.countryId,
        channelId: channelId ?? this.channelId,
        createdBy: createdBy ?? this.createdBy,
        isActive: isActive ?? this.isActive,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        orderId: json["order_id"],
        milestoneId: json["milestone_id"],
        optionId: json["option_id"],
        taskImage: json["task_image"],
        isApproved: json["is_approved"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        title: json["title"],
        image: json["image"],
        countryId: json["country_id"],
        channelId: json["channel_id"],
        createdBy: json["created_by"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "milestone_id": milestoneId,
        "option_id": optionId,
        "task_image": taskImage,
        "is_approved": isApproved,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "title": title,
        "image": image,
        "country_id": countryId,
        "channel_id": channelId,
        "created_by": createdBy,
        "is_active": isActive,
      };
}
