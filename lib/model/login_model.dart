// To parse this JSON data, do
//
//     final loginModel = loginModelFromJson(jsonString);

import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  String? message;
  String? accessToken;
  String? tokenType;
  User? user;
  User? userDetails;
  String? status;

  LoginModel({
    this.message,
    this.accessToken,
    this.tokenType,
    this.user,
    this.userDetails,
    this.status,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    message: json["message"],
    accessToken: json["access_token"],
    tokenType: json["token_type"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    userDetails: json["userDetails"] == null ? null : User.fromJson(json["userDetails"]),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "access_token": accessToken,
    "token_type": tokenType,
    "user": user?.toJson(),
    "userDetails": userDetails?.toJson(),
    "status": status,
  };
}

class User {
  int? id;
  String? firstName;
  dynamic middleName;
  dynamic lastName;
  dynamic email;
  dynamic emailVerifiedAt;
  dynamic userTypeId;
  int? countryId;
  String? phoneCode;
  int? ouId;
  dynamic otherOuIds;
  dynamic thirdLevelId;
  dynamic unitId;
  dynamic adminOuId;
  dynamic adminOtp;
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
  int? isOnboarding;
  int? isTccc;
  int? allowPost;
  String? language;
  int? avatarId;
  String? profileImage;
  String? userCode;
  String? createdAt;
  String? updatedAt;
  int? fromRegistration;
  String? languageName;
  String? countryName;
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
    this.phoneCode,
    this.ouId,
    this.otherOuIds,
    this.thirdLevelId,
    this.unitId,
    this.adminOuId,
    this.adminOtp,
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
    this.isOnboarding,
    this.isTccc,
    this.allowPost,
    this.language,
    this.avatarId,
    this.profileImage,
    this.userCode,
    this.createdAt,
    this.updatedAt,
    this.fromRegistration,
    this.languageName,
    this.countryName,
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
    phoneCode: json["phone_code"],
    ouId: json["ou_id"],
    otherOuIds: json["other_ou_ids"],
    thirdLevelId: json["third_level_id"],
    unitId: json["unit_id"],
    adminOuId: json["admin_ou_id"],
    adminOtp: json["admin_otp"],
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
    isOnboarding: json["is_onboarding"],
    isTccc: json["is_tccc"],
    allowPost: json["allow_post"],
    language: json["language"],
    avatarId: json["avatar_id"],
    profileImage: json["profile_image"],
    userCode: json["user_code"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    fromRegistration: json["from_registration"],
    languageName: json["language_name"],
    countryName: json["country_name"],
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
    "phone_code": phoneCode,
    "ou_id": ouId,
    "other_ou_ids": otherOuIds,
    "third_level_id": thirdLevelId,
    "unit_id": unitId,
    "admin_ou_id": adminOuId,
    "admin_otp": adminOtp,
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
    "is_onboarding": isOnboarding,
    "is_tccc": isTccc,
    "allow_post": allowPost,
    "language": language,
    "avatar_id": avatarId,
    "profile_image": profileImage,
    "user_code": userCode,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "from_registration": fromRegistration,
    "language_name": languageName,
    "country_name": countryName,
    "ou_name": ouName,
    "acronynms": acronynms,
    "ou_image": ouImage,
    "ou_color_code": ouColorCode,
  };
}
