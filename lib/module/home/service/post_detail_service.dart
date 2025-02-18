import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/utils/app_config.dart';

import '../../../helper/shared_preference.dart';

class PostDetailService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  PostDetailService();

  /// get post detail
  static Future<http.Response> getPostDetailService(int postId) async {
    try {
      final body = {"post_id": postId.toString()};
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.getPostDetailUrl,
          body: body, header: headers);
      log(response.body);
      return response;
    } catch (e, st) {
      log("getPostService error :- $e $st");
      rethrow;
    }
  }
}
