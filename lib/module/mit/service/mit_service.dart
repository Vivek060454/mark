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
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.post(AppConfig.connectWithRlUrl, body: body, header: headers);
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
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response =
          await _networkAPICall.get('${AppConfig.getChannelsDataUrl}?country_id=$countryId', header: headers);
      log('getChannelDataService -- ${response.body}');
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
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      var body = {"order_id": orderId};
      final response = await _networkAPICall.post(AppConfig.getEditChannelsDataUrl, header: headers, body: body);
      log("getEditChannelDataService response :- ${response.body}");

      return response;
    } catch (e, st) {
      log("getChannelDataService error :- $e $st");
      rethrow;
    }
  }

  static Future<http.Response> uploadImageAsPost({
    File? image,
  }) async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.uploadImageAsPostURL}'),
      );

      request.headers.addAll(headers);
      if (image != null) {
        request.files.add(await http.MultipartFile.fromPath("media", image.path, filename: image.path.split('/').last));
      }

      const timeoutDuration = Duration(seconds: 40);

      final response = await _networkAPICall.sendMultipartRequestWithTimeout(request, timeoutDuration);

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
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get('${AppConfig.getOrdersHistoryUrl}${pageNo ?? 1}', header: headers);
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
    final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

    try {
      var body = {
        "rl_id": rlId,
      };

      final response = await _networkAPICall.post(AppConfig.teamMembersUrl, body: body, header: headers);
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
    final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

    try {
      var body = {
        "order_id": orderID,
      };

      final response = await _networkAPICall.post(AppConfig.deleteOrder, body: body, header: headers);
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

      final response = await _networkAPICall.post(AppConfig.getMilestonesByChannelUrl, body: body);
      return response;
    } catch (e, st) {
      log("getMilestonesByChannelService error :- $e $st");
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
    String? milestoneId6,
    String? milestoneId7,
    String? milestoneId8,
    String? milestoneId9,
    String? milestoneId10,
    String? milestoneId11,
    String? milestoneId12,
    String? milestoneId13,
    String? milestoneId14,
    String? milestoneId15,
    String? milestoneId16,
    String? milestoneId17,
    String? milestoneId18,
    String? milestoneId19,
    String? milestoneId20,
    String? milestoneId21,
    String? milestoneId22,
    String? milestoneId23,
    String? milestoneId24,
    String? milestoneId25,
    String? milestoneAnswer1,
    String? milestoneAnswer2,
    String? milestoneAnswer3,
    String? milestoneAnswer4,
    String? milestoneAnswer5,
    String? milestoneAnswer6,
    String? milestoneAnswer7,
    String? milestoneAnswer8,
    String? milestoneAnswer9,
    String? milestoneAnswer10,
    String? milestoneAnswer11,
    String? milestoneAnswer12,
    String? milestoneAnswer13,
    String? milestoneAnswer14,
    String? milestoneAnswer15,
    String? milestoneAnswer16,
    String? milestoneAnswer17,
    String? milestoneAnswer18,
    String? milestoneAnswer19,
    String? milestoneAnswer20,
    String? milestoneAnswer21,
    String? milestoneAnswer22,
    String? milestoneAnswer23,
    String? milestoneAnswer24,
    String? milestoneAnswer25,
    List<String>? milestoneImage1,
    List<String>? milestoneImage2,
    List<String>? milestoneImage3,
    List<String>? milestoneImage4,
    List<String>? milestoneImage5,
    List<String>? milestoneImage6,
    List<String>? milestoneImage7,
    List<String>? milestoneImage8,
    List<String>? milestoneImage9,
    List<String>? milestoneImage10,
    List<String>? milestoneImage11,
    List<String>? milestoneImage12,
    List<String>? milestoneImage13,
    List<String>? milestoneImage14,
    List<String>? milestoneImage15,
    List<String>? milestoneImage16,
    List<String>? milestoneImage17,
    List<String>? milestoneImage18,
    List<String>? milestoneImage19,
    List<String>? milestoneImage20,
    List<String>? milestoneImage21,
    List<String>? milestoneImage22,
    List<String>? milestoneImage23,
    List<String>? milestoneImage24,
    List<String>? milestoneImage25,
    List<String>? milestoneBeforeImage1,
    List<String>? milestoneBeforeImage2,
    List<String>? milestoneBeforeImage3,
    List<String>? milestoneBeforeImage4,
    List<String>? milestoneBeforeImage5,
    List<String>? milestoneBeforeImage6,
    List<String>? milestoneBeforeImage7,
    List<String>? milestoneBeforeImage8,
    List<String>? milestoneBeforeImage9,
    List<String>? milestoneBeforeImage10,
    List<String>? milestoneBeforeImage11,
    List<String>? milestoneBeforeImage12,
    List<String>? milestoneBeforeImage13,
    List<String>? milestoneBeforeImage14,
    List<String>? milestoneBeforeImage15,
    List<String>? milestoneBeforeImage16,
    List<String>? milestoneBeforeImage17,
    List<String>? milestoneBeforeImage18,
    List<String>? milestoneBeforeImage19,
    List<String>? milestoneBeforeImage20,
    List<String>? milestoneBeforeImage21,
    List<String>? milestoneBeforeImage22,
    List<String>? milestoneBeforeImage23,
    List<String>? milestoneBeforeImage24,
    List<String>? milestoneBeforeImage25,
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

      /// task 6
      if ((milestoneAnswer6 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer6': milestoneAnswer6 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId6 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id6': milestoneId6 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage6 ?? []).isNotEmpty) {
        log("Adding milestone_image6: $milestoneImage6");

        for (var a in (milestoneImage6 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image6[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage6 is empty");
      }
      if ((milestoneBeforeImage6 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage6: $milestoneBeforeImage6");

        for (var a in (milestoneBeforeImage6 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image6[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage6 is empty");
      }

      /// task 7
      if ((milestoneAnswer7 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer7': milestoneAnswer7 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId7 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id7': milestoneId7 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage7 ?? []).isNotEmpty) {
        log("Adding milestone_image7: $milestoneImage7");

        for (var a in (milestoneImage7 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image7[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage7 is empty");
      }
      if ((milestoneBeforeImage7 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage7: $milestoneBeforeImage7");

        for (var a in (milestoneBeforeImage7 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image7[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage7 is empty");
      }

      /// task 8
      if ((milestoneAnswer8 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer8': milestoneAnswer8 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId8 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id8': milestoneId8 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage8 ?? []).isNotEmpty) {
        log("Adding milestone_image8: $milestoneImage8");

        for (var a in (milestoneImage8 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image8[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage8 is empty");
      }
      if ((milestoneBeforeImage8 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage8: $milestoneBeforeImage8");

        for (var a in (milestoneBeforeImage8 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image8[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage8 is empty");
      }

      /// task 9
      if ((milestoneAnswer9 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer9': milestoneAnswer9 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId9 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id9': milestoneId9 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage9 ?? []).isNotEmpty) {
        log("Adding milestone_image9: $milestoneImage9");

        for (var a in (milestoneImage9 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image9[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage9 is empty");
      }
      if ((milestoneBeforeImage9 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage9: $milestoneBeforeImage9");

        for (var a in (milestoneBeforeImage9 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image9[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage9 is empty");
      }

      /// task 10
      if ((milestoneAnswer10 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer10': milestoneAnswer10 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId10 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id10': milestoneId10 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage10 ?? []).isNotEmpty) {
        log("Adding milestone_image10: $milestoneImage10");

        for (var a in (milestoneImage10 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image10[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage10 is empty");
      }
      if ((milestoneBeforeImage10 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage10: $milestoneBeforeImage10");

        for (var a in (milestoneBeforeImage10 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image10[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage10 is empty");
      }

      /// task 11
      if ((milestoneAnswer11 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer11': milestoneAnswer11 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId11 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id11': milestoneId11 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage11 ?? []).isNotEmpty) {
        log("Adding milestone_image11: $milestoneImage11");

        for (var a in (milestoneImage11 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image11[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage11 is empty");
      }
      if ((milestoneBeforeImage11 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage11: $milestoneBeforeImage11");

        for (var a in (milestoneBeforeImage11 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image11[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage11 is empty");
      }

      /// task 12
      if ((milestoneAnswer12 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer12': milestoneAnswer12 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId12 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id12': milestoneId12 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage12 ?? []).isNotEmpty) {
        log("Adding milestone_image12: $milestoneImage12");

        for (var a in (milestoneImage12 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image12[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage12 is empty");
      }
      if ((milestoneBeforeImage12 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage12: $milestoneBeforeImage12");

        for (var a in (milestoneBeforeImage12 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image12[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage12 is empty");
      }

      /// task 13
      if ((milestoneAnswer13 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer13': milestoneAnswer13 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId13 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id13': milestoneId13 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage13 ?? []).isNotEmpty) {
        log("Adding milestone_image13: $milestoneImage13");

        for (var a in (milestoneImage13 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image13[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage13 is empty");
      }
      if ((milestoneBeforeImage13 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage13: $milestoneBeforeImage13");

        for (var a in (milestoneBeforeImage13 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image13[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage13 is empty");
      }

      /// task 14
      if ((milestoneAnswer14 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer14': milestoneAnswer14 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId14 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id14': milestoneId14 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage14 ?? []).isNotEmpty) {
        log("Adding milestone_image14: $milestoneImage14");

        for (var a in (milestoneImage14 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image14[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage14 is empty");
      }
      if ((milestoneBeforeImage14 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage14: $milestoneBeforeImage14");

        for (var a in (milestoneBeforeImage14 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image14[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage14 is empty");
      }

      /// task 15
      if ((milestoneAnswer15 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer15': milestoneAnswer15 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId15 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id15': milestoneId15 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage15 ?? []).isNotEmpty) {
        log("Adding milestone_image15: $milestoneImage15");

        for (var a in (milestoneImage15 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image15[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage15 is empty");
      }
      if ((milestoneBeforeImage15 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage15: $milestoneBeforeImage15");

        for (var a in (milestoneBeforeImage15 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image15[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage15 is empty");
      }

      /// task 16
      if ((milestoneAnswer16 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer16': milestoneAnswer16 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId16 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id16': milestoneId16 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage16 ?? []).isNotEmpty) {
        log("Adding milestone_image16: $milestoneImage16");

        for (var a in (milestoneImage16 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image16[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage16 is empty");
      }
      if ((milestoneBeforeImage16 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage16: $milestoneBeforeImage16");

        for (var a in (milestoneBeforeImage16 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image16[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage16 is empty");
      }

      /// task 17
      if ((milestoneAnswer17 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer17': milestoneAnswer17 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId17 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id17': milestoneId17 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage17 ?? []).isNotEmpty) {
        log("Adding milestone_image17: $milestoneImage17");

        for (var a in (milestoneImage17 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image17[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage17 is empty");
      }
      if ((milestoneBeforeImage17 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage17: $milestoneBeforeImage17");

        for (var a in (milestoneBeforeImage17 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image17[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage17 is empty");
      }

      /// task 18
      if ((milestoneAnswer18 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer18': milestoneAnswer18 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId18 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id18': milestoneId18 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage18 ?? []).isNotEmpty) {
        log("Adding milestone_image18: $milestoneImage18");

        for (var a in (milestoneImage18 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image18[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage18 is empty");
      }
      if ((milestoneBeforeImage18 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage18: $milestoneBeforeImage18");

        for (var a in (milestoneBeforeImage18 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image18[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage18 is empty");
      }

      /// task 19
      if ((milestoneAnswer19 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer19': milestoneAnswer19 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId19 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id19': milestoneId19 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage19 ?? []).isNotEmpty) {
        log("Adding milestone_image19: $milestoneImage19");

        for (var a in (milestoneImage19 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image19[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage19 is empty");
      }
      if ((milestoneBeforeImage19 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage19: $milestoneBeforeImage19");

        for (var a in (milestoneBeforeImage19 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image19[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage19 is empty");
      }

      /// task 20
      if ((milestoneAnswer20 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer20': milestoneAnswer20 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId20 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id20': milestoneId20 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage20 ?? []).isNotEmpty) {
        log("Adding milestone_image20: $milestoneImage20");

        for (var a in (milestoneImage20 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image20[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage20 is empty");
      }
      if ((milestoneBeforeImage20 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage20: $milestoneBeforeImage20");

        for (var a in (milestoneBeforeImage20 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image20[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage20 is empty");
      }

      /// task 21
      if ((milestoneAnswer21 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer21': milestoneAnswer21 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId21 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id21': milestoneId21 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage21 ?? []).isNotEmpty) {
        log("Adding milestone_image21: $milestoneImage21");

        for (var a in (milestoneImage21 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image21[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage21 is empty");
      }
      if ((milestoneBeforeImage21 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage21: $milestoneBeforeImage21");

        for (var a in (milestoneBeforeImage21 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image21[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage21 is empty");
      }

      /// task 22
      if ((milestoneAnswer22 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer22': milestoneAnswer22 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId22 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id22': milestoneId22 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage22 ?? []).isNotEmpty) {
        log("Adding milestone_image22: $milestoneImage22");

        for (var a in (milestoneImage22 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image22[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage22 is empty");
      }
      if ((milestoneBeforeImage22 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage22: $milestoneBeforeImage22");

        for (var a in (milestoneBeforeImage22 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image22[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage22 is empty");
      }

      /// task 23
      if ((milestoneAnswer23 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer23': milestoneAnswer23 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId23 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id23': milestoneId23 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage23 ?? []).isNotEmpty) {
        log("Adding milestone_image23: $milestoneImage23");

        for (var a in (milestoneImage23 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image23[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage23 is empty");
      }
      if ((milestoneBeforeImage23 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage23: $milestoneBeforeImage23");

        for (var a in (milestoneBeforeImage23 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image23[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage23 is empty");
      }

      /// task 24
      if ((milestoneAnswer24 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer24': milestoneAnswer24 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId24 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id24': milestoneId24 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage24 ?? []).isNotEmpty) {
        log("Adding milestone_image24: $milestoneImage24");

        for (var a in (milestoneImage24 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image24[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage24 is empty");
      }
      if ((milestoneBeforeImage24 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage24: $milestoneBeforeImage24");

        for (var a in (milestoneBeforeImage24 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image24[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage24 is empty");
      }

      /// task 25
      if ((milestoneAnswer25 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_answer25': milestoneAnswer25 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneId25 ?? '').isNotEmpty) {
        final requestBody = {
          'milestone_id25': milestoneId25 ?? '',
        };
        request.fields.addAll(requestBody);
      }

      if ((milestoneImage25 ?? []).isNotEmpty) {
        log("Adding milestone_image25: $milestoneImage25");

        for (var a in (milestoneImage25 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "milestone_image25[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneImage25 is empty");
      }
      if ((milestoneBeforeImage25 ?? []).isNotEmpty) {
        log("Adding milestoneBeforeImage25: $milestoneBeforeImage25");

        for (var a in (milestoneBeforeImage25 ?? [])) {
          request.files.add(
            await http.MultipartFile.fromPath(
              "before_image25[]",
              a,
              filename: a.split('/').last,
            ),
          );
        }
      } else {
        log("milestoneBeforeImage25 is empty");
      }

      /// Adding form fields with logging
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
          'is_approved6': '1',
          'is_approved7': '1',
          'is_approved8': '1',
          'is_approved9': '1',
          'is_approved10': '1',
          'is_approved11': '1',
          'is_approved12': '1',
          'is_approved13': '1',
          'is_approved14': '1',
          'is_approved15': '1',
          'is_approved16': '1',
          'is_approved17': '1',
          'is_approved18': '1',
          'is_approved19': '1',
          'is_approved20': '1',
          'is_approved21': '1',
          'is_approved22': '1',
          'is_approved23': '1',
          'is_approved24': '1',
          'is_approved25': '1',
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
          'is_approved6': '1',
          'is_approved7': '1',
          'is_approved8': '1',
          'is_approved9': '1',
          'is_approved10': '1',
          'is_approved11': '1',
          'is_approved12': '1',
          'is_approved13': '1',
          'is_approved14': '1',
          'is_approved15': '1',
          'is_approved16': '1',
          'is_approved17': '1',
          'is_approved18': '1',
          'is_approved19': '1',
          'is_approved20': '1',
          'is_approved21': '1',
          'is_approved22': '1',
          'is_approved23': '1',
          'is_approved24': '1',
          'is_approved25': '1',
        };
      }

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
}
