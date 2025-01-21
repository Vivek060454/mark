import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';

class MitService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  MitService();

  static Future<http.Response> connectWithRl({
    required int rlID,
    required int userID,
  }) async {
    try {
      var body = {
        'rl_id': rlID.toString(),
        'user_id': userID.toString(),
      };
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.post(AppConfig.connectWithRlUrl,
          body: body, header: headers);
      log('response ${response.body}');
      return response;
    } catch (e, st) {
      log("connectWithRl error :- $e $st");
      rethrow;
    }
  }

  /// get channel data
  static Future<http.Response> getChannelDataService() async {
    try {
      String countryId = AppSharedPreference.getCountryId ?? '';

      if (kDebugMode) {
        print('countryId -- $countryId');
      }
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.get(
          '${AppConfig.getChannelsDataUrl}?country_id=$countryId',

          header: headers);
      log("getChannelDataService response :- ${response.body}");

      return response;
    } catch (e, st) {
      log("getChannelDataService error :- $e $st");
      rethrow;
    }
  }

  /// submit mit form
  static Future<http.Response> submitFormService({
    String? outletName,
    String? channelId,
    String? userId,
    String? createdAt,
    String? milestoneId1,
    String? milestoneId2,
    String? milestoneId3,
    String? milestoneAnswer1,
    String? milestoneAnswer2,
    String? milestoneAnswer3,
    String? isApproved1,
    String? isApproved2,
    String? isApproved3,
    File? milestoneImage1,
    File? milestoneImage2,
    File? milestoneImage3,
  })
  async {
    try {
      final headers = {'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};
      log("Headers: $headers");

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.addOrderDataUrl}'),
      );

      request.headers.addAll(headers);

      // Adding milestone images with logging
      if (milestoneImage1 != null) {
        log("Adding milestone_image1: ${milestoneImage1.path}");
        request.files.add(await http.MultipartFile.fromPath(
          "milestone_image1[]",
          milestoneImage1.path,
          filename: milestoneImage1.path.split('/').last,
        ));
      } else {
        log("milestoneImage1 is null");
      }

      if (milestoneImage2 != null) {
        log("Adding milestone_image2: ${milestoneImage2.path}");
        request.files.add(await http.MultipartFile.fromPath(
          "milestone_image2[]",
          milestoneImage2.path,
          filename: milestoneImage2.path.split('/').last,
        ));
      } else {
        log("milestoneImage2 is null");
      }

      if (milestoneImage3 != null) {
        log("Adding milestone_image3: ${milestoneImage3.path}");
        request.files.add(await http.MultipartFile.fromPath(
          "milestone_image3[]",
          milestoneImage3.path,
          filename: milestoneImage3.path.split('/').last,
        ));
      } else {
        log("milestoneImage3 is null");
      }

      // Adding form fields with logging
      final requestBody = {
        'outlet_name': outletName ?? '',
        'channel_id': channelId ?? '',
        'user_id': userId ?? '',
        'milestone_id1': milestoneId1 ?? '',
        'milestone_answer1': milestoneAnswer1 ?? '',
        'is_approved1': isApproved1 ?? '',
        'milestone_id2': milestoneId2 ?? '',
        'milestone_answer2': milestoneAnswer2 ?? '',
        'is_approved2': isApproved2 ?? '',
        'milestone_id3': milestoneId3 ?? '',
        'milestone_answer3': milestoneAnswer3 ?? '',
        'is_approved3': isApproved3 ?? '',
        'offline_time': createdAt ?? '',
      };

      request.fields.addAll(requestBody);

      log("Request fields: $requestBody");

      const timeoutDuration = Duration(seconds: 40);

      // Send the request
      final response = await _networkAPICall.sendMultipartRequestWithTimeout(request, timeoutDuration);

      log("submitFormService type: ${response.runtimeType}");
      log("submitFormService status code: ${response.statusCode}");
      log("submitFormService body as string: ${utf8.decode(response.bodyBytes)}");

      return response;

    } catch (e, st) {
      log("submitFormService error :- $e $st");
      rethrow;
    }
  }
  static Future<http.Response> uploadImageAsPost({
    File? image,
  })
  async {
    try {
      final headers = {
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.uploadImageAsPostURL}'),
      );

      request.headers.addAll(headers);
      if (image != null) {
        request.files.add(await http.MultipartFile.fromPath(
            "media", image.path,
            filename: image.path.split('/').last));
      }


      const timeoutDuration = Duration(seconds: 40);

      final response = await _networkAPICall.sendMultipartRequestWithTimeout(
          request, timeoutDuration);

      log("uploadImageAsPost type: ${response.runtimeType}");
      log("uploadImageAsPost status code: ${response.statusCode}");
      log("uploadImageAsPost body as string: ${utf8.decode(response.bodyBytes)}");
      return response;
    } catch (e, st) {
      log("uploadImageAsPost error :- $e $st");
      rethrow;
    }
  }
  /// getOrdersHistoryService
  static Future<http.Response> getOrdersHistoryService() async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.get(AppConfig.getOrdersHistoryUrl,
          header: headers);
      log("getOrdersHistoryService response :- ${response.body}");

      return response;
    } catch (e, st) {
      log("getChannelDataService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> teamMemberService({
    required String rlId,
  }) async {
    log('endpoint teamMemberService called');
    final headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
    };

    try {
      var body = {
        "rl_id": rlId,
      };

      final response = await _networkAPICall.post(AppConfig.teamMembersUrl,
          body: body, header: headers);
      log("teamMemberService response :- ${response.body}");

      return response;
    } catch (e, st) {
      log("teamMemberService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getMilestonesByChannelService({
    required String rlId,
  }) async {
    try {
      var body = {
        "channel_id": rlId,
      };

      final response = await _networkAPICall
          .post(AppConfig.getMilestonesByChannelUrl, body: body);
      return response;
    } catch (e, st) {
      log("getMilestonesByChannelService error :- $e $st");
      rethrow;
    }
  }
}
