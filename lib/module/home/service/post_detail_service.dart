import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/utils/app_config.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../helper/shared_preference.dart';

class PostDetailService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  PostDetailService();

  /// get post detail
  static Future<http.Response> getPostService(int postId) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall
          .get('${AppConfig.getPostUrl}?page=$postId', header: headers);
      return response;
    } catch (e, st) {
      log("getPostService error :- $e $st");
      rethrow;
    }
  }



}