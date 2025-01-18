// To parse this JSON data, do
//
//     final scoreCardModel = scoreCardModelFromJson(jsonString);

import 'dart:convert';

ScoreCardModel scoreCardModelFromJson(String str) => ScoreCardModel.fromJson(json.decode(str));

String scoreCardModelToJson(ScoreCardModel data) => json.encode(data.toJson());

class ScoreCardModel {
  String? status;
  int? totalUsers;
  int? noOfExecutions;
  int? noOfTeams;

  ScoreCardModel({
    this.status,
    this.totalUsers,
    this.noOfExecutions,
    this.noOfTeams,
  });

  ScoreCardModel copyWith({
    String? status,
    int? totalUsers,
    int? noOfExecutions,
    int? noOfTeams,
  }) =>
      ScoreCardModel(
        status: status ?? this.status,
        totalUsers: totalUsers ?? this.totalUsers,
        noOfExecutions: noOfExecutions ?? this.noOfExecutions,
        noOfTeams: noOfTeams ?? this.noOfTeams,
      );

  factory ScoreCardModel.fromJson(Map<String, dynamic> json) => ScoreCardModel(
    status: json["status"],
    totalUsers: json["total_users"],
    noOfExecutions: json["no_of_executions"],
    noOfTeams: json["no_of_teams"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "total_users": totalUsers,
    "no_of_executions": noOfExecutions,
    "no_of_teams": noOfTeams,
  };
}
