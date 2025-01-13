import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/utils/app_config.dart';

import '../../../helper/shared_preference.dart';

class HomeService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  HomeService();

  /// get post
  static Future<http.Response> getPostService({int page=1}) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response =
          await _networkAPICall.get('${AppConfig.getPostUrl}?page=$page', header: headers);
      return response;
    } catch (e, st) {
      log("getPostService error :- $e $st");
      rethrow;
    }
  }

  ///write commnets
  static Future<http.Response> writeComment({
    required String text,
    required int postId,
  }) async {
    try {
      var body = {
        "text": text,
        "post_id": postId.toString(),
        "is_tccc": '0',
      };
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response =
          await _networkAPICall.post(AppConfig.writeCommentUrl, body: body,header: headers);
      return response;
    } catch (e, st) {
      log("writeCommentService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getCommentList({
    required int postId,
  }) async {
    try {
      var body = {
        "post_id": postId.toString(),
      };
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response =
      await _networkAPICall.post(AppConfig.getCommentUrl, body: body,header: headers);
      return response;
    } catch (e, st) {
      log("getCommentListService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getLikeList({
    required int postId,
  }) async {
    try {
      var body = {
        "post_id": postId.toString(),
      };
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response =
      await _networkAPICall.post(AppConfig.getPostLikesUrl, body: body,header: headers);
      return response;
    } catch (e, st) {
      log("getLikeListService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> likePost({
    required int postId,
  }) async {
    try {
      var body = {
        "post_id": postId.toString(),
      };
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response =
      await _networkAPICall.post(AppConfig.likePostUrl, body: body,header: headers);
      return response;
    } catch (e, st) {
      log("likePostService error :- $e $st");
      rethrow;
    }
  }
  static Future<http.Response> disLikePost({
    required int postId,
  }) async {
    try {
      var body = {
        "post_id": postId.toString(),
      };
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response =
      await _networkAPICall.post(AppConfig.disLikePostUrl, body: body,header: headers);
      return response;
    } catch (e, st) {
      log("disLikePostService error :- $e $st");
      rethrow;
    }
  }


  static Future<http.Response> commentLikePost({
    required int commentId,
  }) async {
    try {
      var body = {
        "comment_id": commentId.toString(),
      };
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response =
      await _networkAPICall.post(AppConfig.commentLikeUrl, body: body,header: headers);
      return response;
    } catch (e, st) {
      log("commentLikePostService error :- $e $st");
      rethrow;
    }
  }
  static Future<http.Response> commentDisLikePost({
    required int commentId,
  }) async {
    try {
      var body = {
        "comment_id": commentId.toString(),
      };
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response =
      await _networkAPICall.post(AppConfig.commentDisLikeUrl, body: body,header: headers);
      return response;
    } catch (e, st) {
      log("commentDisLikePostService error :- $e $st");
      rethrow;
    }
  }

}
