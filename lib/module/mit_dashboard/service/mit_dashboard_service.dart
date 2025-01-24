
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


}
