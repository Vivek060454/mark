import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/utils/app_colors.dart';

class NetworkController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  final MitController _mitController = Get.find();

  var isConnected = true.obs;

  @override
  void onInit() {
    super.onInit();
    checkInitialConnection();
    monitorNetworkChanges();
  }

  /// Check the initial network connection state
  Future<void> checkInitialConnection() async {
    final result = await _connectivity.checkConnectivity();
    _updateConnectionStatus(result);
  }

  /// Listen for network connection changes
  void monitorNetworkChanges() {
    _subscription = _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      final result = results.isNotEmpty ? results : [ConnectivityResult.none];
      _updateConnectionStatus(result);
    });
  }

  /// Update connection status and show a Snackbar
  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async {
    final wasConnected = isConnected.value;

    if (result[0] == ConnectivityResult.none) {
      isConnected.value = false;
    } else {
      isConnected.value = true;
      if (isConnected.value != wasConnected && result[0] != ConnectivityResult.none) {
        // Get.snackbar(
        //   isConnected.value ? "Internet Connected" : "Internet Disconnected",
        //   isConnected.value ? "You are back online!" : "Please check your internet connection.",
        //   snackPosition: SnackPosition.TOP,
        //   margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        //   borderRadius: 8,
        //   duration: const Duration(seconds: 2),
        //   animationDuration: const Duration(milliseconds: 500),
        //   backgroundColor: isConnected.value ? AppColors.successColour : AppColors.error,
        //   colorText: AppColors.white,
        //   isDismissible: true,
        //   barBlur: 10,
        // );
      }
      if (AppSharedPreference.jwtToken != null) {
        await _mitController.fetchOutlets(navigation: false);
      }
    }
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
