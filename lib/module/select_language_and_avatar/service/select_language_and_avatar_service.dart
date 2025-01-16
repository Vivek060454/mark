import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/network_helper.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/app_config.dart';

class SelectLanguageAndAvatarService {
  static final NetworkAPICall _networkAPICall = NetworkAPICall();

  SelectLanguageAndAvatarService();

  /// get avatar data
  static Future<http.Response> selectAvatarService() async {
    try {
      String token =
          'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiYTQyNTE0Y2JiMmNkMmVhZTk1NjUyNzcwODIzZGE1NDMyNGExN2U5Y2RjZTlmMTZlZjA3NDliYjRkMDYzODRhZjYwODY4MDY0ZTY2ZjQ0ZDgiLCJpYXQiOjE3MzcwMjIyNDMuNzg0MjA1LCJuYmYiOjE3MzcwMjIyNDMuNzg0MjA4LCJleHAiOjE3Njg1NTgyNDMuNzc4MTk3LCJzdWIiOiIxIiwic2NvcGVzIjpbXX0.DwAorija49OgxrJzswBhuURHFgVx4v-R7Rz-nO4pEeUKcdRfwsXahlKV-5CnUWTfYgfuZVOXctav1-80_BzgyiSoeUtass4Iq3m0h0z_fmZ0NH5HKQvas7V9NThNwAXOEEx6yg5SPPW-h62_bA8TtWOmaak9nssvmwB7Sk-WZLEvjXV_kor_hhRf-dY8YB87WdAle_xxtfCx89lsTOV2bhtodRaocGUBzMFka7xGN0GXnPdkwTWCHkpN3Hktc2NZh3UV5OxiiA_wfVbBDrn9NwCK0uPrZW0OQb_e3xOQDTbjv2dwAa6p-qLEIANhwCkMRxUQCTJLlPBMQFN_osMHZjidf2Oq5Ip_3dUy-foJqrnbO1pG0HgSQNx-iPlHnC7wfxkjOy7_toLrVD18u3jxCz-idIlXYc03oZW8x2w4IGje_aKOM2U7A8CErAWJsMQIBPBIkGYf2F3JZ49h3eEyqR8ohaSW1nL9wG2Xor-sCbqYeFhx2FLcPPNTvczK1LVIqFkPGODyuRyi1iKwC8Pwj45YARBKB2YTn8TSsarQQ1vn_R9AQAVEe7lriLpy7qm7WTLChysURzqH3V3iY3N1kVkFekNK0rbWrHUmp_NiZR6CryrPkqko2_MWz6dGeSe8ezGCDH1xZXbLjcjkat4wz0yIz65QsVzyOV68KAHnt2o';
      final headers = {'Accept': 'application/json', 'Authorization': 'Bearer $token'};
      // final headers = {'Accept': 'application/json', 'Authorization': 'Bearer ${AppSharedPreference.jwtToken}'};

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
}
