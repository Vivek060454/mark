// To parse this JSON data, do
//
//     final teamMemberModel = teamMemberModelFromJson(jsonString);

import 'dart:convert';

TeamMemberModel teamMemberModelFromJson(String str) =>
    TeamMemberModel.fromJson(json.decode(str));

String teamMemberModelToJson(TeamMemberModel data) =>
    json.encode(data.toJson());

class TeamMemberModel {
  String? status;
  List<TeamMember>? teamMembers;
  String? message;

  TeamMemberModel({
    this.status,
    this.teamMembers,
    this.message,
  });

  factory TeamMemberModel.fromJson(Map<String, dynamic> json) =>
      TeamMemberModel(
        status: json["status"],
        teamMembers: json["team_members"] == null
            ? []
            : List<TeamMember>.from(
                json["team_members"]!.map((x) => TeamMember.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "team_members": teamMembers == null
            ? []
            : List<dynamic>.from(teamMembers!.map((x) => x.toJson())),
        "message": message,
      };
}

class TeamMember {
  int? id;
  String? name;
  String? profileImage;

  TeamMember({
    this.id,
    this.name,
    this.profileImage,
  });

  factory TeamMember.fromJson(Map<String, dynamic> json) => TeamMember(
        id: json["id"],
        name: json["name"],
        profileImage: json["profile_image"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "profile_image": profileImage,
      };
}
