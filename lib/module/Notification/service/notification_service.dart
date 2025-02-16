import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/utils/app_config.dart';

import '../../../helper/shared_preference.dart';

class NotificationService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  NotificationService();

  /// get notification
  static Future<http.Response> getNotificationService(String readValue,{required int page}) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };
      String url = '${AppConfig.getNotificationUrl}?page=$page';

      if (readValue.toLowerCase() == 'read') {
        url += '&is_read=1';
      } else if (readValue.toLowerCase() == 'unread') {
        url += '&is_read=0';
      }
      final response = await _networkAPICall.get(url,
    header: headers);
      return response;
    } catch (e, st) {
      log("getNotificationService error :- $e $st");
      rethrow;
    }
  }


  static Future<http.Response> readNotification({
    required int id,
  }) async {
    try {
      var body = {
        "id": id.toString(),
      };
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.readUrl,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("readNotification error :- $e $st");
      rethrow;
    }
  }
}
