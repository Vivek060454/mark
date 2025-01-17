import 'dart:convert';
import 'dart:developer';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/utils/app_config.dart';

import '../../../helper/shared_preference.dart';

class HomeService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  HomeService();

  /// get post
  static Future<http.Response> getPostService({int page = 1}) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall
          .get('${AppConfig.getPostUrl}?page=$page', header: headers);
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
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.writeCommentUrl,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("writeCommentService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getCommentList({
    required int postId,
    int page=1
  }) async {
    try {
      var body = {
        "post_id": postId.toString(),
      };
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post('${AppConfig.getCommentUrl}?page=$page',
          body: body, header: headers);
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
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.getPostLikesUrl,
          body: body, header: headers);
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
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.likePostUrl,
          body: body, header: headers);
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
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.disLikePostUrl,
          body: body, header: headers);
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
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.commentLikeUrl,
          body: body, header: headers);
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
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.commentDisLikeUrl,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("commentDisLikePostService error :- $e $st");
      rethrow;
    }
  }
  static Future<http.Response> deleteCommentPost({
    required int commentId,
  }) async {
    try {
      var body = {
        "comment_id": commentId.toString(),
      };
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.deleteCommentUrl,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("commentLikePostService error :- $e $st");
      rethrow;
    }
  }
  static Future<http.Response> createPost({
    required String caption,
    required List<XFile> mediaFiles,
  }) async {
    try {

      final headers = {'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.createPostUrl}'),
      );


      request.headers.addAll(headers);

      for (var i = 0; i < mediaFiles.length; i++) {
        final file = mediaFiles[i];
        final fileName = file.path.split('/').last;

        request.files.add(await http.MultipartFile.fromPath(
          'media${i + 1}',
          file.path,
          filename: fileName,
        ));
      }

      request.fields.addAll({
        'caption': caption ?? '',
        'media_type': '5',
      });

      const timeoutDuration = Duration(seconds: 40);

      final response = await _networkAPICall.sendMultipartRequestWithTimeout(request, timeoutDuration);

      log("submitFormService type: ${response.runtimeType}");
      log("submitFormService status code: ${response.statusCode}");
      log("submitFormService body as string: ${utf8.decode(response.bodyBytes)}");
      return response;
    } catch (e, st) {
      log('createPost error: $e, $st');
      rethrow;
    }
  }


  static Future<String> translateText(String text, String language) async {
    final String apiKey = 'AIzaSyC9XsuYoCx8Otqekagl-RHbmMCwyX2d6c0';
    final url = Uri.parse('https://translation.googleapis.com/language/translate/v2?key=$apiKey');

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        'q': text,
        'target': 'hi',
      }),
    );

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);

      return responseData['data']['translations'][0]['translatedText'];
    } else {
      print(response.body);
      throw Exception('Translation failed');
    }
  }

  static Future<http.Response> getScoreCardService() async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall
          .get(AppConfig.scoreBoardUrl, header: headers);
      return response;
    } catch (e, st) {
      log("getScoreCardService error :- $e $st");
      rethrow;
    }
  }
  static Future<http.Response> getHomeBannerService() async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall
          .get(AppConfig.getHomeImagesUrl, header: headers);
      return response;
    } catch (e, st) {
      log("getHomeBannerService error :- $e $st");
      rethrow;
    }
  }

}
