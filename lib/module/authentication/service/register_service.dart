import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/utils/app_config.dart';

import '../../../helper/shared_preference.dart';

class RegisterService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  RegisterService();

  /// get ou
  static Future<http.Response> getOuService() async {
    try {
      final headers = {
        'Accept': 'application/json',
      };

      final response =
      await _networkAPICall.get(AppConfig.ouUrlList, header: headers);
      log("log OU ${response.body}");
      return response;
    } catch (e, st) {
      log("getOuService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getCountryService(int id) async {
    try {

      final body={
        // 'ou_id':id.toString()
      };
      final headers = {
        'Accept': 'application/json',
      };

      final response =
      await _networkAPICall.post(AppConfig.getCountriesByOU, header: headers,body: body);
      log("getCountryService ${response.body}");
      return response;
    } catch (e, st) {
      log("getCountryService error :- $e $st");
      rethrow;
    }
  }


  static Future<http.Response> getOtpService(String email) async {
    try {

      final body={
        'email':email,
      };
      final headers = {
        'Accept': 'application/json',
      };

      final response =
      await _networkAPICall.post(AppConfig.getEmailOtp, header: headers,body: body);
      log("getOtpService ${response.body}");
      return response;
    } catch (e, st) {
      log("getOtpService error :- $e $st");
      rethrow;
    }
  }


  static Future<http.Response> verifyOtpService(String email,String otp) async {
    try {

      final body={
        'email':email,
        'otp':otp
      };
      final headers = {
        'Accept': 'application/json',
      };

      final response =
      await _networkAPICall.post(AppConfig.verifyEmail, header: headers,body: body);
      log("verifyOtpService ${response.body}");
      return response;
    } catch (e, st) {
      log("verifyOtpService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> registeredService(
      String firstName,String lastname,String? phoneCode,String? mobile,int roleId,int countryId,String email) async {
    try {

      final body={
        'first_name':firstName,
        'last_name':lastname,
        'email':email,
        'mobile_no':mobile.toString(),
        'phone_code':phoneCode.toString(),
        'role_id':roleId.toString(),
        'country_id':countryId.toString(),

      };
      final headers = {
        'Accept': 'application/json',
      };

      final response =
      await _networkAPICall.post(AppConfig.registered, header: headers,body: body);
      log("getOtpService ${response.body}");
      return response;
    } catch (e, st) {
      log("getOtpService error :- $e $st");
      rethrow;
    }
  }
}
