import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';

class SelectLanguageAndAvatarService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  SelectLanguageAndAvatarService();

  /// get language data
  static Future<http.Response> selectLanguageService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get(AppConfig.getLanguageUrl, header: headers);
      return response;
    } catch (e, st) {
      log("selectLanguageService error :- $e $st");
      rethrow;
    }
  }

  /// change language slung
  static Future<http.Response> changeUserLanguageService({
    required String languageSlung,
  }) async {
    final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

    try {
      var body = {
        "language": languageSlung,
      };

      final response = await _networkAPICall.post(AppConfig.changeLanguageUrl, body: body, header: headers);
      return response;
    } catch (e, st) {
      log("setUserLanguageService error :- $e $st");
      rethrow;
    }
  }

  /// get avatar data
  static Future<http.Response> selectAvatarService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

      final response = await _networkAPICall.get(AppConfig.getAvatarsUrl, header: headers);
      return response;
    } catch (e, st) {
      log("selectAvatarService error :- $e $st");
      rethrow;
    }
  }

  /// set user avatar
  static Future<http.Response> setUserAvatarService({
    required String avatarId,
  }) async {
    final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

    try {
      var body = {
        "avatar_id": avatarId,
      };

      final response = await _networkAPICall.post(AppConfig.setUserAvatarsUrl, body: body, header: headers);
      return response;
    } catch (e, st) {
      log("setUserAvatarService error :- $e $st");
      rethrow;
    }
  }

  /// set user profile
  static Future<http.Response> setUserProfileService({
    File? image,
  }) async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AppConfig.BASE_URL}${AppConfig.updateUserprofileUrl}'),
      );

      request.headers.addAll(headers);
      if (image != null) {
        request.files.add(await http.MultipartFile.fromPath("file", image.path, filename: image.path.split('/').last));
      }

      const timeoutDuration = Duration(seconds: 40);

      final response = await _networkAPICall.sendMultipartRequestWithTimeout(request, timeoutDuration);

      log("setUserProfileService type: ${response.runtimeType}");
      log("setUserProfileService status code: ${response.statusCode}");
      log("setUserProfileService body as string: ${response.body.toString()}");
      return response;
    } catch (e, st) {
      log("setUserProfileService error :- $e $st");
      rethrow;
    }
  }

  /// onboard api
  static Future<http.Response> verifyOnBoardProcessService() async {
    try {
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};
      log('headers -- ${AppSharedPreference.getUserId} --- ${headers}');
      final response =
          await _networkAPICall.get('${AppConfig.onboardApi}/${AppSharedPreference.getUserId}', header: headers);
      log('verifyOnBoardProcessService -- ${response.body}');
      return response;
    } catch (e, st) {
      log("verifyOtpService error :- $e $st");
      rethrow;
    }
  }
}
