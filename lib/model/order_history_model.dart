// To parse this JSON data, do
//
//     final orderHistoryModel = orderHistoryModelFromJson(jsonString);

import 'dart:convert';

OrderHistoryModel orderHistoryModelFromJson(String str) => OrderHistoryModel.fromJson(json.decode(str));

String orderHistoryModelToJson(OrderHistoryModel data) => json.encode(data.toJson());

class OrderHistoryModel {
  final String? status;
  final String? message;
  final String? teamCode;
  final dynamic liveMits;
  final dynamic taskCompleted;
  final dynamic executionAchieved;
  final dynamic outletCovers;
  final dynamic totalMits;
  final dynamic totalExecutions;
  final dynamic activeUser;
  final dynamic noOfTeams;
  final List<TeamMember>? teamMembers;
  final Data? data;

  OrderHistoryModel({
    this.status,
    this.message,
    this.teamCode,
    this.liveMits,
    this.totalMits,
    this.executionAchieved,
    this.outletCovers,
    this.taskCompleted,
    this.totalExecutions,
    this.teamMembers,
    this.activeUser,
    this.noOfTeams,
    this.data,
  });

  factory OrderHistoryModel.fromJson(Map<String, dynamic> json) => OrderHistoryModel(
    status: json["status"],
    message: json["message"],
    liveMits: json["live_mits"],
    taskCompleted: json["task_completed"],
    outletCovers: json["outlet_covers"],
    executionAchieved: json["execution_achieved"],
    teamCode: json["team_code"],
    activeUser: json["active_users"],
    noOfTeams: json["no_of_teams"],
    totalMits: json["total_mits"],
    totalExecutions: json["total_executions"],
    teamMembers: json["team_members"] == null ? [] : List<TeamMember>.from(json["team_members"]!.map((x) => TeamMember.fromJson(x))),
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "team_code": teamCode,
    "live_mits": liveMits,
    "outlet_covers": outletCovers,
    "task_completed": taskCompleted,
    "execution_achieved": executionAchieved,
    "active_users": activeUser,
    "no_of_teams": noOfTeams,
    "total_mits": totalMits,
    "total_executions": totalExecutions,
    "team_members": teamMembers == null ? [] : List<dynamic>.from(teamMembers!.map((x) => x.toJson())),
    "data": data?.toJson(),
  };
}

class Data {
  int? currentPage;
  final List<Datum>? data;
  final String? firstPageUrl;
  final int? from;
  final int? lastPage;
  final String? lastPageUrl;
  final List<Link>? links;
   dynamic nextPageUrl;
  final String? path;
  final int? perPage;
  final dynamic prevPageUrl;
  final int? to;
  final int? total;

  Data({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    currentPage: json["current_page"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    firstPageUrl: json["first_page_url"],
    from: json["from"],
    lastPage: json["last_page"],
    lastPageUrl: json["last_page_url"],
    links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
    nextPageUrl: json["next_page_url"],
    path: json["path"],
    perPage: json["per_page"],
    prevPageUrl: json["prev_page_url"],
    to: json["to"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "first_page_url": firstPageUrl,
    "from": from,
    "last_page": lastPage,
    "last_page_url": lastPageUrl,
    "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
    "next_page_url": nextPageUrl,
    "path": path,
    "per_page": perPage,
    "prev_page_url": prevPageUrl,
    "to": to,
    "total": total,
  };
}

class Datum {
  final String? userName;
  final String? channelName;
  final String? countryName;
  final String? phoneCode;
  final int? id;
  final String? outletName;
  final String? ouName;
  final String? acronynms;
  List<int>? submittedAnswerFlag;


  Datum({
    this.userName,
    this.channelName,
    this.countryName,
    this.phoneCode,
    this.id,
    this.outletName,
    this.ouName,
    this.acronynms,
    this.submittedAnswerFlag,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    userName: json["user_name"],
    channelName: json["channel_name"],
    countryName: json["country_name"],
    phoneCode: json["phone_code"],
    id: json["id"],
    outletName: json["outlet_name"],
    ouName: json["ou_name"],
    submittedAnswerFlag: json["submitted_answer_flag"] == null ? [] : List<int>.from(json["submitted_answer_flag"]!.map((x) => x)),
    acronynms: json["acronynms"],
  );

  Map<String, dynamic> toJson() => {
    "user_name": userName,
    "channel_name": channelName,
    "country_name": countryName,
    "phone_code": phoneCode,
    "id": id,
    "outlet_name": outletName,
    "ou_name": ouName,
    "submitted_answer_flag": submittedAnswerFlag == null ? [] : List<dynamic>.from(submittedAnswerFlag!.map((x) => x)),
    "acronynms": acronynms,
  };
}

class Link {
  final String? url;
  final String? label;
  final bool? active;

  Link({
    this.url,
    this.label,
    this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
    url: json["url"],
    label: json["label"],
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
    "label": label,
    "active": active,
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
