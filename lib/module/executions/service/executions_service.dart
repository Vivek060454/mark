import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';

class ExecutionsService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  ExecutionsService();

  /// get gallery data
  static Future<http.Response> getGalleryService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.post(AppConfig.getGalleryDataUrl, header: headers);
      return response;
    } catch (e, st) {
      log("getGalleryService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getOuService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.post(AppConfig.ouUrl, header: headers);
      return response;
    } catch (e, st) {
      log("getOuService error :- $e $st");
      rethrow;
    }
  }
}
