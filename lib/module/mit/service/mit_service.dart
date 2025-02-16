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
    required String rlID,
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
      return response;
    } catch (e, st) {
      log("getChannelDataService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> getEditFormDataService(String orderId) async {
    try {
      if (kDebugMode) {
        print('orderId -- $orderId');
      }
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      var body = {"order_id": orderId};
      final response = await _networkAPICall
          .post(AppConfig.getEditChannelsDataUrl, header: headers, body: body);
      log("getEditChannelDataService response :- ${response.body}");

      return response;
    } catch (e, st) {
      log("getChannelDataService error :- $e $st");
      rethrow;
    }
  }

  /// submit mit form
  static Future<http.Response> submitFormService({
    String? orderID,
    String? outletName,
    String? channelId,
    String? userId,
    String? createdAt,
    String? milestoneId1,
    String? milestoneId2,
    String? milestoneId3,
    String? milestoneId4,
    String? milestoneId5,
    String? milestoneAnswer1,
    String? milestoneAnswer2,
    String? milestoneAnswer3,
    String? milestoneAnswer4,
    String? milestoneAnswer5,
    List<String>? milestoneImage1,
    List<String>? milestoneImage2,
    List<String>? milestoneImage3,
    List<String>? milestoneImage4,
    List<String>? milestoneImage5,
    List<String>? milestoneBeforeImage1,
    List<String>? milestoneBeforeImage2,
    List<String>? milestoneBeforeImage3,
    List<String>? milestoneBeforeImage4,
    List<String>? milestoneBeforeImage5,
  }) async {
    try {
      final headers = {'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};
      log("Headers: $headers");

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.addOrderDataUrl}'),
      );

      request.headers.addAll(headers);

      /// task 1
      if ((milestoneAnswer1 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer1': milestoneAnswer1 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId1 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id1': milestoneId1 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage1 ?? []).isNotEmpty) {
        log("Adding milestone_image1: $milestoneImage1");

        for (var a in (milestoneImage1 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image1[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage1 is empty");
      }
      if ((milestoneBeforeImage1 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage1: $milestoneBeforeImage1");

        for (var a in (milestoneBeforeImage1 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image1[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage1 is empty");
      }

      /// task 2
      if ((milestoneAnswer2 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer2': milestoneAnswer2 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId2 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id2': milestoneId2 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage2 ?? []).isNotEmpty) {
        log("Adding milestone_image2: $milestoneImage2");

        for (var a in (milestoneImage2 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image2[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage2 is empty");
      }
      if ((milestoneBeforeImage2 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage2: $milestoneBeforeImage2");

        for (var a in (milestoneBeforeImage2 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image2[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage2 is empty");
      }

      /// task 3
      if ((milestoneAnswer3 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer3': milestoneAnswer3 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId3 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id3': milestoneId3 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage3 ?? []).isNotEmpty) {
        log("Adding milestone_image3: $milestoneImage3");

        for (var a in (milestoneImage3 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image3[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage3 is empty");
      }
      if ((milestoneBeforeImage3 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage3: $milestoneBeforeImage3");

        for (var a in (milestoneBeforeImage3 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image3[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage3 is empty");
      }

      /// task 4
      if ((milestoneAnswer4 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer4': milestoneAnswer4 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId4 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id4': milestoneId4 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage4 ?? []).isNotEmpty) {
        log("Adding milestone_image4: $milestoneImage4");

        for (var a in (milestoneImage4 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image4[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage4 is empty");
      }
      if ((milestoneBeforeImage4 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage4: $milestoneBeforeImage4");

        for (var a in (milestoneBeforeImage4 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image4[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage4 is empty");
      }

      /// task 5
      if ((milestoneAnswer5 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer5': milestoneAnswer5 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId5 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id5': milestoneId5 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage5 ?? []).isNotEmpty) {
        log("Adding milestone_image5: $milestoneImage5");

        for (var a in (milestoneImage5 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image5[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage5 is empty");
      }
      if ((milestoneBeforeImage5 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage5: $milestoneBeforeImage5");

        for (var a in (milestoneBeforeImage5 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image5[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage5 is empty");
      }
      // Adding form fields with logging
      final requestBody;
      log('order_id ::::: $orderID');
      if ((orderID ?? '').isEmpty) {
        requestBody = {
          'outlet_name': outletName ?? '',
          'channel_id': channelId ?? '',
          'user_id': userId ?? '',
          'offline_time': createdAt ?? '',
          'is_approved1': '1',
          'is_approved2': '1',
          'is_approved3': '1',
          'is_approved4': '1',
          'is_approved5': '1',
        };
      } else {
        requestBody = {
          'outlet_name': outletName ?? '',
          'order_id': orderID ?? '',
          'channel_id': channelId ?? '',
          'user_id': userId ?? '',
          'offline_time': createdAt ?? '',
          'is_approved1': '1',
          'is_approved2': '1',
          'is_approved3': '1',
          'is_approved4': '1',
          'is_approved5': '1',
        };
      }

      request.fields.addAll(requestBody);

      log("Request fields: $requestBody");

      const timeoutDuration = Duration(seconds: 40);

      // Send the request
      final response = await _networkAPICall.sendMultipartRequestWithTimeout(
          request, timeoutDuration);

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
  }) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.uploadImageAsPostURL}'),
      );

      request.headers.addAll(headers);
      if (image != null) {
        request.files.add(await http.MultipartFile.fromPath("media", image.path,
            filename: image.path.split('/').last));
      }

      const timeoutDuration = Duration(seconds: 40);

      final response = await _networkAPICall.sendMultipartRequestWithTimeout(
          request, timeoutDuration);

      log("uploadImageAsPost type: ${response.runtimeType}");
      log("uploadImageAsPost status code: ${response.statusCode}");
      log("uploadImageAsPost body as string: ${response.body.toString()}");
      return response;
    } catch (e, st) {
      log("uploadImageAsPost error :- $e $st");
      rethrow;
    }
  }

  /// getOrdersHistoryService
  static Future<http.Response> getOrdersHistoryService({int? pageNo}) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
      };

      final response = await _networkAPICall.get(
          '${AppConfig.getOrdersHistoryUrl}${pageNo ?? 1}',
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

  static Future<http.Response> deleteOutletService({
    required String orderID,
  }) async {
    log('deleteOutletService orderID $orderID');
    final headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'
    };

    try {
      var body = {
        "order_id": orderID,
      };

      final response = await _networkAPICall.post(AppConfig.deleteOrder,
          body: body, header: headers);
      log("deleteOutletService response :- ${response.body}");

      return response;
    } catch (e, st) {
      log("deleteOutletService error :- $e $st");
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
