// // To parse this JSON data, do
// //
// //     final loginModel = loginModelFromJson(jsonString);
//
// import 'dart:convert';
//
// LoginModel loginModelFromJson(String str) =>
//     LoginModel.fromJson(json.decode(str));
//
// String loginModelToJson(LoginModel data) => json.encode(data.toJson());
//
// class LoginModel {
//   String? message;
//   String? accessToken;
//   String? tokenType;
//   User? user;
//
//   LoginModel({
//     this.message,
//     this.accessToken,
//     this.tokenType,
//     this.user,
//   });
//
//   factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
//         message: json["message"],
//         accessToken: json["access_token"],
//         tokenType: json["token_type"],
//         user: json["user"] ? null : User.fromJson(json["user"]),
//       );
//
//   Map<String, dynamic> toJson() => {
//         "message": message,
//         "access_token": accessToken,
//         "token_type": tokenType,
//         "user": user?.toJson(),
//       };
// }
//
// class User {
//   int? id;
//   String? name;
//   String? email;
//   dynamic emailVerifiedAt;
//   dynamic userTypeId;
//   dynamic countryId;
//   dynamic state;
//   dynamic city;
//   dynamic createdBy;
//   int? roleId;
//   String? mobileNo;
//   dynamic emailOtp;
//   dynamic mobileOtp;
//   String? lastLoginAt;
//   dynamic createdAt;
//   String? updatedAt;
//
//   User({
//     this.id,
//     this.name,
//     this.email,
//     this.emailVerifiedAt,
//     this.userTypeId,
//     this.countryId,
//     this.state,
//     this.city,
//     this.createdBy,
//     this.roleId,
//     this.mobileNo,
//     this.emailOtp,
//     this.mobileOtp,
//     this.lastLoginAt,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory User.fromJson(Map<String, dynamic> json) => User(
//         id: json["id"],
//         name: json["name"],
//         email: json["email"],
//         emailVerifiedAt: json["email_verified_at"],
//         userTypeId: json["user_type_id"],
//         countryId: json["country_id"],
//         state: json["state"],
//         city: json["city"],
//         createdBy: json["created_by"],
//         roleId: json["role_id"],
//         mobileNo: json["mobile_no"],
//         emailOtp: json["email_otp"],
//         mobileOtp: json["mobile_otp"],
//         lastLoginAt: json["last_login_at"],
//         createdAt: json["created_at"],
//         updatedAt: json["updated_at"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//         "email": email,
//         "email_verified_at": emailVerifiedAt,
//         "user_type_id": userTypeId,
//         "country_id": countryId,
//         "state": state,
//         "city": city,
//         "created_by": createdBy,
//         "role_id": roleId,
//         "mobile_no": mobileNo,
//         "email_otp": emailOtp,
//         "mobile_otp": mobileOtp,
//         "last_login_at": lastLoginAt,
//         "created_at": createdAt,
//         "updated_at": updatedAt,
//       };
// }
// To parse this JSON data, do
//
//     final loginModel = loginModelFromJson(jsonString);

import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  final String? accessToken;
  final String? tokenType;
  final User? user;
  final UserDetails? userDetails;
  final String? status;
  final String? message;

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
    userDetails: json["userDetails"] == null ? null : UserDetails.fromJson(json["userDetails"]),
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
  final int? id;
  final String? name;
  final String? email;
  final dynamic emailVerifiedAt;
  final dynamic userTypeId;
  final int? countryId;
  final dynamic state;
  final dynamic city;
  final dynamic createdBy;
  final int? roleId;
  final String? mobileNo;
  final dynamic emailOtp;
  final int? mobileOtp;
  final DateTime? lastLoginAt;
  final int? isActive;
  final String? language;
  final int? avatarId;
  final dynamic createdAt;
  final DateTime? updatedAt;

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
    this.isActive,
    this.language,
    this.avatarId,
    this.createdAt,
    this.updatedAt,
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
    lastLoginAt: json["last_login_at"] == null ? null : DateTime.parse(json["last_login_at"]),
    isActive: json["is_active"],
    language: json["language"],
    avatarId: json["avatar_id"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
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
    "last_login_at": lastLoginAt?.toIso8601String(),
    "is_active": isActive,
    "language": language,
    "avatar_id": avatarId,
    "created_at": createdAt,
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class UserDetails {
  final int? id;
  final String? name;
  final String? email;
  final dynamic emailVerifiedAt;
  final dynamic userTypeId;
  final int? countryId;
  final dynamic state;
  final dynamic city;
  final dynamic createdBy;
  final int? roleId;
  final String? mobileNo;
  final dynamic emailOtp;
  final int? mobileOtp;
  final DateTime? lastLoginAt;
  final int? isActive;
  final String? language;
  final int? avatarId;
  final dynamic createdAt;
  final DateTime? updatedAt;
  final String? profileImage;
  final String? countryName;
  final String? phoneCode;
  final dynamic ouName;
  final dynamic acronynms;
  final dynamic ouImage;
  final dynamic ouColorCode;

  UserDetails({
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
    this.isActive,
    this.language,
    this.avatarId,
    this.createdAt,
    this.updatedAt,
    this.profileImage,
    this.countryName,
    this.phoneCode,
    this.ouName,
    this.acronynms,
    this.ouImage,
    this.ouColorCode,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) => UserDetails(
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
    lastLoginAt: json["last_login_at"] == null ? null : DateTime.parse(json["last_login_at"]),
    isActive: json["is_active"],
    language: json["language"],
    avatarId: json["avatar_id"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    profileImage: json["profile_image"],
    countryName: json["country_name"],
    phoneCode: json["phone_code"],
    ouName: json["ou_name"],
    acronynms: json["acronynms"],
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
    "mobile_otp": mobileOtp,
    "last_login_at": lastLoginAt?.toIso8601String(),
    "is_active": isActive,
    "language": language,
    "avatar_id": avatarId,
    "created_at": createdAt,
    "updated_at": updatedAt?.toIso8601String(),
    "profile_image": profileImage,
    "country_name": countryName,
    "phone_code": phoneCode,
    "ou_name": ouName,
    "acronynms": acronynms,
    "ou_image": ouImage,
    "ou_color_code": ouColorCode,
  };
}

