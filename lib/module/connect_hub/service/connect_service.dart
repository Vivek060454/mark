import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';

class ConnectService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  ConnectService();

  static Future<http.Response> getConnectHubTypeService() async {
    try {

      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get(AppConfig.connectTypeUrl, header: headers,);
      log("getConnectHubTypeService response :- $response ");

      return response;
    } catch (e, st) {
      log("getConnectHubTypeService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getConnectList({
    required int type,
    required int page,
    String? query,
  }) async {
    try {

      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.get('${AppConfig.connectHubUrl}?page=$page&connect_hub_type_id=$type&search=$query',
      header: headers);
      return response;
    } catch (e, st) {
      log("getConnectList error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getConnectHubDetailService(int id) async {
    try {
      final body = {"connect_hub_id": id.toString()};
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.getConnectHubDetailUrl,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("getConnectHubDetailService error :- $e $st");
      rethrow;
    }
  }
}
