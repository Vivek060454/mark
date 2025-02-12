// To parse this JSON data, do
//
//     final ouModel = ouModelFromJson(jsonString);

import 'dart:convert';

OuModel ouModelFromJson(String str) => OuModel.fromJson(json.decode(str));

String ouModelToJson(OuModel data) => json.encode(data.toJson());

class OuModel {
  String? status;
  List<OuList>? data;
  User1? user;

  OuModel({
    this.status,
    this.data,
    this.user,
  });

  OuModel copyWith({
    String? status,
    List<OuList>? data,
    User1? user,
  }) =>
      OuModel(
        status: status ?? this.status,
        data: data ?? this.data,
        user: user ?? this.user,
      );

  factory OuModel.fromJson(Map<String, dynamic> json) => OuModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<OuList>.from(json["data"]!.map((x) => OuList.fromJson(x))),
    user: json["user"] == null ? null : User1.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "user": user?.toJson(),
  };
}

class OuList {
  int? id;
  String? name;
  String? acronyms;
  int? createdBy;
  String? image;
  dynamic colorCode;
  int? isActive;
  dynamic createdAt;
  DateTime? updatedAt;

  OuList({
    this.id,
    this.name,
    this.acronyms,
    this.createdBy,
    this.image,
    this.colorCode,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  OuList copyWith({
    int? id,
    String? name,
    String? acronynms,
    int? createdBy,
    String? image,
    dynamic colorCode,
    int? isActive,
    dynamic createdAt,
    DateTime? updatedAt,
  }) =>
      OuList(
        id: id ?? this.id,
        name: name ?? this.name,
        acronyms: acronynms ?? this.acronyms,
        createdBy: createdBy ?? this.createdBy,
        image: image ?? this.image,
        colorCode: colorCode ?? this.colorCode,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory OuList.fromJson(Map<String, dynamic> json) => OuList(
    id: json["id"],
    name: json["name"],
    acronyms: json["acronynms"],
    createdBy: json["created_by"],
    image: json["image"],
    colorCode: json["color_code"],
    isActive: json["is_active"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "acronynms": acronyms,
    "created_by": createdBy,
    "image": image,
    "color_code": colorCode,
    "is_active": isActive,
    "created_at": createdAt,
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class User1 {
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
  DateTime? lastLoginAt;
  int? isActive;
  String? language;
  int? avatarId;
  dynamic profileImage;
  dynamic userCode;
  DateTime? createdAt;
  DateTime? updatedAt;

  User1({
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
    this.language,
    this.avatarId,
    this.profileImage,
    this.userCode,
    this.createdAt,
    this.updatedAt,
  });

  User1 copyWith({
    int? id,
    String? firstName,
    String? middleName,
    String? lastName,
    String? email,
    dynamic emailVerifiedAt,
    dynamic userTypeId,
    int? countryId,
    int? ouId,
    dynamic otherOuIds,
    int? thirdLevelId,
    int? unitId,
    dynamic adminOuId,
    dynamic adminOtp,
    dynamic designation,
    dynamic function,
    String? state,
    String? city,
    int? createdBy,
    int? roleId,
    String? mobileNo,
    dynamic emailOtp,
    dynamic mobileOtp,
    DateTime? lastLoginAt,
    int? isActive,
    String? language,
    int? avatarId,
    dynamic profileImage,
    dynamic userCode,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      User1(
        id: id ?? this.id,
        firstName: firstName ?? this.firstName,
        middleName: middleName ?? this.middleName,
        lastName: lastName ?? this.lastName,
        email: email ?? this.email,
        emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
        userTypeId: userTypeId ?? this.userTypeId,
        countryId: countryId ?? this.countryId,
        ouId: ouId ?? this.ouId,
        otherOuIds: otherOuIds ?? this.otherOuIds,
        thirdLevelId: thirdLevelId ?? this.thirdLevelId,
        unitId: unitId ?? this.unitId,
        adminOuId: adminOuId ?? this.adminOuId,
        adminOtp: adminOtp ?? this.adminOtp,
        designation: designation ?? this.designation,
        function: function ?? this.function,
        state: state ?? this.state,
        city: city ?? this.city,
        createdBy: createdBy ?? this.createdBy,
        roleId: roleId ?? this.roleId,
        mobileNo: mobileNo ?? this.mobileNo,
        emailOtp: emailOtp ?? this.emailOtp,
        mobileOtp: mobileOtp ?? this.mobileOtp,
        lastLoginAt: lastLoginAt ?? this.lastLoginAt,
        isActive: isActive ?? this.isActive,
        language: language ?? this.language,
        avatarId: avatarId ?? this.avatarId,
        profileImage: profileImage ?? this.profileImage,
        userCode: userCode ?? this.userCode,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory User1.fromJson(Map<String, dynamic> json) => User1(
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
    lastLoginAt: json["last_login_at"] == null ? null : DateTime.parse(json["last_login_at"]),
    isActive: json["is_active"],
    language: json["language"],
    avatarId: json["avatar_id"],
    profileImage: json["profile_image"],
    userCode: json["user_code"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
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
    "last_login_at": lastLoginAt?.toIso8601String(),
    "is_active": isActive,
    "language": language,
    "avatar_id": avatarId,
    "profile_image": profileImage,
    "user_code": userCode,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
