// To parse this JSON data, do
//
//     final profileModel = profileModelFromJson(jsonString);

import 'dart:convert';

ProfileModel profileModelFromJson(String str) =>
    ProfileModel.fromJson(json.decode(str));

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
  int? countryId;
  dynamic state;
  dynamic city;
  dynamic createdBy;
  int? roleId;
  String? mobileNo;
  dynamic emailOtp;
  int? mobileOtp;
  String? lastLoginAt;
  int? isActive;
  String? language;
  String? languageName;
  int? avatarId;
  dynamic createdAt;
  String? updatedAt;
  String? profileImage;
  String? countryName;
  String? phoneCode;
  String? ouName;
  String? acronynms;
  int? allowPost;
  int? allowOuChange;

  dynamic ouImage;
  dynamic ouColorCode;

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
    this.languageName,
    this.mobileOtp,
    this.lastLoginAt,
    this.isActive,
    this.language,
    this.avatarId,
    this.createdAt,
    this.updatedAt,
    this.allowPost,
    this.profileImage,
    this.countryName,
    this.phoneCode,
    this.ouName,
    this.acronynms,
    this.ouImage,
    this.allowOuChange,
    this.ouColorCode,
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
        languageName: json["language_name"],
        roleId: json["role_id"],
        mobileNo: json["mobile_no"],
        emailOtp: json["email_otp"],
        mobileOtp: json["mobile_otp"],
        lastLoginAt: json["last_login_at"],
        isActive: json["is_active"],
        language: json["language"],
        avatarId: json["avatar_id"],
        createdAt: json["created_at"],
        allowPost: json["allow_post"],
        updatedAt: json["updated_at"],
        profileImage: json["profile_image"],
        countryName: json["country_name"],
        phoneCode: json["phone_code"],
        ouName: json["ou_name"],
        acronynms: json["acronynms"],
        allowOuChange: json["allow_ou_change"],
        ouImage: json["ou_image"],
        ouColorCode: json["ou_color_code"],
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
        "language_name": languageName,
        "mobile_otp": mobileOtp,
        "last_login_at": lastLoginAt,
        "is_active": isActive,
        "language": language,
        "avatar_id": avatarId,
        "allow_post": allowPost,
    "allow_ou_change":allowOuChange,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "profile_image": profileImage,
        "country_name": countryName,
        "phone_code": phoneCode,
        "ou_name": ouName,
        "acronynms": acronynms,
        "ou_image": ouImage,
        "ou_color_code": ouColorCode,
      };
}
