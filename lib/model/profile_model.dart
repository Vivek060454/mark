// To parse this JSON data, do
//
//     final profileModel = profileModelFromJson(jsonString);

import 'dart:convert';

ProfileModel profileModelFromJson(String str) => ProfileModel.fromJson(json.decode(str));

String profileModelToJson(ProfileModel data) => json.encode(data.toJson());

class ProfileModel {
  String? status;
  String? message;
  User? user;

  ProfileModel({
    this.status,
    this.message,
    this.user,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    status: json["status"],
    message: json["message"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "user": user?.toJson(),
  };
}

class User {
  int? id;
  String? name;
  String? email;
  dynamic emailVerifiedAt;
  dynamic userTypeId;
  dynamic countryId;
  dynamic state;
  dynamic city;
  dynamic createdBy;
  int? roleId;
  String? mobileNo;
  dynamic emailOtp;
  dynamic mobileOtp;
  String? lastLoginAt;
  dynamic createdAt;
  String? updatedAt;
  String? profileImage;

  User({
    this.id,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.userTypeId,
    this.countryId,
    this.state,
    this.city,
    this.createdBy,
    this.roleId,
    this.mobileNo,
    this.emailOtp,
    this.mobileOtp,
    this.lastLoginAt,
    this.createdAt,
    this.updatedAt,
    this.profileImage,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    emailVerifiedAt: json["email_verified_at"],
    userTypeId: json["user_type_id"],
    countryId: json["country_id"],
    state: json["state"],
    city: json["city"],
    createdBy: json["created_by"],
    roleId: json["role_id"],
    mobileNo: json["mobile_no"],
    emailOtp: json["email_otp"],
    mobileOtp: json["mobile_otp"],
    lastLoginAt: json["last_login_at"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    profileImage: json["profile_image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "email_verified_at": emailVerifiedAt,
    "user_type_id": userTypeId,
    "country_id": countryId,
    "state": state,
    "city": city,
    "created_by": createdBy,
    "role_id": roleId,
    "mobile_no": mobileNo,
    "email_otp": emailOtp,
    "mobile_otp": mobileOtp,
    "last_login_at": lastLoginAt,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "profile_image": profileImage,
  };
}
