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

      final response = await _networkAPICall.post('${AppConfig.getPostLikesUrl}?page=$page',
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
      log('khj${mediaFiles[0].path }');
      var headers = {
        'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiNjQ2YjkxMWU0MmFlNGE1ZDQyM2JmZjYxOTE1N2ExZTBjYThhMmE0ZDI4Y2JmMzNhNDFmOGU2NWRlNDZkYWUyOWM1MjkyZDRkNGU5YThjZDQiLCJpYXQiOjE3MzY1MDYxNjcuMzUwMjU2LCJuYmYiOjE3MzY1MDYxNjcuMzUwMjYsImV4cCI6MTc2ODA0MjE2Ny4zNDI0MDYsInN1YiI6IjEiLCJzY29wZXMiOltdfQ.p9Sp3otNsJo2VbpkvBTLdkf4PZIiV8kTWu2ITulWNju5UHcP04rSG31qvnCiZmO_jF-hv4Y-UpuHQFU8pYGm1CeRWrIaoVoRjDvS32oZSSLTPujT2diG4Rd_U_AjM1WHcO5j7GMVIheK3joGwWercYBB3qV-9dBo0mRw266S9HtVhnlnH0za8AjNKwyO40_ooFkWN3K5K27YiTb7zi3e9pUZbk_NkcH-BQwE36mOxIAD-g-4xPV6DwngZoe9QzOtU4XHCPzs9XN38z4ejVQmPV1jNEcF0zTJNbsAKcIjq6wrq8kYrg6_nhYlcuo6XS6ZdqaZYrGAblh1xfklBNcZmbVbIhLiAAYh1IyRYmbx4HztBnIIt7u71DSBrYrpIulIGqXa2dOBd1if9Jm90x4UHlhJ1YtTGJZv8mSXrJ6RqHn9P93DuvxuOsm6UtJt6hCcFDeZUBYctYKsraX7mibq-PUoGqoBsGrWn41jbcoEosesyyvqf8KohSp-tXvnNz7RzivwHrXgXDs3EFVjFg6jri4xcFHKv9-1ptptIld6sDdJd0EP6_LT3XLdCNDMvk1bjPMjcOpnPCetQhzL5aJD5K2NH1_KEZgBbobF1cweTDa2ugahMql1oG3TPB-ssckTwU5vHTfzcl0H7iK2kwHopUYDhV1E2Foi-Vn1Ob7QZWU'
      };

      var request = http.MultipartRequest(
          'POST', Uri.parse('http://ec2-13-203-98-160.ap-south-1.compute.amazonaws.com/backend/public/api/createPost')
      );

      // Determine media type
      int mediaType = 1; // Default to 1 (caption)

      if (mediaFiles.isEmpty) {
        mediaType = 1; // Only caption
      } else if (mediaFiles.length == 1 && mediaFiles[0].path.endsWith('.jpg')) {
        mediaType = 2; // Only image
      } else if (mediaFiles.length == 1 && mediaFiles[0].path.endsWith('.mp4')) {
        mediaType = 3; // Only video
      } else if (mediaFiles.length == 1 && mediaFiles[0].path.endsWith('.pdf')) {
        mediaType = 4; // Only file
      } else {
        mediaType = 5; // Multiple files, images, or videos
      }

      request.fields.addAll({
        'caption': caption,
        'media_type': mediaType.toString(),
      });

      if (mediaFiles.isEmpty) {
        request.fields['media'] = ''; // No media
      } else {
        if (mediaFiles.length == 1) {
          request.files.add(await http.MultipartFile.fromPath('media', mediaFiles[0].path));
        } else {
          for (var file in mediaFiles) {
            request.files.add(await http.MultipartFile.fromPath('media[]', file.path));
          }
        }
      }

      request.headers.addAll(headers);

      // Send the request
      final http.StreamedResponse response = await request.send();

      // Check response
      if (response.statusCode == 200) {
        return http.Response.fromStream(response);
      } else {
        return http.Response(response.reasonPhrase ?? 'Unknown Error', response.statusCode);
      }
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
        'target': AppSharedPreference.getLanguageCode ,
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
