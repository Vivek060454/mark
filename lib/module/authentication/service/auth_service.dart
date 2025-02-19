import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/utils/app_config.dart';

class AuthenticationService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  AuthenticationService();

  /// get otp
  static Future<http.Response> getOtpService({
    required String loginId,
    required bool emailOrNot,
    required bool whatsappFlag,
    required String? phoneCode
  }) async {
    try {
      var body;
      if (emailOrNot) {
        body = {
          "email": loginId,
          "whatsapp_flag":whatsappFlag==true?"1":"0"
        };
      } else {
        body = {
          "mobile_no": loginId,
          "Phone_code":phoneCode,
          "whatsapp_flag":whatsappFlag==true?"1":"0"
        };
      }
      final response = await _networkAPICall.post(AppConfig.getOtpUrl, body: body);
      return response;
    } catch (e, st) {
      log("getOtpService error :- $e $st");
      rethrow;
    }
  }

  /// verify otp
  static Future<http.Response> verifyOtpService({
    required String loginId,
    required String otp,
    required String fcmToken,
    required String device,
    required bool emailOrNot,
  }) async {
    try {
      var body;
      if (emailOrNot) {
        body = {
          "email": loginId,
          "otp": otp,
          'fcm_token':fcmToken,
          'deviceId':device
        };
      } else {
        body = {
          "mobile_no": loginId,
          "otp": otp,
          'fcm_token':fcmToken,
          'deviceId':device
        };
      }
      final response = await _networkAPICall.post(AppConfig.verifyOtpUrl, body: body);
      return response;
    } catch (e, st) {
      log("verifyOtpService error :- $e $st");
      rethrow;
    }
  }
}
