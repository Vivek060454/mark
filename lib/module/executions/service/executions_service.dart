import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';
import 'package:mark_app/utils/strings_utils.dart';

class ExecutionsService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  ExecutionsService();

  /// get gallery data
  static Future<http.Response> getGalleryService({
    int? ou,
    int? hashtag,
    int? hashtagDays,
    String? query,
    int page = 1,
    String? type,
  // Add a day parameter
  }) async {
    try {
      var body = <String, dynamic>{};

      // if (ou != 0) {
        body["ou_id"] = ou.toString();
      // }



      if (query!.isNotEmpty) {
        body["search"] = query;
      }
      if (type == AppString().hashtag && hashtag != null) {
        body["hashtag_id"] = hashtag.toString();
      } else if (type == AppString().days && hashtag != null) {
        body["day"] = hashtagDays.toString();
      }

      log('$body');
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(
          '${AppConfig.getGalleryDataUrl}?page=$page',
          header: headers,
          body: body
      );
      log("getGalleryService response :- $response ");

      return response;
    } catch (e, st) {
      log("getGalleryService error :- $e $st");
      rethrow;
    }
  }






  static Future<http.Response> getHashTagService(int ou) async {
    try {

      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get('${AppConfig.hashtagUrl}?ou_id=$ou', header: headers);
      log("getHashTagService response :- $response ");

      return response;
    } catch (e, st) {

      log("getHashTagService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getOuService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get(AppConfig.ouUrl, header: headers);
      return response;
    } catch (e, st) {
      log("getOuService error :- $e $st");
      rethrow;
    }
  }
}
