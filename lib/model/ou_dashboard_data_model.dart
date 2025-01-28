// To parse this JSON data, do
//
//     final ouDashboardModel = ouDashboardModelFromJson(jsonString);

import 'dart:convert';

OuDashboardModel ouDashboardModelFromJson(String str) => OuDashboardModel.fromJson(json.decode(str));

String ouDashboardModelToJson(OuDashboardModel data) => json.encode(data.toJson());

class OuDashboardModel {
  String? status;
  List<Datum>? data;
  int? totalExecution;

  OuDashboardModel({
    this.status,
    this.data,
    this.totalExecution,
  });

  OuDashboardModel copyWith({
    String? status,
    List<Datum>? data,
    int? totalExecution,
  }) =>
      OuDashboardModel(
        status: status ?? this.status,
        data: data ?? this.data,
        totalExecution: totalExecution ?? this.totalExecution,
      );

  factory OuDashboardModel.fromJson(Map<String, dynamic> json) => OuDashboardModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    totalExecution: json["total_execution"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "total_execution": totalExecution,
  };
}

class Datum {
  String? name;
  int? id;
  int? totalExecutions;
  int? totalUsers;

  Datum({
    this.name,
    this.id,
    this.totalExecutions,
    this.totalUsers,
  });

  Datum copyWith({
    String? name,
    int? id,
    int? totalExecutions,
    int? totalUsers,
  }) =>
      Datum(
        name: name ?? this.name,
        id: id ?? this.id,
        totalExecutions: totalExecutions ?? this.totalExecutions,
        totalUsers: totalUsers ?? this.totalUsers,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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
