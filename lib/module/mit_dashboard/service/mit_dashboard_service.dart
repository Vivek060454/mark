
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';

class MitBoardService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  MitBoardService();

  static Future<http.Response> getOuService() async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };
      final response = await _networkAPICall.get(AppConfig.ouDashboardUrl,
      header: headers);
      log('response ${response.body}');
      return response;
    } catch (e, st) {
      log("getOuService error :- $e $st");
      rethrow;
    }
  }
  static Future<http.Response> getCountryService(int?id) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };
      final response = await _networkAPICall.get(
          '${AppConfig.getDataByCountryUrl}?ou_id=$id',
          header: headers);
      log('response ${response.body}');
      return response;
    } catch (e, st) {
      log("getCountryService error :- $e $st");
      rethrow;
    }
  }
    static Future<http.Response> getThirdLevelService(int?id) async {
      try {
        final headers = {
          'Accept': 'application/json',
          'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
        };
        final response = await _networkAPICall.get('${AppConfig.getDataByThirdLevelUrl}?ou_id=$id',
            header: headers);
        log('response ${response.body}');
        return response;
      } catch (e, st) {
        log("getThirdLevelService error :- $e $st");
        rethrow;
      }
  }
  static Future<http.Response> getFourthLevelService(int?id) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };
      final response = await _networkAPICall.get('${AppConfig.getDataByUnitUrl}?ou_id=$id',
          header: headers);
      log('response ${response.body}');
      return response;
    } catch (e, st) {
      log("getFourthLevelService error :- $e $st");
      rethrow;
    }
  }


}
