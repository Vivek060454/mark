import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';

class SelectLanguageAndAvatarService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  SelectLanguageAndAvatarService();

  /// get avatar data
  static Future<http.Response> selectAvatarService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get(AppConfig.getAvatarsUrl, header: headers);
      return response;
    } catch (e, st) {
      log("selectAvatarService error :- $e $st");
      rethrow;
    }
  }

  /// set user avatar
  static Future<http.Response> setUserAvatarService({
    required String avatarId,
  }) async {
    final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

    try {
      var body = {
        "avatar_id": avatarId,
      };

      final response = await _networkAPICall.post(AppConfig.setUserAvatarsUrl, body: body, header: headers);
      return response;
    } catch (e, st) {
      log("setUserAvatarService error :- $e $st");
      rethrow;
    }
  }
}
