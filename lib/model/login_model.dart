// To parse this JSON data, do
//
//     final loginModel = loginModelFromJson(jsonString);

import 'dart:convert';

LoginModel loginModelFromJson(String str) =>
    LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  String? message;
  String? accessToken;
  String? tokenType;
  User? user;

  LoginModel({
    this.message,
    this.accessToken,
    this.tokenType,
    this.user,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        message: json["message"],
        accessToken: json["access_token"],
        tokenType: json["token_type"],
        user: json["user"] ? null : User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "access_token": accessToken,
        "token_type": tokenType,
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
      };
}
