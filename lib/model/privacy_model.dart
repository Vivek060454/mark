// To parse this JSON data, do
//
//     final privacyModel = privacyModelFromJson(jsonString);

import 'dart:convert';

PrivacyModel privacyModelFromJson(String str) => PrivacyModel.fromJson(json.decode(str));

String privacyModelToJson(PrivacyModel data) => json.encode(data.toJson());

class PrivacyModel {
  String? status;
  String? termsAndConditions;
  String? policyAndPrivacy;

  PrivacyModel({
    this.status,
    this.termsAndConditions,
    this.policyAndPrivacy,
  });

  PrivacyModel copyWith({
    String? status,
    String? termsAndConditions,
    String? policyAndPrivacy,
  }) =>
      PrivacyModel(
        status: status ?? this.status,
        termsAndConditions: termsAndConditions ?? this.termsAndConditions,
        policyAndPrivacy: policyAndPrivacy ?? this.policyAndPrivacy,
      );

  factory PrivacyModel.fromJson(Map<String, dynamic> json) => PrivacyModel(
    status: json["status"],
    termsAndConditions: json["termsAndConditions"],
    policyAndPrivacy: json["policyAndPrivacy"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "termsAndConditions": termsAndConditions,
    "policyAndPrivacy": policyAndPrivacy,
  };
}
