import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';

class ProfileService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  ProfileService();

  /// get user profile
  static Future<http.Response> getUserProfileService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get(AppConfig.userProfileUrl, header: headers);
      return response;
    } catch (e, st) {
      log("getUserProfileService error :- $e $st");
      rethrow;
    }

  }
  /// log out
  static Future<http.Response> logOutService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get(AppConfig.logoutUrl, header: headers);
      return response;
    } catch (e, st) {
      log("logOutService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> policyService() async {
    try {
      // final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get(AppConfig.getTNCdataUrl);
      log("policyService response::::: ${response.body.toString()}");

      return response;
    } catch (e, st) {
      log("policyService error :- $e $st");
      rethrow;
    }
  }

}
