// To parse this JSON data, do
//
//     final DeleteOutletModel = DeleteOutletModelFromJson(jsonString);

import 'dart:convert';

DeleteOutletModel DeleteOutletModelFromJson(String str) =>
    DeleteOutletModel.fromJson(json.decode(str));

String DeleteOutletModelToJson(DeleteOutletModel data) =>
    json.encode(data.toJson());

class DeleteOutletModel {
  String? status;
  String? message;

  DeleteOutletModel({
    this.status,
    this.message,
  });

  factory DeleteOutletModel.fromJson(Map<String, dynamic> json) =>
      DeleteOutletModel(
        status: json["status"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
      };
}
