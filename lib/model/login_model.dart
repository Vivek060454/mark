// To parse this JSON data, do
//
//     final loginModel = loginModelFromJson(jsonString);

import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  String? accessToken;
  String? tokenType;
  User? user;
  User? userDetails;
  String? status;
  String? message;

  LoginModel({
    this.accessToken,
    this.tokenType,
    this.user,
    this.userDetails,
    this.status,
    this.message,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    accessToken: json["access_token"],
    tokenType: json["token_type"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    userDetails: json["userDetails"] == null ? null : User.fromJson(json["userDetails"]),
    status: json["status"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "access_token": accessToken,
    "token_type": tokenType,
    "user": user?.toJson(),
    "userDetails": userDetails?.toJson(),
    "status": status,
    "message": message,
  };
}

class User {
  int? id;
  String? firstName;
  String? middleName;
  String? lastName;
  String? email;
  dynamic emailVerifiedAt;
  dynamic userTypeId;
  int? countryId;
  int? ouId;
  dynamic otherOuIds;
  int? thirdLevelId;
  int? unitId;
  dynamic designation;
  dynamic function;
  String? state;
  String? city;
  int? createdBy;
  int? roleId;
  String? mobileNo;
  dynamic emailOtp;
  dynamic mobileOtp;
  String? lastLoginAt;
  int? isActive;
  String? language;
  int? avatarId;
  String? profileImage;
  dynamic userCode;
  String? createdAt;
  String? updatedAt;
  String? roleName;
  String? name;
  String? countryName;
  String? phoneCode;
  String? ouName;
  String? acronynms;
  String? ouImage;
  dynamic ouColorCode;

  User({
    this.id,
    this.firstName,
    this.middleName,
    this.lastName,
    this.email,
    this.emailVerifiedAt,
    this.userTypeId,
    this.countryId,
    this.ouId,
    this.otherOuIds,
    this.thirdLevelId,
    this.unitId,
    this.designation,
    this.function,
    this.state,
    this.city,
    this.createdBy,
    this.roleId,
    this.mobileNo,
    this.emailOtp,
    this.mobileOtp,
    this.lastLoginAt,
    this.isActive,
    this.language,
    this.avatarId,
    this.profileImage,
    this.userCode,
    this.createdAt,
    this.updatedAt,
    this.roleName,
    this.name,
    this.countryName,
    this.phoneCode,
    this.ouName,
    this.acronynms,
    this.ouImage,
    this.ouColorCode,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    firstName: json["first_name"],
    middleName: json["middle_name"],
    lastName: json["last_name"],
    email: json["email"],
    emailVerifiedAt: json["email_verified_at"],
    userTypeId: json["user_type_id"],
    countryId: json["country_id"],
    ouId: json["ou_id"],
    otherOuIds: json["other_ou_ids"],
    thirdLevelId: json["third_level_id"],
    unitId: json["unit_id"],
    designation: json["designation"],
    function: json["function"],
    state: json["state"],
    city: json["city"],
    createdBy: json["created_by"],
    roleId: json["role_id"],
    mobileNo: json["mobile_no"],
    emailOtp: json["email_otp"],
    mobileOtp: json["mobile_otp"],
    lastLoginAt: json["last_login_at"],
    isActive: json["is_active"],
    language: json["language"],
    avatarId: json["avatar_id"],
    profileImage: json["profile_image"],
    userCode: json["user_code"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    roleName: json["role_name"],
    name: json["name"],
    countryName: json["country_name"],
    phoneCode: json["phone_code"],
    ouName: json["ou_name"],
    acronynms: json["acronynms"],
    ouImage: json["ou_image"],
    ouColorCode: json["ou_color_code"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "middle_name": middleName,
    "last_name": lastName,
    "email": email,
    "email_verified_at": emailVerifiedAt,
    "user_type_id": userTypeId,
    "country_id": countryId,
    "ou_id": ouId,
    "other_ou_ids": otherOuIds,
    "third_level_id": thirdLevelId,
    "unit_id": unitId,
    "designation": designation,
    "function": function,
    "state": state,
    "city": city,
    "created_by": createdBy,
    "role_id": roleId,
    "mobile_no": mobileNo,
    "email_otp": emailOtp,
    "mobile_otp": mobileOtp,
    "last_login_at": lastLoginAt,
    "is_active": isActive,
    "language": language,
    "avatar_id": avatarId,
    "profile_image": profileImage,
    "user_code": userCode,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "role_name": roleName,
    "name": name,
    "country_name": countryName,
    "phone_code": phoneCode,
    "ou_name": ouName,
    "acronynms": acronynms,
    "ou_image": ouImage,
    "ou_color_code": ouColorCode,
  };
}
