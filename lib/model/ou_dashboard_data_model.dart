// To parse this JSON data, do
//
//     final ouDashboardModel = ouDashboardModelFromJson(jsonString);

import 'dart:convert';

OuDashboardModel ouDashboardModelFromJson(String str) => OuDashboardModel.fromJson(json.decode(str));

String ouDashboardModelToJson(OuDashboardModel data) => json.encode(data.toJson());

class OuDashboardModel {
  String? status;
  List<OuDashboardList>? data;

  OuDashboardModel({
    this.status,
    this.data,
  });

  OuDashboardModel copyWith({
    String? status,
    List<OuDashboardList>? data,
  }) =>
      OuDashboardModel(
        status: status ?? this.status,
        data: data ?? this.data,
      );

  factory OuDashboardModel.fromJson(Map<String, dynamic> json) => OuDashboardModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<OuDashboardList>.from(json["data"]!.map((x) => OuDashboardList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class OuDashboardList {
  String? name;
  int? id;
  int? totalExecutions;
  int? totalUsers;

  OuDashboardList({
    this.name,
    this.id,
    this.totalExecutions,
    this.totalUsers,
  });

  OuDashboardList copyWith({
    String? name,
    int? id,
    int? totalExecutions,
    int? totalUsers,
  }) =>
      OuDashboardList(
        name: name ?? this.name,
        id: id ?? this.id,
        totalExecutions: totalExecutions ?? this.totalExecutions,
        totalUsers: totalUsers ?? this.totalUsers,
      );

  factory OuDashboardList.fromJson(Map<String, dynamic> json) => OuDashboardList(
    name: json["name"],
    id: json["id"],
    totalExecutions: json["total_executions"],
    totalUsers: json["total_users"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "id": id,
    "total_executions": totalExecutions,
    "total_users": totalUsers,
  };
}
