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

  static Future<http.Response> getCommentList(
      {required int postId, int page = 1}) async {
    try {
      var body = {
        "post_id": postId.toString(),
      };
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(
          '${AppConfig.getCommentUrl}?page=$page',
          body: body,
          header: headers);
      return response;
    } catch (e, st) {
      log("getCommentListService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getLikeList(
      {required int postId, int page = 1}) async {
    try {
      var body = {
        "post_id": postId.toString(),
      };
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(
          '${AppConfig.getPostLikesUrl}?page=$page',
          body: body,
          header: headers);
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

  static Future<http.Response> sharePost({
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

      final response = await _networkAPICall.post(AppConfig.sharePostUrl,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("sharePost error :- $e $st");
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
      log('//////media${mediaFiles.length}');

      var headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.createPostUrl}'),
      );
      log('${AppConfig.BASE_URL}${AppConfig.createPostUrl}');
      int mediaType = 1;

      // Determine media type based on file type and other factors
      if (mediaFiles.isEmpty) {
        mediaType = 1;
      } else if (mediaFiles.length == 1) {
        if (caption.isNotEmpty) {
          mediaType = 5;
        } else if (mediaFiles[0].path.endsWith('.jpg') ||
            mediaFiles[0].path.endsWith('.jpeg') ||
            mediaFiles[0].path.endsWith('.png') ||
            mediaFiles[0].path.endsWith('.svg')) {
          mediaType = 2;
        } else if (mediaFiles[0].path.endsWith('.mp4') ||
            mediaFiles[0].path.endsWith('.mkv') ||
            mediaFiles[0].path.endsWith('.webm') ||
            mediaFiles[0].path.endsWith('.mov')) {
          mediaType = 3;
        } else if (mediaFiles[0].path.endsWith('.pdf')) {
          mediaType = 4;
        }
      } else {
        mediaType = 5;
      }

      // Add fields to request
      request.fields.addAll({
        'caption': caption,
        'media_type': mediaType.toString(),
      });

      log('Media////: ${mediaFiles.isNotEmpty
          ? mediaFiles[0].path
          : 'No media'}, Media Type:${mediaFiles.length} $mediaType');

      // Add media files to request
      if (mediaFiles.isNotEmpty) {
        if (mediaFiles.length == 1) {
          if (caption.isNotEmpty) {
            request.files.add(await http.MultipartFile.fromPath(
                'media[]', mediaFiles[0].path));
          } else {
            request.files.add(
                await http.MultipartFile.fromPath('media', mediaFiles[0].path));
          }
        } else {
          for (var file in mediaFiles) {
            request.files.add(
                await http.MultipartFile.fromPath('media[]', file.path));
          }
        }
      }

      // Log the request details for debugging
      log('Request fields: ${request.fields}');
      log('Request files: ${request.files}');

      // Add headers to request
      request.headers.addAll(headers);

      // Send the request
      final http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        return http.Response.fromStream(response);
      } else {
        return http.Response(
            response.reasonPhrase ?? 'Unknown Error', response.statusCode);
      }
    } catch (e, st) {
      log('createPost error: $e, $st');
      rethrow;
    }
  }

  static Future<http.Response> editPost({
    required int postId,
    required String caption,
    required List<XFile> mediaFiles,
  }) async {
    try {
      log('//////media${mediaFiles.length}');

      var headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.editPostUrl}'),
      );

      int mediaType = 1;

      // Determine media type based on file type and other factors
      if (mediaFiles.isEmpty) {
        mediaType = 1;
      } else if (mediaFiles.length == 1) {
        if (caption.isNotEmpty) {
          mediaType = 5;
        } else if (mediaFiles[0].path.endsWith('.jpg') ||
            mediaFiles[0].path.endsWith('.jpeg') ||
            mediaFiles[0].path.endsWith('.png') ||
            mediaFiles[0].path.endsWith('.svg')) {
          mediaType = 2;
        } else if (mediaFiles[0].path.endsWith('.mp4') ||
            mediaFiles[0].path.endsWith('.mkv') ||
            mediaFiles[0].path.endsWith('.webm') ||
            mediaFiles[0].path.endsWith('.mov')) {
          mediaType = 3;
        } else if (mediaFiles[0].path.endsWith('.pdf')) {
          mediaType = 4;
        }
      } else {
        mediaType = 5;
      }

      // Add fields to request
      request.fields.addAll({
        'caption': caption,
        'post_id': postId.toString(),
        'media_type': mediaType.toString(),
      });

      log('Media////: ${mediaFiles.isNotEmpty
          ? mediaFiles[0].path
          : 'No media'}, Media Type:${mediaFiles.length} $mediaType');

      // Add media files to request
      if (mediaFiles.isNotEmpty) {
        if (mediaFiles.length == 1) {
          if (caption.isNotEmpty) {
            request.files.add(await http.MultipartFile.fromPath(
                'media[]', mediaFiles[0].path));
          } else {
            request.files.add(
                await http.MultipartFile.fromPath('media', mediaFiles[0].path));
          }
        } else {
          for (var file in mediaFiles) {
            request.files.add(
                await http.MultipartFile.fromPath('media[]', file.path));
          }
        }
      }

      // Log the request details for debugging
      log('Request fields: ${request.fields}');
      log('Request files: ${request.files}');

      // Add headers to request
      request.headers.addAll(headers);

      // Send the request
      final http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        return http.Response.fromStream(response);
      } else {
        return http.Response(
            response.reasonPhrase ?? 'Unknown Error', response.statusCode);
      }
    } catch (e, st) {
      log('editPost error: $e, $st');
      rethrow;
    }
  }

  static Future<String> translateText(String text, String language) async {
    final String apiKey = 'AIzaSyC9XsuYoCx8Otqekagl-RHbmMCwyX2d6c0';
    final url = Uri.parse(
        'https://translation.googleapis.com/language/translate/v2?key=$apiKey');

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        'q': text,
        'target': AppSharedPreference.getLanguageCode,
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

  static Future<http.Response> getScoreCardService(int id) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.get(
          '${AppConfig.scoreBoardUrl}${id == 0 ? '' : '?ou_id=$id'}',
          header: headers);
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

      final response = await _networkAPICall.get(AppConfig.getHomeImagesUrl,
          header: headers);
      return response;
    } catch (e, st) {
      log("getHomeBannerService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getOuService() async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response =
      await _networkAPICall.get(AppConfig.ouUrl, header: headers);
      log("log OU ${response.body}");
      return response;
    } catch (e, st) {
      log("getOuService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> deletePost({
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

      final response = await _networkAPICall.post(AppConfig.getDeletePost,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("deletePost error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> reportPost({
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

      final response = await _networkAPICall.post(AppConfig.getReportPost,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("reportPost error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> reportComment({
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

      final response = await _networkAPICall.post(AppConfig.getReportComment,
          body: body, header: headers);
      return response;
    } catch (e, st) {
      log("reportComment error :- $e $st");
      rethrow;
    }
  }


  static Future<http.Response> ouChangeApi({
    required int id,
  }) async {
    try {
      var body = {
        "ou_id": id.toString(),
      };
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall
          .post(AppConfig.getChangeDefaultOUUrl, body: body, header: headers);
      return response;
    } catch (e, st) {
      log("OuChange error :- $e $st");
      rethrow;
    }
  }
}

Future<void> downloadAndShareImage(String? imageUrl, String? caption,
    String? postUrl, int? id, bool navi, String type) async {
  try {
    String shareText = '${caption ?? ''}\n${AppConfig.BASE_URL}$type/${navi
        ? 1
        : 0}/$id';

    if (imageUrl != null && imageUrl.isNotEmpty) {
      final response = await http.get(Uri.parse(imageUrl));

      if (response.statusCode == 200) {
        final directory = await getTemporaryDirectory();
        final filePath = '${directory.path}/shared_image.jpg';

        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);

        final xFile = XFile(filePath);
        await Share.shareXFiles([xFile], text: shareText);
        return;
      }
    }

    // If no image or failed to download, share text only
    await Share.share(shareText);
  } catch (e) {
    print('Error downloading or sharing the image: $e');
  }
}

