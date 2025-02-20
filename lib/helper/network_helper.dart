import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;
import 'package:mark_app/utils/app_config.dart';
import 'package:mark_app/utils/strings_utils.dart';

class NetworkAPICall {
  static final NetworkAPICall _networkAPICall = NetworkAPICall._internal();

  factory NetworkAPICall() {
    return _networkAPICall;
  }

  final http.Client httpClient = http.Client();

  NetworkAPICall._internal();

  static String BASE_URL = AppConfig.BASE_URL;
  static const int maxRetries = 5; // Maximum retry attempts
  static const int retryDelaySeconds = 5; // Wait time before retrying

  var staticResponse =
      jsonEncode({"status": 'error', "message": AppString().requestTimeOutPleaseTryAgainWithBetterConnection});
  var unauthorised = jsonEncode({"status": 'error', "message": AppString().unauthorisedLoginSessionExpired});
  var tooManyAttempt = jsonEncode({"status": 'error', "message": AppString().tooManyAttempts});
  var clientException = jsonEncode({"status": 'error', "message": AppString().clientIsClosed});
  var badGateway = jsonEncode({"status": 'error', "message": AppString().badGateway});

  Future<http.Response> post(String url, {dynamic body, Map<String, String>? header}) async {
    try {
      final String fullURL = BASE_URL + url;

      if (kDebugMode) {
        log('API Url: $fullURL', level: 1);
        log('body: $body', level: 1);
      }

      final response = await httpClient.post(Uri.parse(fullURL), body: body, headers: header).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          // Time has run out, do what you wanted to do.
          return http.Response(staticResponse, 408); // Request Timeout response// e status code
        },
      );
      if (response.statusCode == 401) {
        return http.Response(unauthorised, 401);
      } else if (response.statusCode == 502) {
        return http.Response(badGateway, 401);
      } else if (response.statusCode == 429) {
        return http.Response(tooManyAttempt, 429);
      }
      if (kDebugMode) {
        log("response body--->${response.body}");
        log("response code--->${response.statusCode}");
      }

      return response;
      // return checkResponse(response);
    } catch (e, st) {
      print("post error--->$e --- $st");
      // httpClient.close();
      return http.Response(clientException, 500);

      rethrow;
    }
  }

  Future<http.Response> get(String url, {Map<String, String>? header, bool isToken = true}) async {
    try {
      final String fullURL = BASE_URL + url;
      if (kDebugMode) {
        log('API Url: $fullURL');
        log('API header: $header');
      }
      final response = await httpClient
          .get(
        Uri.parse(fullURL),
        headers: header,
      )
          .timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          // Time has run out, do what you wanted to do.
          return http.Response(staticResponse, 408); // Request Timeout response status code
        },
      );
      if (response.statusCode == 401) {
        return http.Response(unauthorised, 401);
      } else if (response.statusCode == 502) {
        return http.Response(badGateway, 401);
      } else if (response.statusCode == 429) {
        return http.Response(tooManyAttempt, 429);
      }

      if (kDebugMode) {
        log('Response status: ${response.statusCode}');
        log('Response body: ${response.body}');
      }
      return response;
      // return checkResponse(response);
    } catch (e) {
      return http.Response(clientException, 500);
      rethrow;
    }
  }

  // Future<http.Response> get(String url, {Map<String, String>? header}) async {
  //   int retryCount = 0;
  //
  //   while (retryCount < maxRetries) {
  //     final String fullURL = BASE_URL + url;
  //
  //     if (kDebugMode) {
  //       log('API Url: $fullURL');
  //       log('API header: $header');
  //     }
  //
  //     try {
  //       final response = await http.get(
  //         Uri.parse(fullURL),
  //         headers: header,
  //       ).timeout(
  //         const Duration(seconds: 30),
  //         onTimeout: () {
  //           return http.Response(staticResponse, 408);
  //         },
  //       );
  //
  //       if (response.statusCode == 200) {
  //         log('Response status: ${response.statusCode}');
  //         log('Response body: ${response.body}');
  //         return response;
  //       } else if (response.statusCode == 429) {
  //         // If rate-limited, wait for 5 seconds before retrying
  //         log("Throttled. Retrying after $retryDelaySeconds seconds...");
  //         await Future.delayed(const Duration(seconds: retryDelaySeconds));
  //       } else if (response.statusCode == 401) {
  //         return http.Response(unauthorised, 401);
  //       }
  //       else {
  //         log("Error: ${response.statusCode}");
  //         return response;
  //       }
  //     } catch (e) {
  //       log("Request failed: $e");
  //     }
  //
  //     retryCount++;
  //   }
  //
  //   log("Max retries reached. Could not complete the request.");
  //   return http.Response(tooManyAttempt, 429);
  // }

  /// ------------ MULTIPART REQUEST HANDLER -------------
  Future<http.Response> sendMultipartRequestWithTimeout(http.MultipartRequest request, Duration timeout) async {
    final client = http.Client();

    try {
      final response = await client.send(request).timeout(timeout);

      // Transform the streamed response into a response\
      log("statusCode:---statusCode--------> ${response.statusCode}");
      final transformedResponse = await http.Response.fromStream(response);
      if (transformedResponse.statusCode == 401) {
        return http.Response(unauthorised, 401);
      }
      // Handle the response
      return transformedResponse;
    } on TimeoutException {
      return http.Response(staticResponse, 408);
    } finally {
      client.close();
    }
  }
}
