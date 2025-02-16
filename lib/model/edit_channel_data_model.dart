// To parse this JSON data, do
//
//     final editChannelDataModel = editChannelDataModelFromJson(jsonString);

import 'dart:convert';

EditChannelDataModel editChannelDataModelFromJson(String str) => EditChannelDataModel.fromJson(json.decode(str));

String editChannelDataModelToJson(EditChannelDataModel data) => json.encode(data.toJson());

class EditChannelDataModel {
  final String? status;
  final String? message;
  final Data? data;
  final Orders? orders;

  EditChannelDataModel({
    this.status,
    this.message,
    this.data,
    this.orders,
  });

  factory EditChannelDataModel.fromJson(Map<String, dynamic> json) => EditChannelDataModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    orders: json["orders"] == null ? null : Orders.fromJson(json["orders"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "orders": orders?.toJson(),
  };
}

class Data {
  final int? id;
  final String? name;
  final dynamic nickname;
  final String? countryName;
  final String? phoneCode;
  final int? createdBy;
  final String? ouName;
  final String? acronynms;
  final int? isActive;
  final List<Milestone>? milestones;

  Data({
    this.id,
    this.name,
    this.nickname,
    this.countryName,
    this.phoneCode,
    this.createdBy,
    this.ouName,
    this.acronynms,
    this.isActive,
    this.milestones,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    name: json["name"],
    nickname: json["nickname"],
    countryName: json["country_name"],
    phoneCode: json["phone_code"],
    createdBy: json["created_by"],
    ouName: json["ou_name"],
    acronynms: json["acronynms"],
    isActive: json["is_active"],
    milestones: json["milestones"] == null ? [] : List<Milestone>.from(json["milestones"]!.map((x) => Milestone.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "nickname": nickname,
    "country_name": countryName,
    "phone_code": phoneCode,
    "created_by": createdBy,
    "ou_name": ouName,
    "acronynms": acronynms,
    "is_active": isActive,
    "milestones": milestones == null ? [] : List<dynamic>.from(milestones!.map((x) => x.toJson())),
  };
}

class Milestone {
  final int? id;
  final String? title;
  final String? image;
  final dynamic imageName;
  final String? link;
  final int? countryId;
  final int? channelId;
  final int? createdBy;
  final int? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<Milestoneoption>? milestoneoptions;

  Milestone({
    this.id,
    this.title,
    this.image,
    this.imageName,
    this.link,
    this.countryId,
    this.channelId,
    this.createdBy,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.milestoneoptions,
  });

  factory Milestone.fromJson(Map<String, dynamic> json) => Milestone(
    id: json["id"],
    title: json["title"],
    image: json["image"],
    imageName: json["image_name"],
    link: json["link"],
    countryId: json["country_id"],
    channelId: json["channel_id"],
    createdBy: json["created_by"],
    isActive: json["is_active"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    milestoneoptions: json["milestoneoptions"] == null ? [] : List<Milestoneoption>.from(json["milestoneoptions"]!.map((x) => Milestoneoption.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "image": image,
    "image_name": imageName,
    "link": link,
    "country_id": countryId,
    "channel_id": channelId,
    "created_by": createdBy,
    "is_active": isActive,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "milestoneoptions": milestoneoptions == null ? [] : List<dynamic>.from(milestoneoptions!.map((x) => x.toJson())),
  };
}

class Milestoneoption {
  final int? id;
  final int? milestoneId;
  final String? option;
  final int? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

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
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "milestone_id": milestoneId,
    "option": option,
    "is_active": isActive,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class Orders {
  final int? id;
  final String? outletName;
  final int? channelId;
  final int? userId;
  final int? submittedBy;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? offlineTime;
  final String? channelName;
  final List<Ordertask>? ordertask;

  Orders({
    this.id,
    this.outletName,
    this.channelId,
    this.userId,
    this.submittedBy,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.offlineTime,
    this.channelName,
    this.ordertask,
  });

  factory Orders.fromJson(Map<String, dynamic> json) => Orders(
    id: json["id"],
    outletName: json["outlet_name"],
    channelId: json["channel_id"],
    userId: json["user_id"],
    submittedBy: json["submitted_by"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    offlineTime: json["offline_time"] == null ? null : DateTime.parse(json["offline_time"]),
    channelName: json["channel_name"],
    ordertask: json["ordertask"] == null ? [] : List<Ordertask>.from(json["ordertask"]!.map((x) => Ordertask.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "outlet_name": outletName,
    "channel_id": channelId,
    "user_id": userId,
    "submitted_by": submittedBy,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "offline_time": offlineTime?.toIso8601String(),
    "channel_name": channelName,
    "ordertask": ordertask == null ? [] : List<dynamic>.from(ordertask!.map((x) => x.toJson())),
  };
}

class Ordertask {
  final int? id;
  final int? orderId;
  final int? milestoneId;
  final int? optionId;
  final dynamic taskImage;
  final int? isApproved;
  final dynamic hashtagId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<Ordertaskimage>? ordertaskimages;

  Ordertask({
    this.id,
    this.orderId,
    this.milestoneId,
    this.optionId,
    this.taskImage,
    this.isApproved,
    this.hashtagId,
    this.createdAt,
    this.updatedAt,
    this.ordertaskimages,
  });

  factory Ordertask.fromJson(Map<String, dynamic> json) => Ordertask(
    id: json["id"],
    orderId: json["order_id"],
    milestoneId: json["milestone_id"],
    optionId: json["option_id"],
    taskImage: json["task_image"],
    isApproved: json["is_approved"],
    hashtagId: json["hashtag_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    ordertaskimages: json["ordertaskimages"] == null ? [] : List<Ordertaskimage>.from(json["ordertaskimages"]!.map((x) => Ordertaskimage.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id": orderId,
    "milestone_id": milestoneId,
    "option_id": optionId,
    "task_image": taskImage,
    "is_approved": isApproved,
    "hashtag_id": hashtagId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "ordertaskimages": ordertaskimages == null ? [] : List<dynamic>.from(ordertaskimages!.map((x) => x.toJson())),
  };
}

class Ordertaskimage {
  final int? id;
  final int? orderTaskId;
  final String? image;
  final String? beforeImage;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Ordertaskimage({
    this.id,
    this.orderTaskId,
    this.image,
    this.beforeImage,
    this.createdAt,
    this.updatedAt,
  });

  factory Ordertaskimage.fromJson(Map<String, dynamic> json) => Ordertaskimage(
    id: json["id"],
    orderTaskId: json["order_task_id"],
    image: json["image"],
    beforeImage: json["before_image"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_task_id": orderTaskId,
    "image": image,
    "before_image": beforeImage,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
