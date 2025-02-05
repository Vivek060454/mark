// To parse this JSON data, do
//
//     final changeLanguageModel = changeLanguageModelFromJson(jsonString);

import 'dart:convert';

ChangeLanguageModel changeLanguageModelFromJson(String str) => ChangeLanguageModel.fromJson(json.decode(str));

String changeLanguageModelToJson(ChangeLanguageModel data) => json.encode(data.toJson());

class ChangeLanguageModel {
  String? status;
  String? message;
  String? currentLang;
  Translations? translations;

  ChangeLanguageModel({
    this.status,
    this.message,
    this.currentLang,
    this.translations,
  });

  factory ChangeLanguageModel.fromJson(Map<String, dynamic> json) => ChangeLanguageModel(
    status: json["status"],
    message: json["message"],
    currentLang: json["currentLang"],
    translations: json["translations"] == null ? null : Translations.fromJson(json["translations"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "currentLang": currentLang,
    "translations": translations?.toJson(),
  };
}

class Translations {
  String? welcome;
  String? goodbye;
  String? errorOccurred;
  String? success;
  String? failed;
  String? notFound;
  String? unauthorized;
  String? loginSuccess;
  String? loginFailed;
  String? logoutSuccess;
  String? registrationSuccess;
  String? passwordResetLinkSent;
  String? passwordResetSuccess;
  String? orderSavedSuccessfully;
  String? emailOtp;
  String? mobileOtp;
  String? invalidInput;
  String? requiredField;
  String? emailExists;
  String? passwordMismatch;
  String? dataRetrieved;
  String? dataSaved;
  String? dataUpdated;
  String? dataDeleted;
  String? noDataFound;
  String? greeting;
  String? itemsFound;

  Translations({
    this.welcome,
    this.goodbye,
    this.errorOccurred,
    this.success,
    this.failed,
    this.notFound,
    this.unauthorized,
    this.loginSuccess,
    this.loginFailed,
    this.logoutSuccess,
    this.registrationSuccess,
    this.passwordResetLinkSent,
    this.passwordResetSuccess,
    this.orderSavedSuccessfully,
    this.emailOtp,
    this.mobileOtp,
    this.invalidInput,
    this.requiredField,
    this.emailExists,
    this.passwordMismatch,
    this.dataRetrieved,
    this.dataSaved,
    this.dataUpdated,
    this.dataDeleted,
    this.noDataFound,
    this.greeting,
    this.itemsFound,
  });

  factory Translations.fromJson(Map<String, dynamic> json) => Translations(
    welcome: json["welcome"],
    goodbye: json["goodbye"],
    errorOccurred: json["error_occurred"],
    success: json["success"],
    failed: json["failed"],
    notFound: json["not_found"],
    unauthorized: json["unauthorized"],
    loginSuccess: json["login_success"],
    loginFailed: json["login_failed"],
    logoutSuccess: json["logout_success"],
    registrationSuccess: json["registration_success"],
    passwordResetLinkSent: json["password_reset_link_sent"],
    passwordResetSuccess: json["password_reset_success"],
    orderSavedSuccessfully: json["order_saved_successfully"],
    emailOtp: json["email_otp"],
    mobileOtp: json["mobile_otp"],
    invalidInput: json["invalid_input"],
    requiredField: json["required_field"],
    emailExists: json["email_exists"],
    passwordMismatch: json["password_mismatch"],
    dataRetrieved: json["data_retrieved"],
    dataSaved: json["data_saved"],
    dataUpdated: json["data_updated"],
    dataDeleted: json["data_deleted"],
    noDataFound: json["no_data_found"],
    greeting: json["greeting"],
    itemsFound: json["items_found"],
  );

  Map<String, dynamic> toJson() => {
    "welcome": welcome,
    "goodbye": goodbye,
    "error_occurred": errorOccurred,
    "success": success,
    "failed": failed,
    "not_found": notFound,
    "unauthorized": unauthorized,
    "login_success": loginSuccess,
    "login_failed": loginFailed,
    "logout_success": logoutSuccess,
    "registration_success": registrationSuccess,
    "password_reset_link_sent": passwordResetLinkSent,
    "password_reset_success": passwordResetSuccess,
    "order_saved_successfully": orderSavedSuccessfully,
    "email_otp": emailOtp,
    "mobile_otp": mobileOtp,
    "invalid_input": invalidInput,
    "required_field": requiredField,
    "email_exists": emailExists,
    "password_mismatch": passwordMismatch,
    "data_retrieved": dataRetrieved,
    "data_saved": dataSaved,
    "data_updated": dataUpdated,
    "data_deleted": dataDeleted,
    "no_data_found": noDataFound,
    "greeting": greeting,
    "items_found": itemsFound,
  };
}
